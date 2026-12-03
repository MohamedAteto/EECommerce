class RegisterModel {
  final String message;
  final bool status;
  final Map? data;

  RegisterModel({
    required this.message,
    required this.status,
    required this.data,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      message: json["message"] ?? '',
      status: json["status"] ?? 0,
      data: json["data"],
    );
  }
}
