class UserEntity{
  String? name;
  String? phoneNumber;
  String? userName;
  Duration? lastSignedIn;
  String? imageAddress;

  UserEntity({this.name,this.userName,this.phoneNumber,required this.lastSignedIn,required this.imageAddress});
}
UserEntity currentUser = dummyUserList[0];

List<UserEntity> dummyUserList = [
  UserEntity(
    name: "Alice Johnson",userName: "@alice_j",
    phoneNumber: "+1 555-0101",
    lastSignedIn: const Duration(minutes: 5),
    imageAddress: "https://i.pravatar.cc/150?img=1",
  ),
  UserEntity(
    name: "David Smith",
    userName: "@dave_codes",
    phoneNumber: "+1 555-0102",
    lastSignedIn: const Duration(hours: 1),
    imageAddress: "https://i.pravatar.cc/150?img=11",
  ),
  UserEntity(
    name: "Emma Watson",
    userName: "@em_watson",
    phoneNumber: "+1 555-0103",
    lastSignedIn: const Duration(minutes: 15),
    imageAddress: "https://i.pravatar.cc/150?img=5",
  ),
  UserEntity(
    name: "Michael Brown",
    userName: "@mike_b",
    phoneNumber: "+1 555-0104",
    lastSignedIn: const Duration(days: 2),
    imageAddress: "https://i.pravatar.cc/150?img=3",
  ),
  UserEntity(
    name: "Sophia Wilson",
    userName: "@sophia_w",
    phoneNumber: "+1 555-0105",
    lastSignedIn: const Duration(seconds: 30), // Just now
    imageAddress: "https://i.pravatar.cc/150?img=9",
  ),
  UserEntity(
    name: "James Anderson",
    userName: "@james_andy",
    phoneNumber: "+1 555-0106",
    lastSignedIn: const Duration(hours: 5),
    imageAddress: "https://i.pravatar.cc/150?img=8",
  ),
  UserEntity(
    name: "Olivia Martinez",
    userName: "@liv_martinez",
    phoneNumber: "+1 555-0107",
    lastSignedIn: const Duration(days: 1),
    imageAddress: "https://i.pravatar.cc/150?img=20",
  ),
  UserEntity(
    name: "William Garcia",
    userName: "@will_g",
    phoneNumber: "+1 555-0108",
    lastSignedIn: const Duration(minutes: 45),
    imageAddress: "https://i.pravatar.cc/150?img=13",
  ),
];
