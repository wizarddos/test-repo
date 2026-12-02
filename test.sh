#!/usr/bin/env bash

# Opcjonalnie: przerywa działanie skryptu przy pierwszym nieobsłużonym błędzie
set -e

# Funkcja wyświetlająca pomoc
pokaz_pomoc() {
    echo "Użycie: $0 [ok|fail]"
    echo "  ok   - uruchamia skrypt z wynikiem poprawnym (exit code 0)"
    echo "  fail - uruchamia skrypt z wynikiem niepoprawnym (exit code 1)"
}

# Sprawdzenie, czy podano dokładnie jeden argument
if [[ $# -ne 1 ]]; then
    echo "Błąd: Wymagany jest dokładnie jeden argument." >&2
    pokaz_pomoc
    exit 2
fi

TRYB="$1"

case "$TRYB" in
    ok)
        echo "Rozpoczynam wykonywanie zadania..."
        # Tutaj umieść właściwą logikę skryptu
        echo "Sukces! Operacja zakończona poprawnie."
        exit 0
        ;;
    fail)
        echo "Rozpoczynam wykonywanie zadania..."
        # Komunikaty o błędach kierujemy na standardowe wyjście błędów (stderr)
        echo "Błąd krytyczny: Symulacja niepowodzenia operacji." >&2
        exit 1
        ;;
    *)
        echo "Błąd: Nieznany argument '$TRYB'." >&2
        pokaz_pomoc
        exit 2
        ;;
esac
