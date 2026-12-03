import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:parents_in_love/models/user_profile.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final Future<UserProfile> _currentUser = UserProfile.getCurrentOrCreate();
  final Future<HttpsCallableResult<String>> eee = FirebaseFunctions.instance
      .httpsCallable('on_request_example')
      .call();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('Home'),
        FutureBuilder<UserProfile>(
          future: _currentUser,
          builder: (BuildContext context, AsyncSnapshot<UserProfile> snapshot) {
            if (snapshot.hasError) {
              return Text(snapshot.error.toString());
            }
            if (!snapshot.hasData) {
              return const CircularProgressIndicator();
            }
            final UserProfile userProfile = snapshot.data!;
            return Text(userProfile.toFirestore().toString());
          },
        ),
        FutureBuilder<HttpsCallableResult<String>>(
          future: eee,
          builder:
              (
                BuildContext context,
                AsyncSnapshot<HttpsCallableResult<String>> snapshot,
              ) {
                if (snapshot.hasError) {
                  print(
                    'AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA: ${snapshot.error.toString()}',
                  );
                  return const Text('error !');
                }
                if (!snapshot.hasData) {
                  return const Text('loading from function...');
                }
                return Text(snapshot.data!.data);
              },
        ),
        ElevatedButton(
          onPressed: () => {FirebaseAuth.instance.signOut()},
          child: const Text('Sign Out'),
        ),
        ElevatedButton(
          onPressed: () async {
            final result = await FirebaseFunctions.instance
                .httpsCallable('on_request_example')
                .call();
            print('BBBBBBBBBBBBBBBBBBBBBBBBBBBBB: ${result.data as String}');
          },
          child: const Text('Call function'),
        ),
      ],
    );
  }
}
