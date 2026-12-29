#!/usr/bin/env bash

# ---------
# Sys-life
#
# Ideas:
#   - Provide users with a message that changes with the duration of their system.
#   - Be funny OR informative about it.
#
# Known Limits:
#   - Reading the HOME of a user is technically not the system's age...
#   - Eventually running out of messages.
#
# Examples:
#   - notify-send "Your voice. Your expression." "$(sys-life)"
#   - echo -e "--- sys-life command --- \n sys-life" >> "$HOME/.bashrc"
#
# Authors:
#   - Nivolra al. "Olsen"
#
# ---------

readonly WHITE=$'\033[0;37m'
readonly RED=$'\033[0;31m'
readonly GREEN=$'\033[0;32m'
readonly YELLOW=$'\033[0;33m'
readonly RESET=$'\033[0m'

function sys-life() {

	local HOME_TIMESTAMP
	local UNIX_TIMESTAMP
	local LIFETIME

	HOME_TIMESTAMP=$(stat -c %W "$HOME")
	UNIX_TIMESTAMP=$(date +%s)

	if [ "$HOME_TIMESTAMP" -eq 0 ]; then
		echo "Couldn't retrieve system age. Aborting."
		return 1
	fi

	LIFETIME=$(( ($UNIX_TIMESTAMP - $HOME_TIMESTAMP) / 86400 ))

	case $LIFETIME in
		0) echo "Your new home. Yay!" ;;
		1) echo "It feels like you've come here just yesterday." ;;
		7) echo "A week has passed." ;;
		13) echo "A slasher's favorite number." ;;
		14) echo "Two weeks have passed." ;;
		20) echo "Twenty minute adventure. In and out." ;;
		30) echo "A month has passed." ;;
		32) echo "Meine Adern sind aus Eis." ;;
		50) echo "A trip from Japan to Egypt." ;;
		67) echo "An icy queen of mine would approve this number..." ;;
		69) echo "...Haha." ;;
		100) echo "Days or years? Stolas can't tell." ;;
		150) echo "The number of stars in Super Mario 64 DS." ;;
		180) echo "A popular German saying goes 'Ich komm mit 100 Sachen 80'.";;
		200) echo "Who said you couldn't complete a game 200%?" ;;
		365) echo "In three out of four cases, this is a year." ;;
		420) echo "It's just a popular number, I suppose." ;;
		500) echo "You DO realize I am running out of messages here, right?" ;;
		999) echo "...You must be joking." ;;
		1000) echo "That's it. I am out.";;
		*) echo "Home Sweet Home for $LIFETIME days!" ;;
	esac	
}
