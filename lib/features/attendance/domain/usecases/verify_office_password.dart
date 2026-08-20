import 'package:injectable/injectable.dart';
import '../../../../core/constants/app_constants.dart';

/// Single source of truth for the hardcoded office-edit password. Real
/// authentication is out of scope for this assessment.
@injectable
class VerifyOfficePassword {
  bool call(String password) => password == AppConstants.officeEditPassword;
}
