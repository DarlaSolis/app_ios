import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../models/appointment.dart';

class AddAppointmentScreen extends StatefulWidget {
  final Function(Appointment) onAppointmentAdded;

  const AddAppointmentScreen({Key? key, required this.onAppointmentAdded})
    : super(key: key);

  @override
  _AddAppointmentScreenState createState() => _AddAppointmentScreenState();
}

class _AddAppointmentScreenState extends State<AddAppointmentScreen> {
  final _doctorNameController = TextEditingController();
  final _specialtyController = TextEditingController();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();
  final _notesController = TextEditingController();

  late DateTime selectedDate;
  late TimeOfDay selectedTime;

  @override
  void initState() {
    super.initState();
    // Inicializar con fecha/hora actual, pero normalizada
    final now = DateTime.now();
    selectedDate = DateTime(
      now.year,
      now.month,
      now.day,
    ); // Solo fecha, sin tiempo
    selectedTime = TimeOfDay.fromDateTime(now);

    // Inicializar los campos de fecha y hora
    _dateController.text = _formatDate(selectedDate);
    _timeController.text = _formatTime(selectedTime);
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          child: Text('Cancelar'),
          onPressed: () => Navigator.pop(context),
        ),
        middle: Text('Nueva Cita'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          child: Text('Guardar'),
          onPressed: _saveAppointment,
        ),
      ),
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            SizedBox(height: 16),
            _buildDoctorNameField(),
            SizedBox(height: 16),
            _buildSpecialtyField(),
            SizedBox(height: 16),
            _buildDateField(),
            SizedBox(height: 16),
            _buildTimeField(),
            SizedBox(height: 16),
            _buildNotesField(),
            SizedBox(height: 32),
            _buildSaveButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildDoctorNameField() {
    return CupertinoTextField(
      controller: _doctorNameController,
      placeholder: 'Nombre del médico *',
      prefix: Icon(CupertinoIcons.person_crop_circle),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: CupertinoColors.systemGrey4),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  Widget _buildSpecialtyField() {
    return CupertinoTextField(
      controller: _specialtyController,
      placeholder: 'Especialidad *',
      prefix: Icon(CupertinoIcons.briefcase),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: CupertinoColors.systemGrey4),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  Widget _buildDateField() {
    return CupertinoTextField(
      controller: _dateController,
      placeholder: 'Fecha *',
      prefix: Icon(CupertinoIcons.calendar),
      padding: EdgeInsets.all(16),
      readOnly: true,
      onTap: _selectDate,
      decoration: BoxDecoration(
        border: Border.all(color: CupertinoColors.systemGrey4),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  Widget _buildTimeField() {
    return CupertinoTextField(
      controller: _timeController,
      placeholder: 'Hora *',
      prefix: Icon(CupertinoIcons.clock),
      padding: EdgeInsets.all(16),
      readOnly: true,
      onTap: _selectTime,
      decoration: BoxDecoration(
        border: Border.all(color: CupertinoColors.systemGrey4),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  Widget _buildNotesField() {
    return CupertinoTextField(
      controller: _notesController,
      placeholder: 'Notas adicionales',
      prefix: Icon(CupertinoIcons.doc_text),
      padding: EdgeInsets.all(16),
      maxLines: 3,
      decoration: BoxDecoration(
        border: Border.all(color: CupertinoColors.systemGrey4),
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }

  Widget _buildSaveButton() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 50),
      child: CupertinoButton.filled(
        child: Text('Agendar Cita', style: TextStyle(fontSize: 18)),
        onPressed: _saveAppointment,
        borderRadius: BorderRadius.circular(25),
      ),
    );
  }

  Future<void> _selectDate() async {
    final DateTime now = DateTime.now();
    final DateTime today = DateTime(now.year, now.month, now.day);
    final DateTime maxDate = today.add(Duration(days: 365));

    await showCupertinoModalPopup<DateTime>(
      context: context,
      builder: (BuildContext context) {
        return Container(
          height: 300,
          child: CupertinoDatePicker(
            mode: CupertinoDatePickerMode.date,
            initialDateTime: selectedDate,
            minimumDate: today,
            maximumDate: maxDate,
            onDateTimeChanged: (DateTime newDate) {
              setState(() {
                selectedDate = DateTime(
                  newDate.year,
                  newDate.month,
                  newDate.day,
                );
                _dateController.text = _formatDate(selectedDate);
              });
            },
          ),
        );
      },
    );
  }

  Future<void> _selectTime() async {
    await showCupertinoModalPopup<TimeOfDay>(
      context: context,
      builder: (BuildContext context) {
        // Crear DateTime combinando la fecha seleccionada con la hora actual
        final initialDateTime = DateTime(
          selectedDate.year,
          selectedDate.month,
          selectedDate.day,
          selectedTime.hour,
          selectedTime.minute,
        );

        return Container(
          height: 300,
          child: CupertinoDatePicker(
            mode: CupertinoDatePickerMode.time,
            initialDateTime: initialDateTime,
            use24hFormat: true,
            onDateTimeChanged: (DateTime newTime) {
              setState(() {
                selectedTime = TimeOfDay.fromDateTime(newTime);
                _timeController.text = _formatTime(selectedTime);
              });
            },
          ),
        );
      },
    );
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  void _saveAppointment() {
    if (_doctorNameController.text.isEmpty ||
        _specialtyController.text.isEmpty ||
        _dateController.text.isEmpty ||
        _timeController.text.isEmpty) {
      _showErrorDialog();
      return;
    }

    final appointment = Appointment(
      doctorName: _doctorNameController.text,
      specialty: _specialtyController.text,
      date: _dateController.text,
      time: _timeController.text,
      notes: _notesController.text,
    );

    widget.onAppointmentAdded(appointment);
    Navigator.pop(context);
  }

  void _showErrorDialog() {
    showCupertinoDialog(
      context: context,
      builder: (BuildContext context) => CupertinoAlertDialog(
        title: Text('Campos requeridos'),
        content: Text('Por favor, completa todos los campos obligatorios.'),
        actions: [
          CupertinoDialogAction(
            child: Text('Aceptar'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _doctorNameController.dispose();
    _specialtyController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _notesController.dispose();
    super.dispose();
  }
}
