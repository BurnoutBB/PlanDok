# PlanDok

Przeglądarkowa aplikacja do wizualnego śledzenia postępu dokumentacji pomieszczeń na planach budynku w formacie PDF.

## Funkcje

- Wczytywanie planów budynku w formacie **PDF** z zachowaniem jakości wektorowej
- Obsługa **wielu kondygnacji** — każda jako osobna zakładka
- Zaznaczanie pomieszczeń bezpośrednio na planie przez rysowanie prostokątów
- Automatyczne wykrywanie statusu pomieszczenia na podstawie **struktury folderów na dysku**
- Przeglądarka plików dla każdego pomieszczenia z podglądem zdjęć
- Viewer **zdjęć 360°** (equirectangular) — plik `360.jpg` w folderze pomieszczenia
- Podgląd **plików tekstowych** bezpośrednio w aplikacji
- **Autosave** — dane zapisywane automatycznie do `plandok.json` w folderze projektu
- Przenośność — `plandok.json` działa na każdym komputerze z dostępem do folderu projektu

## Struktura folderów

Aplikacja wykrywa kondygnacje automatycznie na podstawie plików PDF w folderze projektu. Jedynym wymogiem jest żeby **folder kondygnacji miał taką samą nazwę jak plik PDF** (bez rozszerzenia):

```
chrome-win64/
├── chrome.exe
projekt/
├── plandok.json          ← generowany automatycznie
├── pietro_0.pdf
├── pietro_0/             ← ta sama nazwa co PDF
│   ├── salon/
│   ├── toaleta/
│   └── biblioteka/
├── pietro_1.pdf
└── pietro_1/
    └── gabinet/
```

Pomieszczenie jest oznaczane jako **zielone** jeśli odpowiadający mu podfolder istnieje w folderze kondygnacji, **czerwone** jeśli nie.

## Uruchomienie

Aplikacja składa się z pojedynczego pliku `plan.html`. Wymaga przeglądarki **Chrome** lub **Edge** ze względu na wykorzystanie [File System Access API](https://developer.chrome.com/docs/capabilities/web-apis/file-system-access).

> ⚠️ Repozytorium nie zawiera przeglądarki Chrome. Pobierz **Chrome for Testing** (wersja portable, bez instalacji) ze strony:
> [googlechromelabs.github.io/chrome-for-testing](https://googlechromelabs.github.io/chrome-for-testing/)

### Uruchomienie przez plik BAT (Windows)

Utwórz plik `PlanDok.bat` obok `plan.html`:

```bat
@echo off
set DIR=%~dp0
"%DIR%chrome-win64\chrome.exe" --start-maximized --disable-infobars "file:///%DIR%plan.html"
```

### Pierwsze uruchomienie

1. Uruchom aplikację
2. Kliknij **Otwórz folder projektu** i wskaż folder zawierający pliki PDF i podfoldery kondygnacji
3. Aplikacja automatycznie wczyta plany i przeskanuje foldery

Przy kolejnych uruchomieniach na tym samym komputerze folder projektu wczytuje się automatycznie.

## Technologie

- [PDF.js](https://mozilla.github.io/pdf.js/) — renderowanie PDF w przeglądarce
- [Three.js](https://threejs.org/) — viewer zdjęć 360°
- File System Access API — odczyt i zapis plików lokalnych
- IndexedDB — zapamiętanie folderu projektu między sesjami
