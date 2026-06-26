# Variables
XDG_CONFIG_HOME ?= $(HOME)/.config
TARGET_DIR      := $(XDG_CONFIG_HOME)/labwc

.PHONY: all install clean reload help

help:
	@echo "Available targets:"
	@echo "  make install   - Safely symlink configurations and reload labwc"
	@echo "  make reload    - Reload labwc configuration dynamically"
	@echo "  make clean     - Remove target configurations"

install:
	@echo "Deploying labwc configuration..."
	mkdir -p $(TARGET_DIR)

	ln -sf $(PWD)/autostart $(TARGET_DIR)/autostart
	ln -sf $(PWD)/rc.xml $(TARGET_DIR)/rc.xml
	@echo "Deployment complete."
	$(MAKE) reload

reload:
	@echo "Reloading labwc configuration..."
	@labwc --reconfigure 2>/dev/null || echo "Labwc isn't running right now, config updated for next boot!"

clean:
	@echo "Cleaning up deployed configuration..."
	rm -f $(TARGET_DIR)/autostart
	rm -f $(TARGET_DIR)/rc.xml
