# CINEMOTION AI STUDIO

Open-source Flutter starter for an AI-assisted motion graphics and video editing studio.

## Current status — v0.2.0

- Arabic RTL home screen and prompt entry.
- Import media using `file_picker`.
- Aspect-ratio and quality selectors.
- First editor shell with preview placeholder, playhead, selectable timeline layers, and tool shortcuts.
- GitHub Actions workflow for cloud APK builds.

**Important:** This is an early UI prototype. It does not yet render a video, generate AI video, perform beat detection, or export MP4. The timeline and preview are interface scaffolding, not a functioning render engine.

## Build locally

```bash
flutter pub get
flutter analyze
flutter build apk --release
```

## Build without a computer

1. Create a GitHub repository and upload this project, including the hidden `.github` folder.
2. Open the repository's **Actions** tab.
3. Select **Build Android APK** and choose **Run workflow** (or push to `main`).
4. When the workflow finishes, open its run and download the `cinemotion-ai-studio-release-apk` artifact.

## Open source

MIT License. Keep API keys out of source control; future AI providers should be called through a server-side proxy or user-supplied configuration.
