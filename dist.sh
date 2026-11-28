#!/bin/sh
# Copies the package of the IG build to the test resources of matchbox-engine and matchbox-server, as
# matchbox.health.test.ig.r4-<version>.tgz, and removes the packages of the other versions there.
# The Matchbox repository is expected next to this one, or in MATCHBOX_DIR.
set -e

cd "$(dirname "$0")"
MATCHBOX_DIR="${MATCHBOX_DIR:-../matchbox}"
PACKAGE=output/package.tgz
VERSION=$(sed -n 's/^version: *\([^ #]*\).*/\1/p' sushi-config.yaml)

if [ -z "$VERSION" ]; then
  echo "No version found in sushi-config.yaml" >&2
  exit 1
fi
if [ ! -f "$PACKAGE" ]; then
  echo "$PACKAGE not found, build the IG first" >&2
  exit 1
fi
if ! tar xzf "$PACKAGE" -O package/package.json | grep -q "\"version\" *: *\"$VERSION\""; then
  echo "$PACKAGE is not version $VERSION, build the IG again" >&2
  exit 1
fi

if [ -n "$(git status --porcelain)" ]; then
  echo "The working tree has changes: commit them and build the IG again, a version is built from a commit" >&2
  exit 1
fi

# The dependencies must be the packages bundled with matchbox-engine, otherwise the tests of Matchbox download them
ENGINE="$MATCHBOX_DIR/matchbox-engine/src/main/java/ch/ahdis/matchbox/engine/MatchboxEngine.java"
for CONSTANT in PACKAGE_R4_TERMINOLOGY PACKAGE_R4_UV_EXTENSIONS; do
  BUNDLED=$(sed -n "s/.*String $CONSTANT *= *\"\([^\"]*\)\".*/\1/p" "$ENGINE")
  if [ -z "$BUNDLED" ]; then
    echo "$CONSTANT not found in $ENGINE" >&2
    exit 1
  fi
  if ! tar xzf "$PACKAGE" -O package/package.json | grep -q "\"${BUNDLED%%#*}\" *: *\"${BUNDLED##*#}\""; then
    echo "$PACKAGE doesn't depend on $BUNDLED, the version bundled with matchbox-engine in $MATCHBOX_DIR:" >&2
    echo "pin it in the dependencies of sushi-config.yaml and build the IG again" >&2
    exit 1
  fi
done

for DIR in matchbox-engine/src/test/resources matchbox-server/src/test/resources; do
  TARGET="$MATCHBOX_DIR/$DIR"
  if [ ! -d "$TARGET" ]; then
    echo "$TARGET not found" >&2
    exit 1
  fi
  for OLD in "$TARGET"/matchbox.health.test.ig.r4-*.tgz; do
    if [ -f "$OLD" ] && [ "$(basename "$OLD")" != "matchbox.health.test.ig.r4-$VERSION.tgz" ]; then
      rm "$OLD"
      echo "Removed $OLD"
    fi
  done
  cp "$PACKAGE" "$TARGET/matchbox.health.test.ig.r4-$VERSION.tgz"
  echo "Copied $PACKAGE to $TARGET/matchbox.health.test.ig.r4-$VERSION.tgz"
done

echo "Update the references to the version in Matchbox (search for matchbox.health.test.ig.r4)"
