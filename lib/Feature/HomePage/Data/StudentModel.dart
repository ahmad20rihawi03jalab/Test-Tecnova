class StudentModel {
  final String id;
  final String name;
  final String email;
  final String major;

  StudentModel({
    required this.id,
    required this.name,
    required this.email,
    required this.major,
  });

  factory StudentModel.fromJson(Map<String, dynamic> json) {
    return StudentModel(
      id: json['id'],
      name: json['Name'] ?? json['name'],
      email: json['Email'] ?? json['email'],
      major: json['Major'] ?? json['major'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'Name': name, 'Email': email, 'Major': major};
  }
}
