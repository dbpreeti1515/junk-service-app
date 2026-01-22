// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_sound/public/flutter_sound_recorder.dart';
// import 'package:get/get.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:permission_handler/permission_handler.dart';
// import 'package:speech_to_text/speech_to_text.dart' as stt;
// import '../models/chat_room_model.dart';
// import '../repositories/chat_repository.dart';

// // ** NOT USED IN THIS VERSION
// class ChatAudioController extends GetxController {
//   static ChatAudioController instance = Get.find();

//   final ChatRepository _chatRepository = ChatRepository();

//   // Audio Components
//   final AudioPlayer _audioPlayer = AudioPlayer();
//   final FlutterSoundRecorder _audioRecorder = FlutterSoundRecorder();
//   final stt.SpeechToText _speech = stt.SpeechToText();

//   // Observables
//   RxString audioDuration = '00:00'.obs;
//   RxString recordingDuration = '00:00'.obs;
//   RxDouble playbackProgress = 0.0.obs;
//   RxInt totalDuration = 0.obs;
//   RxInt progressDuration = 0.obs;
//   RxBool isRecording = false.obs;
//   RxBool isCancelled = false.obs;
//   RxBool isListening = false.obs;
//   RxString playingUrl = ''.obs;

//   Timer? _timer;
//   int _seconds = 0;

//   @override
//   void onInit() async {
//     super.onInit();
//     await _audioRecorder.openRecorder();
//     _audioPlayer.setLoopMode(LoopMode.off);
//   }

//   // Duration Utility Methods
//   int _durationToSeconds(String duration) {
//     List<String> parts = duration.split(':');
//     return (int.parse(parts[0]) * 60) + int.parse(parts[1]);
//   }

//   String _formatDuration(int seconds) {
//     return '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';
//   }

//   // Audio Playback
//   Future<void> playAudio(String audioUrl, String duration) async {
//     try {
//       int totalDurationInSeconds = _durationToSeconds(duration);

//       if (_audioPlayer.playerState.processingState == ProcessingState.idle ||
//           _audioPlayer.playerState.processingState ==
//               ProcessingState.completed) {
//         await _audioPlayer.setUrl(audioUrl);
//         playingUrl.value = audioUrl;
//         _startPlaybackTimer(totalDurationInSeconds);
//         await _audioPlayer.play();
//         _resetPlaybackState();
//       } else {
//         await _audioPlayer.stop();
//         _resetPlaybackState();
//       }
//     } catch (e) {
//       print("Error playing audio: $e");
//       _resetPlaybackState();
//     }
//   }

//   void _startPlaybackTimer(int totalDurationInSeconds) {
//     _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
//       if (progressDuration.value < totalDurationInSeconds) {
//         progressDuration.value += 1;
//       } else {
//         _resetPlaybackState();
//       }
//     });
//   }

//   void _resetPlaybackState() {
//     playingUrl.value = '';
//     progressDuration.value = 0;
//     _timer?.cancel();
//   }

//   // Audio Recording
//   Future<void> startRecording() async {
//     if (!_audioRecorder.isRecording) {
//       isCancelled.value = false;
//       if (await _requestMicrophonePermission()) {
//         String path =
//             '${(await getTemporaryDirectory()).path}/audio_${DateTime.now().millisecondsSinceEpoch}.aac';
//         await _audioRecorder.startRecorder(toFile: path);
//         _startRecordingTimer();
//         isRecording.value = true;
//       } else {
//         _showPermissionAlert();
//       }
//     }
//   }

//   Future<String?> stopRecording() async {
//     if (_audioRecorder.isRecording) {
//       String? path = await _audioRecorder.stopRecorder();
//       _stopRecordingTimer();
//       isRecording.value = false;
//       return path;
//     }
//     return null;
//   }

//   Future<void> cancelRecording() async {
//     isCancelled.value = true;
//     await stopRecording();
//     print('Recording cancelled');
//   }

