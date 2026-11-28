# catalog_app

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

Layout Choices and Breakpoints

The app is designed to provide better viewing on all kinds of screens. For phones and smaller devices under 600 pixels wide, it shows a vertical list of items since that works better for tiny screens. If you're using something between 600 and 839 pixels, it switches to a two-column GridView to show products more effectively. And for screens that are 840 pixels or wider, you'll see a three-column GridView to take full advantage of the space. The LayoutBuilder widget figures out the screen size and picks the best layout automatically.