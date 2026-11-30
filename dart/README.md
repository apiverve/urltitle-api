# URL Title API - Dart/Flutter Client

URL Title fetches the HTML title tag of any web page in real time from a target URL. Paid plans also retrieve an array of every H1 heading tag found on the page.

[![pub package](https://img.shields.io/pub/v/apiverve_urltitle.svg)](https://pub.dev/packages/apiverve_urltitle)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

This is the Dart/Flutter client for the [URL Title API](https://apiverve.com/marketplace/urltitle?utm_source=dart&utm_medium=referral&utm_content=readme).

## Installation

Add this to your `pubspec.yaml`:

```yaml
dependencies:
  apiverve_urltitle: ^1.2.7
```

Then run:

```bash
dart pub get
# or for Flutter
flutter pub get
```

## Usage

```dart
import 'package:apiverve_urltitle/apiverve_urltitle.dart';

void main() async {
  final client = UrltitleClient('YOUR_API_KEY');

  try {
    final response = await client.execute({
      'url': 'https://en.wikipedia.org/wiki/HTML_element'
    });

    print('Status: ${response.status}');
    print('Data: ${response.data}');
  } catch (e) {
    print('Error: $e');
  }
}
```

## Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "title": "HTML element - Wikipedia",
    "h1": [
      "HTML element"
    ]
  }
}
```

## API Reference

- **API Home:** [URL Title API](https://apiverve.com/marketplace/urltitle?utm_source=dart&utm_medium=referral&utm_content=readme)
- **Documentation:** [docs.apiverve.com/ref/urltitle](https://docs.apiverve.com/ref/urltitle?utm_source=dart&utm_medium=referral&utm_content=readme)

## Authentication

All requests require an API key. Get yours at [apiverve.com](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme).

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Built with Dart for [APIVerve](https://apiverve.com?utm_source=dart&utm_medium=referral&utm_content=readme)
