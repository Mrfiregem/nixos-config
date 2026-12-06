: "${DRY_RUN:=0}"

die() {
	printf '%s: %s: %s.\n' "${0##*/}" "${FUNCNAME[1]:-error}" "$1" >&2
	exit "${ERRCODE:-1}"
}

gen_hashes() {
	local dir="${1:-.}"
	if ! [[ -d "$dir" ]]; then die "Directory '${dir}' does not exist"; fi

	find "$dir" -mindepth 1 -type f -not -path '*/.*' -exec md5sum '{}' '+'
}

main() {
	echo "Renaming files..."
	while IFS= read -r item; do
		local hash orig base parent ext new
		hash=${item%%  *}                      # Only the md5 hash
		orig=${item#*  }                       # The full original file path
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

		if [[ $DRY_RUN -ne 1 ]]; then
			mv "$orig" "$new" && echo 'Done' || echo 'Failed'
		else
			echo '[DRY RUN]'
		fi
	done < <(gen_hashes "$1")
}

while getopts ":hn" opt; do
	case "$opt" in
	h)
		cat <<-EOF
			Recursively rename all files in a directory to their md5sum.
			usage: ${0##*/} [-hn] <DIR>
		EOF
		exit 0
		;;
	n)
		DRY_RUN=1
		;;
	'?')
		die "Unknown option: '-${OPTARG}'"
		;;
	esac
done
shift $((OPTIND - 1))

main "$@"
