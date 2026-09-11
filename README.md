# Notes-APP 📝 — Notes App

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=flat&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-%230175C2.svg?style=flat&logo=dart&logoColor=white)
![Storage](https://img.shields.io/badge/Storage-SQLite-003B57)
![License](https://img.shields.io/badge/License-Unlicensed-lightgrey)

A notes app built with Flutter, with local storage, location tagging, and shake-gesture support.

---

## 📱 Features

| Area | Description |
|---|---|
| **Notes** | Create, edit, and manage notes stored locally |
| **Local Database** | Notes persisted with a SQLite database via Floor |
| **Location Tagging** | Attach a location to a note using device GPS |
| **Shake Gesture** | Shake-to-trigger support for quick actions |
| **Links in Notes** | Open URLs referenced inside a note |

## 🛠️ Tech Stack

| Category | Technology |
|---|---|
| Framework | Flutter |
| Local Database | `floor`, `sqflite` |
| Location | `geolocator`, `geocoding` |
| Gestures | `shake` |
| Utilities | `url_launcher`, `intl` |

## 📂 Project Structure

<details>
<summary>View folder structure</summary>

```
notes_app/
├── android/        # Android platform code
├── ios/            # iOS platform code
├── lib/            # Application source code
├── test/           # Unit tests
└── pubspec.yaml    # Dependencies & configuration
```

</details>


## Author

Built by [Youssef Mostafa](https://github.com/22ousefmostafa).

## License

This project is currently unlicensed.
