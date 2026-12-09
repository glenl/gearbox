# Makefile to build artifacts for the Blender asset

# these must match the manifest toml file!
ID = g60_gearbox_nodes
VERSION = 2.1.0

TARGET := ${ID}-${VERSION}.zip

.PHONY: all validate clean

all: ${TARGET}

$TARGET : blender_manifest.toml gearbox@5.3.blend
	blender --command extension build
	$(MAKE) validate

validate:
	blender --command extension validate ${TARGET}

clean:
	$(RM) ${TARGET}
