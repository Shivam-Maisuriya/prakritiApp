class UserModel {
  String name;
  String email;
  String prakriti;
  int vataScore;
  int pittaScore;
  int kaphaScore;

  UserModel({
    required this.name,
    required this.email,
    this.prakriti = '',
    this.vataScore = 0,
    this.pittaScore = 0,
    this.kaphaScore = 0,
  });

  Map<String, dynamic> toMap() => {
        'name': name,
        'email': email,
        'prakriti': prakriti,
        'vataScore': vataScore,
        'pittaScore': pittaScore,
        'kaphaScore': kaphaScore,
      };

  factory UserModel.fromMap(Map<String, dynamic> m) => UserModel(
        name: m['name'] ?? '',
        email: m['email'] ?? '',
        prakriti: m['prakriti'] ?? '',
        vataScore: m['vataScore'] ?? 0,
        pittaScore: m['pittaScore'] ?? 0,
        kaphaScore: m['kaphaScore'] ?? 0,
      );
}
