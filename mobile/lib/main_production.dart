import 'package:medsyncplus/config/environment/flavor_config.dart';

import 'flavors.dart';
import 'main.dart' as runner;

Future<void> main() async {
  F.appFlavor = Flavor.production;
  runner.main();
}
