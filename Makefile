.PHONY: hospital ferry gen watch clean

# Run the Flutter app
hospital:
	flutter run

# Run all Dart/Flutter code generation (Ferry, Freezed, JSON Serializable)
ferry:
	dart run build_runner build

# Alias for ferry (since build_runner generates Freezed & JSON models too)
gen: ferry

# Watch for changes and regenerate automatically during development
watch:
	dart run build_runner watch

# Clear build_runner cache if generation gets stuck
clean:
	dart run build_runner clean
