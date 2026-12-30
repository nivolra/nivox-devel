#!/usr/bin/env bash

# ---------
#
# Ideas:
#  - Provide developers with a quick way to deploy a local SQL testing environment.
#  - Let them reset their current environment to a clean state.
#
# Known Limits:
#  - Cannot read arguments (yet).
#
# Examples:
#  - sql-init -i "mariadb:latest" -n "my-sql-server"
#  - sql-override -n "my-sql-server"
#  - sql-shutdown -n "my-sql-server"
#
# Authors:
#   - Nivolra al. "Olsen"
#
# ---------

function sql-init() {

	if ! command -v podman &> /dev/null; then
		echo "Podman isn't installed."
		return 1
	fi

	local IMAGE="mariadb:lts"
	local CONTAINER_NAME="sql-server"

	if podman container exists "$CONTAINER_NAME"; then
		echo "Container $CONTAINER_NAME already exists. Aborting."
		return 1
	fi

	if ! podman pull "docker.io/$IMAGE"; then
		echo "Couldn't pull $IMAGE. Aborting." 
		return 1
	fi

	if ! podman run --detach --name "$CONTAINER_NAME" --env MARIADB_ALLOW_EMPTY_ROOT_PASSWORD=1 -p 127.0.0.1:3306:3306 "$IMAGE"; then
		echo "Couldn't deploy $CONTAINER_NAME. Aborting."
		return 1
	fi

	
	echo "MariaDB is successfully deployed!"
	echo "Don't forget to shutdown the container with 'sql-shutdown' once you're done."
}

function sql-override() {
	
	
	if ! command -v podman &> /dev/null; then
		echo "Podman isn't installed."
		return 1	
	fi

	local IMAGE="mariadb:lts"
	local CONTAINER_NAME="sql-server"
	
	if podman container exists "$CONTAINER_NAME"; then
		echo "Existing container found."
		if ! podman rm -f "$CONTAINER_NAME"; then
			echo "Couldn't remove container $CONTAINER_NAME. Aborting."
			return 1
		fi
	fi

	if ! podman pull "docker.io/$IMAGE"; then
		echo "Couldn't pull $IMAGE. Aborting." 
		return 1
	fi

	if ! podman run --detach --name "$CONTAINER_NAME" --env MARIADB_ALLOW_EMPTY_ROOT_PASSWORD=1 -p 127.0.0.1:3306:3306 "$IMAGE"; then
		echo "Couldn't deploy $CONTAINER_NAME. Aborting."
		return 1
	fi
	
	echo "MariaDB is successfully deployed!"
	echo "Don't forget to shutdown the container with 'sql-shutdown' once you're done."
}

function sql-shutdown() {

	if ! command -v podman &> /dev/null; then
		echo "Podman isn't installed."
		return 1
	fi

	local CONTAINER_NAME="sql-server"

	if podman container exists "$CONTAINER_NAME"; then
		podman container stop "$CONTAINER_NAME"
	else
		echo "Container $CONTAINER_NAME not found!"
		return 1
	fi
}

function sql-help() { # ... }

# ---------------
# --- HELPERS ---

function _check_dep() { # ... }
