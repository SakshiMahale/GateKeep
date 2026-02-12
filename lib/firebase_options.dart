import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError('Platform not supported');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey:
        'AIzaSyBftAycq6EDDCYiY0EEtBTQJ8jZ11ld9ss', // From google-services.json
    appId: '1:1231331883:android:9c1a76d4945db4cd7e806e',
    messagingSenderId: '1231331883',
    projectId: 'gatekeep-vms',
    storageBucket: 'gatekeep-vms.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBftAycq6EDDCYiY0EEtBTQJ8jZ11ld9ss',
    appId: '1:1231331883:android:9c1a76d4945db4cd7e806e',
    messagingSenderId: '1231331883',
    projectId: 'gatekeep-vms',
    storageBucket: 'gatekeep-vms.appspot.com',
    iosBundleId: 'com.yourcompany.gatekeep',
  );
}
