import 'package:workmanager/workmanager.dart';

import '../../features/expiry/expiry_checker.dart';

const expiryCheckTask = "expiryCheckTask";

void callbackDispatcher() {

  Workmanager().executeTask((task, inputData) async {

    if (task == expiryCheckTask) {

      await ExpiryChecker().checkExpiry();

    }

    return Future.value(true);
  });
}