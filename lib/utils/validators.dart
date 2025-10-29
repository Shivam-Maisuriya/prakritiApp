String? validateNotEmpty(String? v, String field) {
  if (v == null || v.trim().isEmpty) return '$field cannot be empty';
  return null;
}

String? validateEmail(String? v) {
  if (v == null || v.trim().isEmpty) return 'Email cannot be empty';
  final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
  if (!regex.hasMatch(v.trim())) return 'Enter a valid email';
  return null;
}
