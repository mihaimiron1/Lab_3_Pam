lab 3 pam

Aplicație Flutter de fitness pentru Android (varianta 3): stare gestionată cu Cubit (`flutter_bloc`), date încărcate asincron din `assets/data/fitness_data.json`.

## Rulare

Conectează un telefon Android sau pornește un emulator, apoi rulează:

```bash
flutter pub get
flutter run
```

Imaginile și iconițele se descarcă de pe internet, iar fontul este inclus în aplicație.

## Structură

```text
lib/
  app/        MaterialApp și provider-ele globale
  core/       temă și widget-uri reutilizabile
  data/       modele și FitnessRepository (citește JSON-ul)
  features/
    home/         HomeCubit, ecranele Home și See All, widget-urile lor
    gym_details/  GymDetailsCubit, ecranul de detalii, widget-urile lui
test/         teste pentru repository, Cubit-uri și interfață
```

## Stări și funcționalități

- **Loading**: indicator afișat cât timp se citește JSON-ul.
- **Success**: conținutul paginii.
- **Empty**: nu există rezultate pentru căutarea sau filtrul ales, de exemplu filtrul Pilates.
- **Error**: JSON-ul lipsește sau este invalid; ecranul are un buton „Try again”.
- Căutare, filtrare, sortare și favorite, în secțiunea Workout Programs.
- Navigare către detalii din cardurile Workout Programs și din butonul „Start Now”.

## Teste

```bash
flutter test
```