//   void _startRecordingTimer() {
//     _seconds = 0;
//     _timer = Timer.periodic(Duration(seconds: 1), (timer) {
//       _seconds++;
//       recordingDuration.value = _formatDuration(_seconds);
//     });
//   }

//   void _stopRecordingTimer() {
//     _timer?.cancel();
//     audioDuration.value = recordingDuration.value;
//     recordingDuration.value = '00:00';
//   }

//   Future<bool> _requestMicrophonePermission() async {
//     var status = await Permission.microphone.status;
//     if (status.isDenied) {
//       status = await Permission.microphone.request();
//     }
//     return status.isGranted;
//   }

//   // Speech Recognition
//   Future<void> startListening() async {
//     bool available = await _speech.initialize(
//       onStatus: (status) {
//         if (status == 'notListening' && isListening.value) {
//           startListening();
//         }
//       },
//       onError: (error) => isListening.value = false,
//     );

//     if (available) {
//       isListening.value = true;
//       await _speech.listen(
//           listenFor: Duration(minutes: 1),
//           pauseFor: Duration(seconds: 5),
//           cancelOnError: true,
//           partialResults: true);
//     } else {
//       print('Speech recognition not available');
//     }
//   }

//   Future<void> stopListening() async {
//     await _speech.stop();
//     isListening.value = false;
//   }

//   // Permission Alert
//   void _showPermissionAlert() {
//     showDialog(
//       context: Get.context!,
//       builder: (context) => AlertDialog(
//         title: Text('Permission Denied'),
//         content: Text('Please grant microphone permission to record audio.'),
//         actions: [
//           TextButton(
//               onPressed: () async => {await openAppSettings(), Get.back()},
//               child: Text('Allow')),
//           TextButton(onPressed: () => Get.back(), child: Text('Cancel')),
//         ],
//       ),
//     );
//   }

//   // Audio Upload
//   Future<void> stopAndSendAudio(String chatRoomId) async {
//     String? audioPath = await stopRecording();
//     if (audioPath != null && _durationToSeconds(audioDuration.value) > 1) {
//       await uploadAudioFile(chatRoomId, audioPath);
//     }
//   }

//   Future<void> uploadAudioFile(String chatRoomId, String audioFilePath) async {
//     try {
//       await _chatRepository.sendMessage(
//           chatRoomId: chatRoomId,
//           textMessage: '',
//           audioFilePath: audioFilePath,
//           messageType: MessageType.audio,
//           audioDuration: audioDuration.value);
//     } catch (e) {
//       print('Error uploading audio file: $e');
//     }
//   }

//   @override
//   void onClose() {
//     _audioRecorder.closeRecorder();
//     _audioPlayer.dispose();
//     super.onClose();
//   }
// }

// // import 'dart:async';

// // import 'package:flutter/material.dart';
// // import 'package:flutter_sound/public/flutter_sound_recorder.dart';
// // import 'package:get/get.dart';
// // import 'package:junk_removal_user/features/chat_module/models/chat_room_model.dart';
// // import 'package:junk_removal_user/features/chat_module/repositories/chat_repository.dart';
// // import 'package:just_audio/just_audio.dart';
// // import 'package:path_provider/path_provider.dart';
// // import 'package:permission_handler/permission_handler.dart';
// // import 'package:speech_to_text/speech_to_text.dart' as stt;

// // class ChatAudioController extends GetxController {
// //   static ChatAudioController instance = Get.find();

// //   // -- Variables
// //   final ChatRepository chatRepository = ChatRepository();

