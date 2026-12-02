class TaxiLoginResponse {
  final String id;
  final String ownerName;
  final String email;
  final String plateNumber;
  final String token;

  TaxiLoginResponse({
    required this.id,
    required this.ownerName,
    required this.email,
    required this.plateNumber,
    required this.token,
  });

  factory TaxiLoginResponse.fromJson(
      Map<String, dynamic> json) {
    return TaxiLoginResponse(
      id: json['id'],
      ownerName: json['ownerName'],
      email: json['email'],
      plateNumber: json['plateNumber'],
      token: json['token'],
    );
  }
}