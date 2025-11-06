import 'package:flutter/cupertino.dart';
import '../models/appointment.dart';

class AppointmentCard extends StatelessWidget {
  final Appointment appointment;
  final VoidCallback onDelete;

  const AppointmentCard({
    Key? key,
    required this.appointment,
    required this.onDelete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: CupertinoColors.systemBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: CupertinoColors.systemGrey.withOpacity(0.2),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: CupertinoListTile(
        leading: Icon(
          CupertinoIcons.heart_fill,
          color: CupertinoColors.systemRed,
        ),
        title: Text(
          appointment.doctorName,
          style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Especialidad: ${appointment.specialty}',
              style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(
                fontSize: 14,
                color: CupertinoColors.systemGrey,
              ),
            ),
            Text(
              'Fecha: ${appointment.date}',
              style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(
                fontSize: 14,
                color: CupertinoColors.systemGrey,
              ),
            ),
            Text(
              'Hora: ${appointment.time}',
              style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(
                fontSize: 14,
                color: CupertinoColors.systemGrey,
              ),
            ),
            if (appointment.notes.isNotEmpty)
              Text(
                'Notas: ${appointment.notes}',
                style: CupertinoTheme.of(context).textTheme.textStyle.copyWith(
                  fontSize: 14,
                  color: CupertinoColors.systemGrey,
                ),
              ),
          ],
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          child: Icon(CupertinoIcons.trash, color: CupertinoColors.systemRed),
          onPressed: () => _showDeleteConfirmation(context),
        ),
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: Text('Eliminar cita'),
        message: Text('¿Estás seguro de que quieres eliminar esta cita?'),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () {
              onDelete();
              Navigator.pop(context);
            },
            child: Text(
              'Eliminar',
              style: TextStyle(color: CupertinoColors.systemRed),
            ),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancelar'),
        ),
      ),
    );
  }
}
