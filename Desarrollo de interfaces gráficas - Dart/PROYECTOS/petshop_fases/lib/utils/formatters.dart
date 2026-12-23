String formatearEuros(double importe) => '${importe.toStringAsFixed(2)} €';

String formatearFecha(DateTime fecha) =>
    '${fecha.day}/${fecha.month}/${fecha.year}';
