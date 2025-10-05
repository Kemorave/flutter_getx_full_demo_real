import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
        'en_US': {
          'welcome_text': 'Welcome',
          'counter': 'Counter',
          'storage': 'Storage',
          'network': 'Network',
          'details': 'Details',
          'dialog_title': 'Confirm',
          'dialog_text': 'Are you sure you want to continue?',
          'enter_value': 'Enter a value',
          'save': 'Save',
          'read': 'Read',
          'show_dialog': 'Show Dialog',
          'increment_reactive': 'Increment (reactive)',
          'increment_simple': 'Increment (simple)',
        },
        'es_ES': {
          'welcome_text': 'Bienvenido',
          'counter': 'Contador',
          'storage': 'Almacenamiento',
          'network': 'Red',
          'details': 'Detalles',
          'dialog_title': 'Confirmar',
          'dialog_text': '¿Estás seguro de que quieres continuar?',
          'enter_value': 'Introduce un valor',
          'save': 'Guardar',
          'read': 'Leer',
          'show_dialog': 'Mostrar diálogo',
          'increment_reactive': 'Incrementar (reactivo)',
          'increment_simple': 'Incrementar (simple)',
        },
        'ar_SA': {
          'welcome_text': 'مرحبًا',
          'counter': 'العداد',
          'storage': 'التخزين',
          'network': 'الشبكة',
          'details': 'التفاصيل',
          'dialog_title': 'تأكيد',
          'dialog_text': 'هل أنت متأكد أنك تريد المتابعة؟',
          'enter_value': 'أدخل قيمة',
          'save': 'حفظ',
          'read': 'قراءة',
          'show_dialog': 'القائمة المنبثقة',
          'increment_reactive': 'زيادة (تفاعلي)',
          'increment_simple': 'زيادة (بسيط)',
        }
      };
}
