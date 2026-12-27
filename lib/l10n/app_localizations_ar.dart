// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get signInToContinue => 'سجّل الدخول للمتابعة';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get forgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get edemande => 'EDEMANDE';

  @override
  String get french => 'الفرنسية';

  @override
  String get english => 'الإنجليزية';

  @override
  String get appTagline => 'إجراءاتك الجامعية، عبر الإنترنت.';

  @override
  String get appPitch1 => 'اطلب شهاداتك ببضع نقرات';

  @override
  String get appPitch2 => 'تابع كل مرحلة في الوقت الحقيقي';

  @override
  String get appPitch3 => 'وداعًا لطوابير الانتظار أمام المكاتب';

  @override
  String demoAccounts(String password) {
    return 'حسابات تجريبية (كلمة المرور: $password)';
  }

  @override
  String get demoNotice => 'يعمل بتقنيات Firebase والذكاء الاصطناعي Gemini.';

  @override
  String get enterEmailFirst => 'أدخل بريدك الإلكتروني أولًا.';

  @override
  String get resetSent => 'أُرسل بريد إعادة تعيين كلمة المرور.';

  @override
  String get noAccount => 'ليس لديك حساب بعد؟';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get signupSubtitle => 'الطلبة: سجّلوا لطلب وثائقكم.';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get badCredentials => 'البريد الإلكتروني أو كلمة المرور غير صحيحة.';

  @override
  String get emailInUse => 'هذا البريد الإلكتروني مستخدم من قبل.';

  @override
  String get weakPassword => 'كلمة المرور: 6 أحرف على الأقل.';

  @override
  String get tooManyRequests => 'محاولات كثيرة. أعد المحاولة لاحقًا.';

  @override
  String genericError(String code) {
    return 'حدث خطأ ($code).';
  }

  @override
  String get aiAssistant => 'المساعد الذكي';

  @override
  String get aiNeedHint => 'صف حاجتك، مثلًا: «أحتاج وثيقة من أجل التأشيرة»';

  @override
  String get aiFill => 'املأ بالذكاء الاصطناعي';

  @override
  String get aiUnavailable => 'المساعد الذكي غير متاح حاليًا.';

  @override
  String get aiReview => 'رأي الذكاء الاصطناعي';

  @override
  String get aiSaysForward => 'يقترح الذكاء الاصطناعي التحويل:';

  @override
  String get aiSaysReject => 'يقترح الذكاء الاصطناعي الرفض:';

  @override
  String studentNeed(String text) {
    return 'حاجة الطالب: $text';
  }

  @override
  String get fieldRequired => 'حقل مطلوب';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get roleEtudiant => 'طالب';

  @override
  String get roleAssistante => 'المساعِدة';

  @override
  String get roleChefService => 'رئيس المصلحة';

  @override
  String get roleViceDoyen => 'نائب العميد';

  @override
  String get typeScolarite => 'شهادة مدرسية';

  @override
  String get typeReleveNotes => 'كشف النقاط';

  @override
  String get typeReussite => 'شهادة النجاح';

  @override
  String get typeStage => 'اتفاقية التربص';

  @override
  String get typeCarte => 'نسخة من بطاقة الطالب';

  @override
  String get stageAssistante => 'لدى المساعِدة';

  @override
  String get stageChefService => 'لدى رئيس المصلحة';

  @override
  String get stageViceDoyen => 'بانتظار توقيع نائب العميد';

  @override
  String get stageReady => 'جاهزة للسحب';

  @override
  String get stageRejected => 'مرفوضة';

  @override
  String get stepSubmitted => 'أُودعت';

  @override
  String get stepChecked => 'رُوجعت';

  @override
  String get stepValidated => 'صُودق عليها';

  @override
  String get stepSigned => 'وُقّعت';

  @override
  String helloUser(String name) {
    return 'مرحبًا، $name';
  }

  @override
  String get studentSubtitle => 'اطلب وثائقك وتابع تقدّمها.';

  @override
  String get staffSubtitle => 'طلبات بانتظار قرارك.';

  @override
  String get newRequest => 'طلب جديد';

  @override
  String get requestType => 'نوع الوثيقة';

  @override
  String get motif => 'السبب (اختياري)';

  @override
  String get submit => 'إرسال';

  @override
  String get cancel => 'إلغاء';

  @override
  String get myRequests => 'طلباتي';

  @override
  String get noRequests => 'لا توجد طلبات بعد. أنشئ طلبك الأول!';

  @override
  String get statTotal => 'المجموع';

  @override
  String get statInProgress => 'قيد المعالجة';

  @override
  String get statReady => 'جاهزة';

  @override
  String get statRejected => 'مرفوضة';

  @override
  String get statToProcess => 'للمعالجة';

  @override
  String get statHandled => 'عُولجت';

  @override
  String get toProcess => 'للمعالجة';

  @override
  String get history => 'السجل';

  @override
  String get nothingToProcess => 'لم يبق شيء للمعالجة. أحسنت!';

  @override
  String get nothingHandled => 'لم تعالج أي طلب بعد.';

  @override
  String get forward => 'تحويل';

  @override
  String get sign => 'توقيع';

  @override
  String get reject => 'رفض';

  @override
  String get rejectReason => 'سبب الرفض';

  @override
  String get requestSent => 'أُرسل الطلب';

  @override
  String get requestForwarded => 'حُوّل الطلب';

  @override
  String get requestSigned => 'وُقّع الطلب: يمكن للطالب سحبه';

  @override
  String get requestRejected => 'رُفض الطلب';

  @override
  String submittedOn(String date) {
    return 'أُودع في $date';
  }

  @override
  String rejectedBecause(String role, String reason) {
    return 'رفضه $role: $reason';
  }

  @override
  String get recaptchaNotice =>
      'هذا الموقع محمي بواسطة reCAPTCHA، وتنطبق عليه سياسة الخصوصية وشروط الخدمة الخاصة بـ Google.';

  @override
  String rejectedOn(String date) {
    return 'رُفضت في $date';
  }

  @override
  String get viewCertificate => 'عرض الوثيقة';

  @override
  String get popupBlocked =>
      'منع متصفحك فتح علامة التبويب الجديدة. اسمح بالنوافذ المنبثقة لهذا الموقع ثم أعد المحاولة.';

  @override
  String certIssuedTo(String name) {
    return 'صادرة باسم $name';
  }

  @override
  String certReason(String motif) {
    return 'السبب: $motif';
  }

  @override
  String certRef(String ref) {
    return 'المرجع $ref';
  }

  @override
  String certRequested(String date) {
    return 'طُلبت في $date';
  }

  @override
  String certSigned(String date) {
    return 'وقّعها نائب العميد في $date';
  }

  @override
  String get certScan => 'امسح هذا الرمز للتحقق من أن الوثيقة أصلية.';

  @override
  String get certDemo =>
      'وثيقة تجريبية أُنشئت بتطبيق eDemande، وليست لها أي قيمة رسمية.';

  @override
  String get certPrintButton => 'اطبع أو احفظ بصيغة PDF';

  @override
  String get verifyTitle => 'التحقق من وثيقة';

  @override
  String get verifyGenuine => 'وثيقة أصلية';

  @override
  String verifyDetails(String type, String name, String date) {
    return '$type، صادرة باسم $name، وُقّعت في $date.';
  }

  @override
  String get verifyNotFound =>
      'لا توجد وثيقة موقّعة تطابق هذا الرابط. ربما الرابط ناقص، أو أن الوثيقة لم تصدر عن eDemande.';

  @override
  String get goToApp => 'افتح eDemande';

  @override
  String get searchHint => 'اسم أو مرجع أو سبب';

  @override
  String get allTypes => 'كل الوثائق';

  @override
  String get exportCsv => 'تصدير (CSV)';

  @override
  String get csvHeader =>
      'المرجع,الطالب,الوثيقة,السبب,الحالة,تاريخ الإيداع,تاريخ التوقيع,سبب الرفض';

  @override
  String get noMatch => 'لا يوجد طلب يطابق هذا البحث.';

  @override
  String get statistics => 'إحصائيات';

  @override
  String get statsByType => 'الطلبات حسب الوثيقة';

  @override
  String get statsByStage => 'أين وصلت الطلبات';

  @override
  String statsMeanDays(String days) {
    return 'في المتوسط، استغرق الطلب الموقّع $days يومًا بين الإيداع والتوقيع.';
  }

  @override
  String get statsUnderADay =>
      'في المتوسط، يُوقَّع الطلب في أقل من يوم بعد إيداعه.';

  @override
  String get statsNoSigned => 'لم يُوقَّع أي طلب منذ بدء تسجيل التواريخ.';

  @override
  String statsRejectRate(String percent) {
    return 'رُفض $percent من الطلبات التي بُتّ فيها.';
  }

  @override
  String get arabic => 'العربية';
}
