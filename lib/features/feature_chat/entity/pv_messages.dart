import 'package:messenger_resume/features/feature_home/entity/user_entity.dart';

class PVMessages {
  String id;
  UserEntity userSender;
  UserEntity userReceiver;
  Duration time;
  String text;
  bool delivered;
  String? audioUrl;
  String? imageUrl;

  PVMessages({
    required this.id,
    required this.userSender,
    required this.userReceiver,
    required this.time,
    required this.text,
    required this.delivered,
    this.audioUrl,
    this.imageUrl,
  });

  // Added copyWith for easier state management (e.g., editing a message)
  PVMessages copyWith({
    String? id,
    UserEntity? userSender,
    UserEntity? userReceiver,
    Duration? time,
    String? text,
    bool? delivered,
    String? audioUrl,
    String? imageUrl,
  }) {
    return PVMessages(
      id: id ?? this.id,
      userSender: userSender ?? this.userSender,
      userReceiver: userReceiver ?? this.userReceiver,
      time: time ?? this.time,
      text: text ?? this.text,
      delivered: delivered ?? this.delivered,
      audioUrl: audioUrl ?? this.audioUrl,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}

// Assumes 'currentUser' is a UserEntity instance defined somewhere globally or passed in.
// If not, replace it with a specific user like dummyUserList[0].
final UserEntity currentUser = dummyUserList[0]; // Example: Alice is the current user

List<PVMessages> dummyPVMessageList = [
  PVMessages(
    id: '1',
    userSender: dummyUserList[1], // David
    userReceiver: currentUser,    // Alice
    time: const Duration(minutes: 5),
    text: 'Hey! Are we still on for lunch?',
    delivered: true,
  ),
  PVMessages(
    id: '2',
    userSender: currentUser,       // Alice
    userReceiver: dummyUserList[1], // David
    time: const Duration(hours: 1),
    text: 'Check out this design draft.',
    delivered: true,
    imageUrl: 'https://picsum.photos/seed/1/400/300',
  ),
  PVMessages(
    id: '3',
    userSender: dummyUserList[2], // Emma
    userReceiver: currentUser,    // Alice
    time: const Duration(hours: 2, minutes: 30),
    text: 'Voice message',
    delivered: true,
    audioUrl: 'assets/audio/sample_voice.mp3',
  ),
  PVMessages(
    id: '4',
    userSender: currentUser,       // Alice
    userReceiver: dummyUserList[3], // Michael
    time: const Duration(days: 1),
    text: 'Happy Birthday! 🎂 Hope you have a great one.',
    delivered: true,
  ),
  PVMessages(
    id: '5',
    userSender: dummyUserList[4], // Sophia
    userReceiver: currentUser,    // Alice
    time: const Duration(days: 1, hours: 4),
    text: 'I will be running a bit late tomorrow. Traffic is crazy.',
    delivered: false,
    imageUrl: 'https://picsum.photos/seed/2/400/300',
  ),
  PVMessages(
    id: '6',
    userSender: dummyUserList[5], // James
    userReceiver: currentUser,    // Alice
    time: const Duration(days: 2),
    text: 'Did you see the game last night? Crazy ending!',
    delivered: true,
  ),
  PVMessages(
    id: '7',
    userSender: currentUser,       // Alice
    userReceiver: dummyUserList[6], // Olivia
    time: const Duration(days: 5),
    text: 'Voice message',
    delivered: true,
    audioUrl: 'assets/audio/sample_voice_2.mp3',
  ),
  PVMessages(
    id: '8',
    userSender: dummyUserList[7], // William
    userReceiver: currentUser,    // Alice
    time: const Duration(days: 7),
    text: 'Let me know when you are free to call.',
    delivered: true,
  ),
];
