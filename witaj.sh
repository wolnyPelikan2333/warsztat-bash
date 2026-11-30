#!/usr/bin/env bash
# Shebang: wymusza uruchomienie skryptu przez bash znaleziony w PATH (czyli ten z Nix)

# Ustawienia bezpieczeństwa (strict mode):
# -e : przerwij skrypt natychmiast, gdy dowolne polecenie zwróci błąd
# -u : traktuj użycie niezdefiniowanej zmiennej jako błąd
# -o pipefail : zwróć błąd potoku (|), jeśli zawiedzie dowolny jego etap
set -euo pipefail

# Pobranie pierwszego argumentu pozycyjnego w bezpieczny sposób
# ${1:-} zwraca wartość $1 albo pusty ciąg, gdy argument nie został podany
imie="${1:-}"

# Definicja zmiennej przechowującej nazwę bieżącego katalogu
katalog_roboczy=$(pwd)

# Instrukcja warunkowa if: sprawdza, czy zmienna $imie nie jest pusta (-n)
if [[ -n "$imie" ]]; then
  # Gałąź wykonana, gdy podano niepusty pierwszy argument ($1)
  printf "Czesc, %s! Pracujesz w katalogu: %s\n" "$imie" "$katalog_roboczy"
else
  # Gałąź zapasowa wykonana, gdy skrypt wywołano bez argumentu
  printf "Czesc, gosci! Pracujesz w katalogu: %s\n" "$katalog_roboczy"
fi
