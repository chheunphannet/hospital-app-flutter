.PHONY: hospital di injectable ferry gen watch clean rebuild

# Run the Flutter app
hospital:
	flutter run

# Generate GetIt + Injectable DI (along with Ferry, Freezed, JSON Serializable)
di:
	dart run build_runner build

# Alias for di
injectable: di

# Run all Dart/Flutter code generation (Ferry, Freezed, JSON Serializable, Injectable)
ferry:
	dart run build_runner build

# Alias for ferry / di
gen: di

# Watch for changes and regenerate automatically during development
watch:
	dart run build_runner watch

# Clear build_runner cache if generation gets stuck
clean:
	dart run build_runner clean

# Clean cache and run a fresh code generation build
rebuild: clean
	dart run build_runner build
