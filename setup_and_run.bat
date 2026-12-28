@echo off
echo === CUI Smart Transport: first time setup ===
call flutter create . --project-name cui_smart_transport --platforms=android,ios,web
call flutter pub get
call flutter run
