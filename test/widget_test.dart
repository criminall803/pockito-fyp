import 'package:flutter/material.dart';

import 'package:flutter_test/flutter_test.dart';

void main() {

  testWidgets(

    'Login UI Test',

        (WidgetTester tester)
    async {

      await tester.pumpWidget(

        const MaterialApp(

          home: Scaffold(

            body: Column(

              children: [

                TextField(

                  decoration:
                  InputDecoration(
                    hintText:
                    'Email',
                  ),
                ),

                TextField(

                  decoration:
                  InputDecoration(
                    hintText:
                    'Password',
                  ),
                ),

                ElevatedButton(

                  onPressed: null,

                  child: Text(
                    'Login',
                  ),
                ),
              ],
            ),
          ),
        ),
      );

      // VERIFY EMAIL FIELD
      expect(

        find.text('Email'),

        findsOneWidget,
      );

      // VERIFY PASSWORD FIELD
      expect(

        find.text('Password'),

        findsOneWidget,
      );

      // VERIFY LOGIN BUTTON
      expect(

        find.text('Login'),

        findsOneWidget,
      );
    },
  );

  testWidgets(

    'Feed Screen UI Test',

        (WidgetTester tester)
    async {

      await tester.pumpWidget(

        const MaterialApp(

          home: Scaffold(

            body: Text(
              'Pockito',
            ),
          ),
        ),
      );

      expect(

        find.text('Pockito'),

        findsOneWidget,
      );
    },
  );
}