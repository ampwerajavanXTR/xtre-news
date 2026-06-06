# NewsFlash - Flutter News App (Supabase Edition)

A modern Android news application connected to your own Supabase database.
You control all the articles, categories, images and authors.

## Setup Instructions

### Step 1 — Add Your Supabase Credentials
Open `lib/main.dart` and replace these two lines:

```dart
url: 'YOUR_SUPABASE_URL',          // e.g. https://xyzxyz.supabase.co
anonKey: 'YOUR_SUPABASE_ANON_KEY', // starts with eyJ...
```

Find your credentials in Supabase → Settings → API

### Step 2 — Add increment_views Function (Supabase SQL Editor)
Run this in your Supabase SQL Editor:

```sql
create or replace function increment_views(article_id uuid)
returns void as $$
  update articles set views = views + 1 where id = article_id;
$$ language sql;
```

### Step 3 — Install Dependencies
```bash
flutter pub get
```

### Step 4 — Run the App
```bash
flutter run
```

### Step 5 — Build APK for Distribution
```bash
flutter build apk --release
# APK at: build/app/outputs/flutter-apk/app-release.apk
```

---

## How to Publish Articles (Your Admin Workflow)

Until the admin panel is built, you can add articles directly in Supabase:

1. Go to Supabase → Table Editor → articles
2. Click Insert row
3. Fill in: title, summary, content, cover_image_url, category_id, status = 'published'

For images:
1. Go to Supabase → Storage → news-images
2. Upload your image
3. Click the image → Copy URL → paste into cover_image_url

---

## Project Structure
```
lib/
├── main.dart                        # App entry + Supabase init
├── models/
│   └── article.dart                 # Article model (Supabase)
├── services/
│   ├── news_service.dart            # Supabase queries
│   └── news_provider.dart           # State management
├── screens/
│   ├── home_screen.dart             # Main news feed
│   ├── article_detail_screen.dart   # Full article view
│   └── search_screen.dart           # Search articles
└── widgets/
    ├── article_card.dart            # News card
    └── category_chip.dart           # Category filter
```

---

## Free Hosting for the APK

| Platform        | Cost | Notes                          |
|-----------------|------|--------------------------------|
| GitHub Releases | Free | Upload APK as release asset    |
| Amazon Appstore | Free | No publishing fee              |
| APKPure         | Free | Direct APK distribution        |
| F-Droid         | Free | Open source apps only          |

## Tech Stack
- **Flutter** - UI framework
- **Supabase** - Database, Storage, Auth
- **Provider** - State management
- **cached_network_image** - Image caching
- **timeago** - Relative timestamps
- **shimmer** - Loading skeletons
- **google_fonts** - Nunito typography
- **flutter_staggered_animations** - List animations
- **share_plus** - Share articles
