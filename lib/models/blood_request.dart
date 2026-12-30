//how fast the blood is needed
enum Urgency {
  critical('Critical'),
  urgent('Urgent'),
  scheduled('Scheduled');

  const Urgency(this.label);

  final String label;
}

//one blood request
class BloodRequest {
  const BloodRequest({
    required this.patientName,
    required this.bloodType,
    required this.hospital,
    required this.distance,
    required this.units,
    required this.neededBy,
    required this.urgency,
    required this.note,
  });

  final String patientName;
  final String bloodType;
  final String hospital;
  final double distance; // in km
  final int units;
  final String neededBy;
  final Urgency urgency;
  final String note;
}
