import 'dart:developer';

import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _getProfiles = FirebaseFunctions.instance
      .httpsCallable('get_profiles')
      .call();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('Home'),

        FutureBuilder(
          future: _getProfiles,
          builder: (BuildContext context, AsyncSnapshot snapshot) {
            // if (snapshot.hasError) {
            //   return Text(snapshot.error.toString());
            // }
            // if (!snapshot.hasData) {
            //   return const Text('loading from function...');
            // }
            //final List<String> profiles = snapshot.data!.data.cast<String>();
            return Column(
              children: [
                //Text(profiles[0]),
                ElevatedButton(
                  onPressed: () => log('YAGADOUIIIIILLEEEE !!!'),
                  child: const Text('msiaou'),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
