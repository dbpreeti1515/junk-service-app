import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';

import '../../../utils/logging/logger.dart';

class PersonalInfoRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final ImagePicker _picker = ImagePicker();



  Future<void> updateUser({
    required String name,
    required String email,
    required String eirCode,
    required String contact,
  }) async{
    User? user = _auth.currentUser;

    if(user != null){
      String uid = user.uid;

      try{
        await _firestore.collection('providers').doc(uid).update({
          'authInfo.name': name,
          'authInfo.email': email,
          'authInfo.eircode': eirCode,
          'authInfo.contact': contact,
          'authInfo.userId': uid,
        });
        TLoggerHelper.debug('-----PROVIDER Info Update----');
      }
      catch(e){
        TLoggerHelper.error('user profile update Error', e);
        throw 'Failed to update user profile: $e';
      }
    }
  }




  Future<void> updateUserProfilePic(File imageFile) async{
    User? user = _auth.currentUser;

    if(user != null){
      String uid = user.uid;

      try{
        Reference ref = _storage.ref().child("providers/${user.uid}/profileImage/image");
        UploadTask uploadTask = ref.putFile(imageFile);
        TaskSnapshot snapshot = await uploadTask;

        // Get download URL
        String downloadUrl = await snapshot.ref.getDownloadURL();

        await _firestore.collection('providers').doc(uid).update({
          'businessInfo.companyLogo': downloadUrl,
          'authInfo.userId': uid,
        });
        TLoggerHelper.debug('-----User profilePic Update----');
      }
      catch(e){
        TLoggerHelper.error('user profilePic update Error', e);
        throw 'Failed to update user profilePic: $e';
      }
    }
  }


  /// Function to pick an image from gallery or camera
  Future<File?> pickImage(ImageSource source) async {
    final pickedFile = await _picker.pickImage(source: source);
    if (pickedFile != null) {
      return File(pickedFile.path);
    }
    return null;
  }

}