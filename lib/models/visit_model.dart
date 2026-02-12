class VisitModel {
  final String id;
  final String visitorName;
  final String visitorPhone;
  final String flatNumber;
  final String wing;
  final String status;

  VisitModel({
    required this.id,
    required this.visitorName,
    required this.visitorPhone,
    required this.flatNumber,
    required this.wing,
    required this.status,
  });

  factory VisitModel.fromMap(Map<String, dynamic> map) {
    return VisitModel(
      id: map['id'],
      visitorName: map['visitorName'],
      visitorPhone: map['visitorPhone'],
      flatNumber: map['flatNumber'],
      wing: map['wing'],
      status: map['status'],
    );
  }
}
