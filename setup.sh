#!/bin/bash
echo "🚀 Setting up Electronics POS Environment..."

echo "📦 Installing Dependencies..."
flutter pub get

echo "🧱 Generating Code (Hive Adapters)..."
flutter pub run build_runner build --delete-conflicting-outputs

echo "✅ Setup Complete. Run 'flutter run' to start."
