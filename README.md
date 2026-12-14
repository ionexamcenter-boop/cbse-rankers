# CBSE RANKERS (Phase 1-2: student app, sample data)

## Build the APK from your phone (no laptop)
1. Create a free GitHub account and a new repository.
2. Upload every file in this folder (keep the .github/workflows folder).
3. Open the Actions tab, choose "Build APK", press Run workflow.
4. After about 8 minutes, open the finished run and download "cbse-rankers-apk". Unzip, install app-release.apk.

## Build on a laptop
flutter create . --project-name cbse_rankers --org in.cbserankers --platforms=android
flutter pub get
flutter build apk --release
