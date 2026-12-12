# Rahul Sharma — Flutter Developer Portfolio

A responsive Flutter Web portfolio with dark/light theme switching.

## Run locally
1. Install Flutter (stable) and enable web:
   `flutter config --enable-web`
2. From this directory:
   `flutter pub get`
   `flutter run -d chrome`

## Build for deployment
`flutter build web --release`

The production site is generated in `build/web`.

## Deploy to Vercel
1. Push this project to a GitHub repository.
2. Import the repository in Vercel.
3. Build command: `flutter build web --release`
4. Output directory: `build/web`
5. Add Flutter to the build environment (or use a Flutter-enabled build image/build script).
6. Assign `rahulsharma.vercel.app` if it is available.

`vercel.json` includes an SPA rewrite. If Vercel's build environment does not have Flutter installed, use a Flutter-enabled deployment workflow or build locally and deploy `build/web`.

## Before publishing
- Verify the WhatsApp number and email shown in the CV.
- Add your GitHub profile URL if you want it displayed.
- Replace project preview mockups with verified Play Store/App Store screenshots.
- Add verified store links to each project. Do not publish client-confidential screenshots or links without permission.
- Confirm the desired public contact details.
