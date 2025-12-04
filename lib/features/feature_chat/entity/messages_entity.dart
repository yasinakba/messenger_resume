import 'package:messenger_resume/features/feature_home/entity/user_entity.dart';

class MessageEntity {
 int id;
 UserEntity user;
 Duration time;
 String text;
 bool delivered;

 // New fields for media
 String? audioUrl;
 String? imageUrl;

 MessageEntity({
  required this.id,
  required this.user,
  required this.time,
  required this.text,
  required this.delivered,
  this.audioUrl,
  this.imageUrl,
 });
}

List<MessageEntity> dummyMessageList = [
 MessageEntity(
  id: 1,
  user: dummyUserList[0], // Alice
  time: const Duration(minutes: 5),
  text: 'Hey! Are we still on for lunch?',
  delivered: true,
 ),
 MessageEntity(
  id: 2,
  user: dummyUserList[1], // David - Image Message
  time: const Duration(hours: 1),
  text: 'Check out this design draft.',
  delivered: true,
  imageUrl: 'https://picsum.photos/seed/1/400/300',
 ),
 MessageEntity(
  id: 3,
  user: dummyUserList[2], // Emma - Audio Message
  time: const Duration(hours: 2, minutes: 30),
  text: 'Voice message',
  delivered: true,
  audioUrl: 'assets/audio/sample_voice.mp3', // Placeholder path
 ),
 MessageEntity(
  id: 4,
  user: dummyUserList[3], // Michael
  time: const Duration(days: 1),
  text: 'Happy Birthday! 🎂 Hope you have a great one.',
  delivered: true,
 ),
 MessageEntity(
  id: 5,
  user: dummyUserList[4], // Sophia - Image Message
  time: const Duration(days: 1, hours: 4),
  text: 'I will be running a bit late tomorrow. Traffic is crazy.',
  delivered: false,
  imageUrl: 'https://picsum.photos/seed/2/400/300',
 ),
 MessageEntity(
  id: 6,
  user: dummyUserList[5], // James
  time: const Duration(days: 2),
  text: 'Did you see the game last night? Crazy ending!',
  delivered: true,
 ),
 MessageEntity(
  id: 7,
  user: dummyUserList[6], // Olivia - Audio Message
  time: const Duration(days: 5),
  text: 'Voice message',
  delivered: true,
  audioUrl: 'assets/audio/sample_voice_2.mp3',
 ),
 MessageEntity(
  id: 8,
  user: dummyUserList[7], // William
  time: const Duration(days: 7),
  text: 'Let me know when you are free to call.',
  delivered: true,
 ),
];

