class Appointment {
  final String doctorName;
  final String specialty;
  final String date;
  final String time;
  final String notes;

  Appointment({
    required this.doctorName,
    required this.specialty,
    required this.date,
    required this.time,
    required this.notes,
  });

  @override
  String toString() {
    return 'Appointment(doctorName: $doctorName, specialty: $specialty, date: $date, time: $time)';
  }
}
