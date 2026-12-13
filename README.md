# MINT SIGNER — cloud IPA build starter

This is an iPhone-friendly starter project plus a GitHub Actions workflow.

## Important
- The workflow builds an **unsigned** iOS IPA on a GitHub-hosted macOS runner.
- An unsigned IPA will not install directly. Sign it separately with an authorized certificate and matching provisioning profile.
- The iOS app included here is a simple ZIP-picker demo. It does not extract, sign, or install apps.
- GitHub Actions builds the app project in this repository; it does not take a ZIP uploaded inside the demo app.

## Build from iPhone
1. Create a GitHub repository.
2. Extract this ZIP in the Files app if possible, then upload the project contents to the repository. Keep `project.yml`, `MintSigner/`, and `.github/` at the repository root.
3. If iOS Files hides `.github`, create the workflow on GitHub's website: **Add file → Create new file**, then name it exactly `.github/workflows/build-ipa.yml`. Paste the workflow from this ZIP.
4. Open the repository's **Actions** tab and run **Build unsigned IPA**.
5. When complete, open the workflow run and download the `MintSigner-unsigned-IPA` artifact.

## Why XcodeGen?
The workflow installs XcodeGen on the macOS runner and generates the `.xcodeproj`, avoiding a fragile hand-authored Xcode project file.
