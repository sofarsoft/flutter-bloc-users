# Users List App

A Flutter application that displays a list of users and allows editing their
details locally. Built as a single-screen app using the BLoC architecture
pattern.

## Features

- Fetches a list of users from a mocked backend
- Displays each user (name, surname, fiscal code, email) in a card
- Tap a card to open a read-only detail view
- Switch to edit mode to modify user data locally (no backend write)
- State changes (edits) persist only for the duration of the session

## Architecture

The app follows a layered architecture with two internal packages:

```
users_list_app/
├── lib/
│   ├── app/              # App root, dependency wiring
│   └── user_list/
│       ├── bloc/         # BLoC: events, state, business logic
│       ├── data/         # Repository (domain model ↔ API boundary)
│       ├── models/       # Domain model (User)
│       ├── view/         # Screen widget + BLoC provider
│       └── widgets/      # Presentational widgets
└── packages/
    ├── user_api/         # Abstract UserApi interface + UserDTO
    └── mocked_user_api/  # In-memory mock implementation of UserApi
```

### Package separation

`user_api` defines the `UserApi` abstract interface and `UserDTO`.
`mocked_user_api` provides a concrete implementation backed by a hardcoded JSON
string. Swapping the mock for a real HTTP client requires no changes to the app
layer.

## Run

```sh
flutter pub get
flutter run
```

To regenerate Freezed files after model changes:

```sh
dart run build_runner build --delete-conflicting-outputs
```

## Dependencies

| Package                          | Purpose                                   |
| -------------------------------- | ----------------------------------------- |
| `flutter_bloc`                   | BLoC state management                     |
| `freezed` / `freezed_annotation` | Immutable models and sealed event classes |

## Choices and trade-offs

### Single UsersBloc

For a small single-page flow where the list, detail section, and edit all
operate on the same local source of truth the choice was to use a single
`UserListBloc` rather than splitting the flow into a separate list and detail
blocs. Splitting the state across multiple blocs would have introduced
additional synchronization between the two.

### Local-only edits

The mocked backend is read-only from the application's point of view. Submitting
the edit form does not call the mocked API. Instead, the BLoC applies the edited
draft to the current in-memory users state.

### Repository kept inside the feature

The project intentionally does not extract the repository into a separate local
package.

A separate repository package would make sense if the repository were acting as
a shared domain boundary or as a composition layer over multiple APIs, services,
or persistence mechanisms. In this exercise, the repository is a small feature
adapter over a single mocked API, so keeping it inside the users feature avoids
unnecessary ceremony while preserving a clear separation from the presentation
and BLoC layers.

### Freezed for events and states

`freezed` is used to define BLoC events and states.

This adds a code generation dependency, but it keeps the BLoC model concise and
reduces repetitive boilerplate for immutable states, event unions, equality, and
copy semantics. For this exercise, it makes the state transitions easier to read
and keeps the focus on the flow rather than on manually maintaining state
classes.

### No separate UI model

The feature uses a single user model at the feature level rather than
introducing additional UI-specific models.

For a larger application, separate UI models could be useful when presentation
requirements diverge from domain/data models. In this exercise, the displayed
fields map directly to the editable user data, so introducing a separate UI
model would add an extra transformation layer without a current need.

```

```
