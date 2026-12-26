# vim: noet sw=8

# Setting this here allows user env to set DRY_RUN=0.
: "${DRY_RUN:=1}"

# Print a message and exit.
die() {
	printf '%s: %s: %s.\n' "${0##*/}" "${FUNCNAME[1]:-error}" "$1" >&2
	exit "${ERRCODE:-1}"
}

operate_on_file() {
	# Parse one line of md5sum output into parts.
	local hash orig base parent ext new
	hash=${1%%  *}                         # Only the md5 hash
	orig=${1#*  }                          # The full original file path
	base=${orig##*/}                       # The basename of the file
	parent=${orig%/*}                      # Everything before last '/'
	[[ $orig == "$parent" ]] && parent='.' # If no parent, default to PWD
	# Get the original file extension
	if [[ $base == *.* ]]; then
		ext=".${base#*.}"
	else
		ext=''
	fi
	new="${parent}/${hash}${ext}"

	printf 'Renaming file: %s -> %s ...' "$orig" "$new"

	# Perform the actual renaming operation.
	if [[ $DRY_RUN -ne 1 ]]; then
		mv "$orig" "$new" && echo 'Done' || echo 'Failed'
	else
		echo '[DRY RUN]'
	fi
}

# Run md5sum to get hashes for all files in a directory.
gen_dir_hashes() {
	if ! [[ -d "$1" ]]; then die "Directory '${1}' does not exist"; fi

	find "$1" -mindepth 1 -type f -not -path '*/.*' -exec md5sum '--' '{}' '+'
}

# Rename all files in a directory to their md5sum in-place.
rename_dir_files() {
	echo "Renaming files in '${1}'..."
	while IFS= read -r item; do
		operate_on_file "$item"
	done < <(gen_dir_hashes "${1}")
}

# Rename a single file in the path.
rename_single_file() {
	operate_on_file "$(md5sum -- "$1")"
}

while getopts ":hc" opt; do
	case "$opt" in
	h)
		cat <<-EOF
			Recursively rename all files in a directory to their md5sum.
			usage: ${0##*/} [-hcn] <DIR>

			OPTIONS
			-h	Print this message and exit.
			-c	Disable dry-run mode to actually rename files.
			-n	Operate in dry-run mode (the default).
		EOF
		exit 0
		;;
	c)
		DRY_RUN=0
		;;
	'?')
		die "Unknown option: '-${OPTARG}'. Call this command with '-h' to view help"
		;;
	esac
done
shift $((OPTIND - 1))

if [[ $# -eq 0 ]]; then
	die 'No directory given'
fi

for path in "$@"; do
	if [[ -d $path ]]; then
		rename_dir_files "$path"
	elif [[ -f $path ]]; then
		rename_single_file "$path"
	else
		die "Path type unknown for '${path}'"
	fi

	if [[ $DRY_RUN -eq 1 ]]; then
		echo "Pass -c to confirm renaming these files."
	fi
done
