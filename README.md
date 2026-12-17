# Flutter Starter Examples

This is the sample code for my starter's guide "Introduction to Flutter". Each example is in its own file, so you can read them one at a time and play around with them.

## How to run it

You need Flutter 3.50 or newer.

```shell
flutter create .
flutter pub get
flutter run -d chrome
```

`flutter create .` adds the platform folders (android, ios, web and so on), which I did not put into the repo.

## What is inside

| File | Chapter in the guide |
|---|---|
| `lib/examples/counter.dart` | 4. Widgets |
| `lib/examples/profile_line.dart` | 5. Layouts |
| `lib/examples/navigation.dart` | 6. Navigation and User Input |
| `lib/examples/name_form.dart` | 6. Navigation and User Input |
| `lib/examples/todo_loading.dart` | 7. Working with Data |
| `lib/examples/homework_tracker.dart` | 8. Homework Tracker |

The test for the homework tracker is started with `flutter test`.

If you want to run the loading example in an Android release build, you also need the internet permission (see chapter 7).
