#!/usr/bin/env bash

# ---------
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

source nvm-00a-syscmd.sh

function dbx-init() {

	local dbx_dir="$HOME/.distroBoxes"
	local dbx_home="$dbx_dir/devel"
	local dbx_conf="$HOME/.local/share/nivox/distrobox"
	local dbx_ini="$dbx_conf/devel.ini"	

	mkdir -p "$dbx_dir"
	mkdir -p "$dbx_conf"

	if [ ! -f "$dbx_ini" ]; then

		_info_message "Generating Configuration File in $dbx_conf..."

		{
			echo '[devel]'
			echo 'image=ubuntu:latest'
			echo 'pull=true'
			echo 'replace=true'
			echo 'init=false'
			echo 'additional_packages="neovim fonts-noto"'
			echo 'additional_packages="libgtk-3-common libwebkitgtk-6.0-4 libgtk-4-common libwebkit2gtk-4.1-0"'
			echo 'additional_packages="default-jdk"'
			echo 'root=false'
			echo "home=$dbx_home"
			echo 'start_now=false'
		} > "$dbx_ini"

		_ok_message "Configuration File deployed."
		_info_message "Creating Container..."

		if ! distrobox assemble create --file "$dbx_ini" &> /dev/null; then
			
			_err_message "Couldn't assemble the container. Aborting."
			return 1
		fi 		

		_info_message "Creating directories in $dbx_home..."
		mkdir -p "$dbx_home"/{workspace,bin,lib,doc}
		_info_message "Installing Eclipse IDE inside Container..."

		if [ -f "$dbx_home/eclipse-linux-gtk.tar.gz" ]; then

			_info_message "Found local Eclipse archive in $dbx_home. Skipping download!"

			if tar -xzf "$dbx_home/eclipse-linux-gtk.tar.gz" -C "$dbx_home"; then
				_ok_message "Successfully installed Eclipse IDE! Skipping download!"
			fi
		else
			if ! wget -q --show-progress -O "$dbx_home/eclipse-linux-gtk.tar.gz" "https://www.eclipse.org/downloads/download.php?file=/technology/epp/downloads/release/2026-12/R/eclipse-java-2026-12-R-linux-gtk-x86_64.tar.gz&r=1"; then
				_err_message "Couldn't download Eclipse IDE for Linux!"
				_info_message "Try downloading it yourself from this link: %shttps://www.eclipse.org/downloads/packages/"		
				_info_message "After downloading the correct version, extract it to $dbx_home"
			else
				if tar -xzf "$dbx_home/eclipse-linux-gtk.tar.gz" -C "$dbx_home"; then
					_ok_message "Successfully installed Eclipse IDE!"
				fi
			fi
		fi	

		_info_message "Installing HeidiSQL inside Container..."

		if [ -f "$dbx_home/heidisql.deb" ]; then

			_info_message "Found local HeidiSQL DEB package in $dbx_home. Skipping download!"

			if distrobox enter devel -nw -- bash -c 'sudo apt-get install -y "$HOME/heidisql.deb"'; then 
				_ok_message "Successfully installed HeidiSQL! Run it via the 'heidisql' command."
			fi
		else

			if ! wget -q --show-progress -O "$dbx_home/heidisql.deb" "https://github.com/HeidiSQL/HeidiSQL/releases/download/v12.23/heidisql_12.23_amd64.deb"; then	
				_err_message "Couldn't download HeidiSQL for Linux!"
				_info_message "Try downloading it yourself from this link: %shttps://www.heidisql.com/download.php"
				_info_message "After downloading the correct version, place it in $dbx_home"
			else
				if distrobox enter devel -nw -- bash -c 'sudo apt-get install -y "$HOME/heidisql.deb"'; then 
					_ok_message "Successfully installed HeidiSQL! Run it via the 'heidisql' command."
				fi
			fi
		fi

			
	else
		_err_message "There's already a file located in $dbx_ini. Use the 'dbx-deploy' command to run it instead!"
	fi
}

function _ok_message() {
	printf "%sok> %s%s %s\n" \
		"${GREEN}" "${WHITE}" "$1" "${RESET}"
}

function _info_message() {
	printf "%sinfo> %s%s %s\n" \
		"${YELLOW}" "${WHITE}" "$1" "${RESET}"
}

function _err_message() {
	printf "%serr> %s%s %s\n" \
		"${RED}" "${WHITE}" "$1" "${RESET}"
}

function _download_item() {

	local dest="$1"
	local url="$2"

	if ! wget -q --show-progress -O "$dest" "$url"; then
		_err_message "Couldn't download package!"
	else
		_ok_message "Downloaded package to '$dest'."
	fi

}
