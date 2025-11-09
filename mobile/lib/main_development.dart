import 'package:medsyncplus/config/environment/flavor_config.dart';
import 'package:medsyncplus/flavors.dart';

import 'main.dart' as runner;

Future<void> main() async {
  F.appFlavor = Flavor.development;
  runner.main();
}
