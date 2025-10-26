# Real Estate Single‑Page (Flutter Web)

Responsive, bilingual template for a real estate agent. One‑page layout with top app bar and smooth scrolling between sections. Agent content and property data are fully separated into config files for easy reuse.

## Structure

- `lib/config/agent_config.dart` – single source of truth for agent‑specific content (name, bio EN/ES, contact, social, gallery).
- `lib/config/properties.dart` – list of properties; easy to add/remove/edit. Each property includes EN/ES fields and image paths.
- `lib/localization/ui_strings.dart` – shared UI strings (menu labels, section titles) in English and Spanish.
- `assets/agent/` – agent images.
- `assets/properties/<Folder>/` – property images by folder.

Assets are already declared in `pubspec.yaml`.

## Run

```
flutter run -d chrome
```

or build for the web:

```
flutter build web
```

Open `build/web/index.html` in a static server.

## Customize for another agent

1) Edit `lib/config/agent_config.dart`
- `agentName`, `titleEn/titleEs`, `aboutEn/aboutEs`
- `email`, `phone`, `whatsapp`, `location`
- `heroImage` and `gallery` paths under `assets/`

2) Edit/add properties in `lib/config/properties.dart`
- Update fields and image paths. To add images, drop them under `assets/properties/<YourFolder>/` and add the folder to `pubspec.yaml` if it’s new.

3) Optional: tweak generic UI text in `lib/localization/ui_strings.dart`.

## Notes

- Language toggle lives in the top bar (EN/ES) and uses simple `setState`, no extra i18n package.
- External links (email/phone/WhatsApp) use `url_launcher`.
