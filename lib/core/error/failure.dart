/// Failures returned by repositories (data layer only).
/// Cubits map a [Failure] to a user-facing state; widgets never
/// handle exceptions directly.
abstract class Failure {
  const Failure(this.message);

  final String message;
}

class ServerFailure extends Failure {
  const ServerFailure([super.message = 'حدث خطأ في الاتصال بالخادم.']);
}

class CacheFailure extends Failure {
  const CacheFailure([super.message = 'تعذر قراءة البيانات المحفوظة.']);
}

class AuthFailure extends Failure {
  const AuthFailure([super.message = 'تعذر تسجيل الدخول.']);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure([super.message = 'المحتوى المطلوب غير موجود.']);
}
