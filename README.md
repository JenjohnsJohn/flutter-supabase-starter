# flutter-supabase-starter

Supabase bootstrap with isolated initialization and a failure screen.

**Developer preview · MIT**

Use flutter run with --dart-define=SUPABASE_URL=... and --dart-define=SUPABASE_PUBLISHABLE_KEY=... in the host. Never embed a service role credential. CI uses synthetic responses. Live service configuration is external.

Use stable Flutter. In a separate directory run `flutter create --project-name flutter_supabase_starter demo`. Replace the generated lib, test and pubspec.yaml with this project’s versions, then run `flutter run` from demo.

## Check locally

```sh
flutter pub get
flutter analyze lib test
flutter test
```

See [next steps](ROADMAP.md) and [contribution guidance](CONTRIBUTING.md).
