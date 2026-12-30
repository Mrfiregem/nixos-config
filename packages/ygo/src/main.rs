use clap::{Parser, Subcommand};
use textwrap::{fill, termwidth};

fn print_wrapped(msg: &str) {
    println!("{}", fill(msg, termwidth()));
}

#[derive(Parser)]
#[command(version, about, long_about = None)]
struct Cli {
    #[command(subcommand)]
    command: Commands,
}

#[derive(Subcommand)]
enum Commands {
    /// Determine which cards to send to the graveyard for Simultaneous Equation Cannons.
    Simul {
        /// The total number of cards in both hands and on field.
        total_cards: u8,
        /// The level of one of your opponent's monsters.
        monster: u8,
    },
}

fn main() {
    let cli = Cli::parse();

    match &cli.command {
        Commands::Simul {
            total_cards,
            monster,
        } => {
            let xyz_ranks = total_cards - monster;
            let fusion_lvl = total_cards - 2 * xyz_ranks;

            if (xyz_ranks >= 1 && xyz_ranks <= 13) && (fusion_lvl >= 1 && fusion_lvl <= 12) {
                println!(
                    "Send two rank {} Xyz and one level {} fusion monster.",
                    xyz_ranks, fusion_lvl
                );
            } else {
                let msg = format!(
                    "Simultaneous Equation Cannons cannot be used when there are {} cards on hand and field targeting a level/rank {} monster.",
                    total_cards, monster
                );
                print_wrapped(&msg);
            }
        }
    }
}
