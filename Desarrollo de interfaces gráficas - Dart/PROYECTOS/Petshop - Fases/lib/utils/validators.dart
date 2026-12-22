bool nombreValido(String nombre) => nombre.trim().isNotEmpty;

bool precioValido(double precio) => precio >= 0;

bool emailValido(String email) =>
    RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
