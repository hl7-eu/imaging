#!/usr/bin/env bash
# Update the FHIR IG Publisher (publisher.jar) to the latest release for the
# generated R4 and R5 Imaging IGs. Only the JAR is replaced; the HL7 build
# scripts in the IG folders are left untouched.
#
# Usage: ./_updatePublisher.sh

set -euo pipefail

cd "$(dirname "$0")"

ig_base="imaging"
publisher_url="https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar"
ig_dirs=("igs/${ig_base}-r4" "igs/${ig_base}-r5")

if ! command -v curl >/dev/null 2>&1; then
	echo "curl is required but not installed. Aborting..."
	exit 1
fi

tmp_jar="$(mktemp --suffix=.jar)"
trap 'rm -f "$tmp_jar"' EXIT

echo ==================================================================================
echo "Downloading latest IG Publisher from $publisher_url"
curl -fL "$publisher_url" -o "$tmp_jar" --retry 3

if [ ! -s "$tmp_jar" ]; then
	echo "Downloaded publisher.jar is empty. Aborting..."
	exit 1
fi

if command -v java >/dev/null 2>&1; then
	echo "Downloaded version: $(java -jar "$tmp_jar" -v 2>/dev/null | tail -n 1 || echo unknown)"
fi

status=0
updated_shared=0
for ig_dir in "${ig_dirs[@]}"; do
	echo ==================================================================================
	if [ ! -d "$ig_dir" ]; then
		echo "WARNING: $ig_dir not found. Run ./_preprocessMultiVersion.sh first. Skipping..."
		status=1
		continue
	fi

	# Mirror the HL7 _updatePublisher.sh behaviour: prefer a shared parent JAR if present.
	parent_publisher="$(dirname "$ig_dir")/publisher.jar"
	if [ -f "$parent_publisher" ]; then
		if [ "$updated_shared" -eq 0 ]; then
			cp "$tmp_jar" "$parent_publisher"
			updated_shared=1
			echo "Updated shared IG Publisher: $parent_publisher"
		else
			echo "Shared IG Publisher already updated for $ig_dir: $parent_publisher"
		fi
		continue
	fi

	mkdir -p "$ig_dir/input-cache"
	cp "$tmp_jar" "$ig_dir/input-cache/publisher.jar"
	echo "Updated IG Publisher: $ig_dir/input-cache/publisher.jar"
done

echo ==================================================================================
if [ "$status" -ne 0 ]; then
	echo "IG Publisher update completed with warnings."
else
	echo "IG Publisher updated for R4 and R5."
fi
exit "$status"
