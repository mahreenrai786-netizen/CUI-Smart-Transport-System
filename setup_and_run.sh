#!/usr/bin/env bash
echo "=== CUI Smart Transport: first time setup ==="
flutter create . --project-name cui_smart_transport --platforms=android,ios,web
flutter pub get
flutter run
