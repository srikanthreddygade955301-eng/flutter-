# ASIC VLSI Workshop — Flutter Web

Responsive Flutter frontend for an ASIC/VLSI protocol learning platform.

## 1. Install Flutter

Install Flutter from the official Flutter documentation:
https://docs.flutter.dev/get-started/install

Then verify:

```bash
flutter doctor
flutter config --enable-web
```

## 2. Run locally

```bash
flutter pub get
flutter run -d chrome
```

Or:

```bash
flutter run -d web-server
```

## 3. Build production web

```bash
flutter build web --release
```

The production website is created in:

```text
build/web/
```

## 4. GitHub deployment — recommended

This project includes:

```text
.github/workflows/deploy.yml
```

Create a GitHub repository, for example:

```text
asic-vlsi-workshop
```

Then:

```bash
git init
git add .
git commit -m "Initial Flutter ASIC VLSI Workshop"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/asic-vlsi-workshop.git
git push -u origin main
```

GitHub Actions will automatically build and deploy the Flutter web app.

On GitHub:

1. Open **Settings**
2. Open **Pages**
3. Under **Build and deployment**, choose **GitHub Actions**
4. Push to `main`
5. Open the Pages URL shown by GitHub

## 5. Repository URL / base path

The included GitHub Actions workflow automatically uses the repository name as Flutter's `--base-href`, so a project repository such as:

```text
https://github.com/YOUR_USERNAME/asic-vlsi-workshop
```

will be built for:

```text
/asic-vlsi-workshop/
```

For a custom domain, change the base href to `/` and configure the domain in GitHub Pages.

## 6. Important

GitHub Pages is static hosting. The frontend works without a backend.

For real user accounts, saved progress, certificates, payments, quizzes with stored scores, etc., connect a backend such as Firebase or Supabase later.

## Project structure

```text
lib/
  main.dart
web/
.github/
  workflows/
    deploy.yml
pubspec.yaml
README.md
```
