.PHONY: build
build:
	colcon build --symlink-install

.PHONY: clean
clean:
	rm -rf build/ install/ log/
