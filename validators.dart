class Validators {
  static String? name(String? v) {
    final x = (v ?? '').trim();
    if (x.isEmpty) return 'الاسم مطلوب';
    return null;
  }

  static String? phone(String? v) {
    final x = (v ?? '').trim();
    if (x.isEmpty) return 'رقم الهاتف مطلوب';
    if (!RegExp(r'^\d+$').hasMatch(x)) return 'رقم الهاتف يجب أن يكون أرقام';
    if (x.length < 9) return 'رقم الهاتف غير صحيح';
    return null;
  }

  static String? password(String? v) {
    final x = (v ?? '').trim();
    if (x.isEmpty) return 'كلمة المرور مطلوبة';
    if (x.length < 4) return 'كلمة المرور قصيرة';
    return null;
  }
}
