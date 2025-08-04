import 'package:flutter_application_2/Model/questions.dart';

const questions = [
  Questions("What are the main building blocks of flutter Ui", [
    'Widgets',
    'Components',
    'Blocks',
    'Functions',
  ], 'Widgets'),
  Questions('How are Flutter UIs built?', [
    'By combining widgets in code',
    'By combining widgets in a visual editor',
    'By defining widgets in config files',
    'By using XCode for iOS and Android Studio for Android',
  ], 'By combining widgets in code'),
  Questions('What\'s the purpose of a StatefulWidget?', [
    'Update UI as data changes',
    'Update data as UI changes',
    'Ignore data changes',
    'Render UI that does not depend on data',
  ], 'Update UI as data changes'),
  Questions(
    'Which widget should you try to use more often: StatelessWidget or StatefulWidget?',
    [
      'StatelessWidget',
      'StatefulWidget',
      'Both are equally good',
      'None of the above',
    ],
    'StatelessWidget',
  ),
  Questions(
    'What happens if you change data in a StatelessWidget?',
    [
      'The UI is not updated',
      'The UI is updated',
      'The closest StatefulWidget is updated',
      'Any nested StatefulWidgets are updated',
    ],
    'The UI is not updated',
  ),
  Questions(
    'How should you update data inside of StatefulWidgets?',
    [
      'By calling setState()',
      'By calling updateData()',
      'By calling updateUI()',
      'By calling updateState()',
    ],
    'By calling setState()',
  ),
  Questions('Which widget is used to create a scrollable list of items?', [
    'Column',
    'Row',
    'ListView',
    'Container',
  ], 'ListView'),
  Questions(
    'What lifecycle method is called when a StatefulWidget is removed from the widget tree permanently?',
    ['dispose()', 'deactivate()', 'didUpdateWidget()', 'initState()'],
    'dispose()',
  ),
  Questions(
    'How do you make a widget rebuild when its parent provides new data?',
    [
      'Call setState() in parent',
      'Use a StatelessWidget instead',
      'Pass new data through constructor and rely on Flutter\'s diffing',
      'Manually refresh UI via callback',
    ],
    'Pass new data through constructor and rely on Flutter\'s diffing',
  ),
  Questions(
    'Which widget should you use to add space between widgets with fixed dimensions?',
    ['Spacer', 'Expanded', 'SizedBox', 'Flexible'],
    'SizedBox',
  ),
  Questions(
    'What is the purpose of the `FutureBuilder` widget?',
    [
      'To build widgets based on streaming data',
      'To build UI that depends on the result of a Future',
      'To manage animation states',
      'To handle user input asynchronously',
    ],
    'To build UI that depends on the result of a Future',
  ),
  Questions(
    'Which of these is the correct way to apply padding of 16 on all sides?',
    [
      'Padding(padding: EdgeInsets.all(16), child: ...)',
      'Container(margin: EdgeInsets.all(16), child: ...)',
      'Padding(padding: EdgeInsets.symmetric(horizontal:16), child: ...)',
      'Container(padding: EdgeInsets.only(16), child: ...)',
    ],
    'Padding(padding: EdgeInsets.all(16), child: ...)',
  ),
  Questions(
    'What does `Navigator.pop(context)` do?',
    [
      'Opens a new screen',
      'Closes the current screen and returns to previous',
      'Refreshes current screen',
      'Replaces the current route with a new one',
    ],
    'Closes the current screen and returns to previous',
  ),
  Questions(
    'Which widget would you use to perform an action when the user taps on a non-button widget?',
    ['GestureDetector', 'Container', 'Align', 'Positioned'],
    'GestureDetector',
  ),
  Questions(
    'How do you define a constant value that won’t rebuild unnecessarily in widget tree?',
    [
      'Use final keyword',
      'Wrap with StatefulWidget',
      'Use const constructor',
      'Store it in a variable inside build()',
    ],
    'Use const constructor',
  ),
  Questions(
    'Which of the following is best practice for heavy computation in Flutter to avoid blocking UI?',
    [
      'Run in build() method',
      'Use setState() heavily',
      'Offload to isolate',
      'Use multiple StatefulWidgets',
    ],
    'Offload to isolate',
  ),
  Questions(
    'What widget should you use to add a material design app structure?',
    ['Scaffold', 'Container', 'MaterialApp', 'AppBar'],
    'Scaffold',
  ),
  Questions('Which method is called every time a widget is rebuilt?', [
    'initState()',
    'build()',
    'dispose()',
    'didChangeDependencies()',
  ], 'build()'),
  Questions(
    'What is the main function of the `pubspec.yaml` file?',
    [
      'Store app icons',
      'Configure dependencies and assets',
      'Write app logic',
      'Define widget hierarchy',
    ],
    'Configure dependencies and assets',
  ),
  Questions(
    'Which widget is best for displaying a short message at the bottom of the screen?',
    ['Snackbar', 'Toast', 'AlertDialog', 'Card'],
    'Snackbar',
  ),
  Questions('Which command is used to create a new Flutter project?', [
    'flutter start project',
    'flutter init',
    'flutter create',
    'flutter new',
  ], 'flutter create'),
  Questions('Which widget is used to clip its child with rounded corners?', [
    'ClipRRect',
    'Container',
    'Padding',
    'ClipOval',
  ], 'ClipRRect'),
  Questions(
    'Which parameter in ListView.builder determines how many items will be built?',
    ['itemCount', 'itemBuilder', 'itemExtent', 'scrollDirection'],
    'itemCount',
  ),
  Questions('Which widget should you use to detect swiping gestures?', [
    'GestureDetector',
    'InkWell',
    'Dismissible',
    'Draggable',
  ], 'GestureDetector'),
  Questions('Which function is the entry point of every Flutter app?', [
    'start()',
    'runApp()',
    'main()',
    'initState()',
  ], 'main()'),
  Questions(
    'How can you make a widget take all available space in a Row?',
    [
      'Wrap with Expanded',
      'Wrap with Padding',
      'Wrap with Align',
      'Wrap with Center',
    ],
    'Wrap with Expanded',
  ),
  Questions(
    'Which widget allows you to overlay widgets on top of each other?',
    ['Stack', 'Column', 'Row', 'Align'],
    'Stack',
  ),
  Questions(
    'What is hot reload in Flutter?',
    [
      'Restarting the app from scratch',
      'Updating code without losing current state',
      'Automatically deploying the app',
      'Compiling the app faster for release',
    ],
    'Updating code without losing current state',
  ),
  Questions(
    'Which command shows all globally installed Flutter packages and plugins?',
    ['flutter packages', 'flutter doctor', 'flutter pub', 'flutter devices'],
    'flutter doctor',
  ),
];
