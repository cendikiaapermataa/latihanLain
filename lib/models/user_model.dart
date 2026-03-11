class UserModel {
  final String nim;
  final String password;

  UserModel({required this.nim, required this.password});
}

// Gunakan nama 'registeredUser' agar sinkron dengan Page Login [cite: 32]
final registeredUser = UserModel(nim: '123230011', password: 'kuis');
