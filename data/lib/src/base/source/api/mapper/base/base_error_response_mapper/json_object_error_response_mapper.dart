import 'package:injectable/injectable.dart';
import 'package:shared/shared.dart';

import '../base_error_response_mapper.dart';

@Injectable()
class JsonObjectErrorResponseMapper
    extends BaseErrorResponseMapper<Map<String, dynamic>> {
  @override
  ServerError mapToServerError(Map<String, dynamic>? data) {
    return ServerError(
      generalServerStatusCode: data?['status'] as int?,
      generalServerErrorId: '-1',
      generalMessage: data?['error'] as String?,
    );
  }
}