// //   // -- Variables [Audio]
// //   final _audioPlayer = AudioPlayer();
// //   final _audioRecorder = FlutterSoundRecorder();
// //   final _speech = stt.SpeechToText();
// //   RxString audioDuration = '00:00'.obs;
// //   var recordingDuration = '00:00'.obs; // Observable to track duration
// //   RxDouble playbackProgress = 0.0.obs;
// //   RxInt totalDuration = 0.obs; // Total duration of the audio in seconds
// //   RxInt progressDuration = 0.obs;
// //   int _seconds = 0;
// //   var isRecording = false.obs; // Observing the recording state
// //   RxBool isCancelled = false.obs;
// //   RxBool isListening = false.obs;
// //   Timer? _timer;
// //   RxString playingUrl = ''.obs;

// //   @override
// //   void onInit() async {
// //     super.onInit();
// //     _audioRecorder.openRecorder();
// //     _audioPlayer.setLoopMode(LoopMode.off);
// //   }

// //   // -- Helper Functions
// //   int durationToSeconds(String duration) {
// //     List<String> parts = duration.split(':');
// //     int minutes = int.parse(parts[0]);
// //     int seconds = int.parse(parts[1]);

// //     // Convert total duration to seconds
// //     return (minutes * 60) + seconds;
// //   }

// //   String formatDuration(int seconds) {
// //     final minutes = (seconds ~/ 60).toString().padLeft(2, '0');
// //     final remainingSeconds = (seconds % 60).toString().padLeft(2, '0');
// //     return '$minutes:$remainingSeconds';
// //   }

// //   // Function to play audio from URL
// //   Future<void> playAudioFromUrl(String audioUrl, String duration) async {
// //     try {
// //       print(totalDuration.value);
// //       int totalDurationInSeconds = durationToSeconds(duration);

// //       final playerState = _audioPlayer.playerState;
// //       if (playerState.processingState == ProcessingState.idle ||
// //           playerState.processingState == ProcessingState.completed) {
// //         await _audioPlayer.setUrl(audioUrl);
// //         playingUrl.value = audioUrl;
// //         _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
// //           if (progressDuration.value < totalDurationInSeconds) {
// //             progressDuration.value += 1;
// //           } else {
// //             _timer?.cancel();
// //             progressDuration.value = 0;
// //           }
// //         });
// //         await _audioPlayer.play().then((value) {
// //           playingUrl.value = '';
// //           progressDuration.value = 0;
// //           _timer?.cancel();
// //         });
// //       } else {
// //         await _audioPlayer.stop();
// //         // isPlaying.value = false;
// //         playingUrl.value = '';
// //         progressDuration.value = 0;
// //         _timer?.cancel();
// //       }
// //     } catch (e) {
// //       print("Error playing audio: $e");
// //       playingUrl.value = '';
// //       progressDuration.value = 0;
// //       _timer?.cancel();
// //     }
// //   }

// //   void _startRecordingTimer() {
// //     _seconds = 0;
// //     _timer = Timer.periodic(Duration(seconds: 1), (timer) {
// //       _seconds++;
// //       recordingDuration.value = formatDuration(_seconds);
// //     });
// //   }

// //   void _stopRecordingTimer() {
// //     _timer?.cancel();
// //     audioDuration.value = recordingDuration.value;
// //     recordingDuration.value = '00:00';
// //   }

// //   // -- Recording
// //   // -- Start
// //   Future<void> startRecording() async {
// //     if (!_audioRecorder.isRecording) {
// //       isCancelled.value = false;
// //       // Check the microphone permission
// //       var status = await Permission.microphone.status;

// //       if (status.isDenied) {
// //         // Request permission if not granted
// //         status = await Permission.microphone.request();
// //       }

// //       if (status.isPermanentlyDenied) {
// //         showAlertBox();
// //         return;
// //       }
// //       if (status.isGranted) {
// //         // If the permission is granted, start the recording
// //         final tempDir = await getTemporaryDirectory();
// //         String path =
// //             '${tempDir.path}/audio_${DateTime.now().millisecondsSinceEpoch}.aac';

// //         await _audioRecorder.startRecorder(toFile: path);
// //         _startRecordingTimer(); // Start the timer for the recording duration
// //         isRecording.value = true;
// //       } else {
// //         showAlertBox();
// //       }
// //     }
// //   }

