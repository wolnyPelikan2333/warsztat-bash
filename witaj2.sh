#!/usr/bin/env bash
# Shebang: uruchamia skrypt przez bash znaleziony w PATH (środowisko Nix)

# Ustawienia bezpieczeństwa:
# -e : kończy skrypt przy błędzie polecenia
# -u : traktuje nieustawione zmienne jako błąd
# -o pipefail : wykrywa błąd w dowolnym miejscu potoku (|)
set -euo pipefail

# Definicja jedynego uprawnionego imienia
uprawnione_imie="Michal"

# Pobranie pierwszego argumentu pozycyjnego w bezpieczny sposób
# ${1:-} zwraca wartość $1 albo pusty ciąg, gdy nie podano argumentu
podane_imie="${1:-}"

# Pobranie bieżącego katalogu roboczego
katalog_roboczy=$(pwd)

# Instrukcja warunkowa: sprawdza czy podane imię jest równe uprawnionemu (==)
if [[ "$podane_imie" == "$uprawnione_imie" ]]; then
  # Gałąź sukcesu: imię się zgadza
  printf "Witaj %s, potwierdzam uprawnienia do prac w katalogu: %s\n" "$podane_imie" "$katalog_roboczy"
else
  # Gałąź odmowy: imię jest inne lub nie podano żadnego argumentu
  printf "Odmowa dostepu do katalogu: %s\n" "$katalog_roboczy"
  # Zakończenie skryptu z kodem błędu 1 (informacja dla powłoki, że operacja się nie powiodła)
  exit 1
fi
