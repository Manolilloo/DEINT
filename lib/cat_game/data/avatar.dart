// Datos de un avatar.
class Avatar {
  final int id;
  final String firstName;
  final String lastName;
  final int age;
  final String jobTitle;

  const Avatar({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.jobTitle,
  });

  String get imagePath => 'assets/cat_game/avatars/avatar_$id.png';
}
