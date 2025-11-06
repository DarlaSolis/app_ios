import 'package:flutter/cupertino.dart';
import '../models/appointment.dart';
import '../widgets/appointment_card.dart';
import 'add_appointment_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Appointment> appointments = [];
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text('Citas Médicas'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          child: Icon(CupertinoIcons.add_circled),
          onPressed: _navigateToAddAppointment,
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [_buildNotificationsSetting(), _buildAppointmentsList()],
        ),
      ),
    );
  }

  Widget _buildNotificationsSetting() {
    return Container(
      margin: EdgeInsets.all(16),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CupertinoColors.systemGrey6,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Notificaciones',
            style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          CupertinoSwitch(
            value: _notificationsEnabled,
            onChanged: (bool value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAppointmentsList() {
    return Expanded(
      child: appointments.isEmpty
          ? _buildEmptyState()
          : ListView.builder(
              itemCount: appointments.length,
              itemBuilder: (context, index) {
                return AppointmentCard(
                  appointment: appointments[index],
                  onDelete: () => _deleteAppointment(index),
                );
              },
            ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            CupertinoIcons.calendar,
            size: 64,
            color: CupertinoColors.systemGrey3,
          ),
          SizedBox(height: 16),
          Text(
            'No hay citas programadas',
            style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(
              fontSize: 18,
              color: CupertinoColors.systemGrey,
            ),
          ),
          SizedBox(height: 8),
          CupertinoButton(
            child: Text('Agendar primera cita'),
            onPressed: _navigateToAddAppointment,
          ),
        ],
      ),
    );
  }

  void _navigateToAddAppointment() {
    Navigator.push(
      context,
      CupertinoPageRoute(
        builder: (context) =>
            AddAppointmentScreen(onAppointmentAdded: _addAppointment),
      ),
    );
  }

  void _addAppointment(Appointment appointment) {
    setState(() {
      appointments.add(appointment);
    });
  }

  void _deleteAppointment(int index) {
    setState(() {
      appointments.removeAt(index);
    });
  }
}