// //   // -- Stop
// //   Future<String?> stopRecording() async {
// //     if (_audioRecorder.isRecording) {
// //       String? path = await _audioRecorder.stopRecorder();
// //       _stopRecordingTimer(); // Stop the timer
// //       isRecording.value = false;
// //       return path;
// //     }
// //     return null;
// //   }

// //   // -- Cancel
// //   Future<void> cancelRecording() async {
// //     isCancelled.value = true;
// //     stopRecording();
// //     print('Recording cancelled');
// //   }

// //   Future<void> startListening() async {
// //     bool available = await _speech.initialize(
// //       onStatus: (status) {
// //         print('Speech status: $status');
// //         if (status == 'notListening') {
// //           // Automatically restart listening if it stops due to a pause
// //           if (isListening.value) {
// //             startListening();
// //           }
// //         }
// //       },
// //       onError: (error) {
// //         print('Speech error: $error');
// //         isListening.value = false;
// //       },
// //     );

// //     if (available) {
// //       isListening.value = true;
// //       await _speech.listen(
// //         onResult: (result) {
// //           // TODO: Handle the recognized text
// //           // messageText.value = result.recognizedWords;
// //           // textController.value.text = messageText.value;
// //         },
// //         listenFor: Duration(minutes: 1),
// //         // Increase listening duration
// //         pauseFor: Duration(seconds: 5),
// //         // Increase pause duration before stopping
// //         cancelOnError: true,
// //         partialResults: true, // Get partial results during long speech
// //       );
// //     } else {
// //       print('Speech recognition not available');
// //     }
// //   }

// //   Future<void> stopListening() async {
// //     await _speech.stop();
// //     isListening.value = false;
// //   }

// //   // Function to show alert box for microphone permission
// //   showAlertBox() {
// //     return showDialog(
// //         context: Get.context!,
// //         builder: (context) {
// //           return AlertDialog(
// //             title: Text('Permission Denied'),
// //             content: Text(
// //                 'Please grant microphone permission to record audio from your device.'),
// //             actions: [
// //               TextButton(
// //                 onPressed: () async {
// //                   await openAppSettings();
// //                   Get.back();
// //                 },
// //                 child: Text('Allow'),
// //               ),
// //               TextButton(
// //                 onPressed: () {
// //                   Get.back();
// //                 },
// //                 child: Text('Calncel'),
// //               ),
// //             ],
// //           );
// //         });
// //   }

// //   // -- Network Functions
// //   // Stop and send audio
// //   Future<void> stopAndSendAudio(String chatRoomId) async {
// //     String? audioPath = await stopRecording();

// //     if (audioPath != null) {
// //       if (durationToSeconds(audioDuration.value) > 1) {
// //         await uploadAudioFile(chatRoomId, audioPath);
// //       }
// //     }
// //   }

// //   // Upload the recorded audio file to Firebase Storage and send the message
// //   Future<void> uploadAudioFile(String chatRoomId, String audioFilePath) async {
// //     // sendNotification(
// //     //     fcmToken: oppositeUser.value!.fcmToken,
// //     //     userId: userData.value!.uid,
// //     //     messageContent: 'Sent a voice message');

// //     try {
// //       await chatRepository.sendMessage(
// //         chatRoomId: chatRoomId,
// //         textMessage: '',
// //         audioFilePath: audioFilePath,
// //         messageType: MessageType.audio,
// //         //messageType: chatModel.MessageType.audio,
// //         audioDuration: audioDuration.value,
// //       );
// //     } catch (e) {
// //       print('Error uploading audio file: $e');
// //     }
// //   }

// //   @override
// //   void onClose() {
// //     _audioRecorder.closeRecorder();
// //     _audioPlayer.dispose();
// //     super.onClose();
// //   }
// // }
