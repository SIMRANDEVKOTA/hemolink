import 'package:hemo_link/models/blood_request.dart';

//dummy data, later this will come from a backend
class DummyData {
  static const String userName = 'Simran';
  static const String userFullName = 'Simran Devkota';
  static const String userBloodType = 'O−';
  static const String userLocation = 'Baneshwor, Kathmandu';
  static const int userDonations = 3;

  static const String nextDonationDate = 'December 20';
  static const int nextDonationDays = 12;

  static const List<BloodRequest> requests = [
    BloodRequest(
      patientName: 'Anita Sharma',
      bloodType: 'O−',
      hospital: 'Bir Hospital',
      distance: 2.1,
      units: 2,
      neededBy: 'Today, 6 PM',
      urgency: Urgency.critical,
      note: 'Surgery scheduled this evening. Any help is deeply appreciated.',
    ),
    BloodRequest(
      patientName: 'Rohan Thapa',
      bloodType: 'B+',
      hospital: 'Grande Intl',
      distance: 4.8,
      units: 1,
      neededBy: 'Tomorrow, 10 AM',
      urgency: Urgency.urgent,
      note: 'Needed for a planned operation tomorrow morning.',
    ),
    BloodRequest(
      patientName: 'Maya Gurung',
      bloodType: 'A+',
      hospital: 'Teaching Hospital',
      distance: 6.3,
      units: 3,
      neededBy: 'Friday, 9 AM',
      urgency: Urgency.scheduled,
      note: 'Regular transfusion. Thank you for your support.',
    ),
    BloodRequest(
      patientName: 'Bikash Shrestha',
      bloodType: 'AB+',
      hospital: 'Patan Hospital',
      distance: 7.5,
      units: 1,
      neededBy: 'Today, 9 PM',
      urgency: Urgency.urgent,
      note: 'Please call before coming.',
    ),
  ];

  static const List<String> alerts = [
    'Critical O− request near Bir Hospital',
    'Prakash Rai accepted your request',
    'You can donate again soon',
  ];
}
