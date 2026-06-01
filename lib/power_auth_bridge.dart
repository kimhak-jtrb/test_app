import 'package:flutter_powerauth_mobile_sdk_plugin/flutter_powerauth_mobile_sdk_plugin.dart';
import 'package:mtoken_sdk_flutter/mtoken_sdk_flutter.dart';

class PowerAuthBridge {
  late final PowerAuth _powerAuth;

  // Prepares the PowerAuth instance with configuration
  Future<void> initialize() async {
    // Set instant ID
    _powerAuth = PowerAuth('com.jtrustroyal.jtrmobile.uat');

    // Check this instant is already config
    bool isConfigured = await _powerAuth.isConfigured();
    if (isConfigured) {
      print('PowerAuth instant was already configured');
    } else {
      print('PowerAuth not yet configured. Start new config');
      // Start Config
      try {
        await _powerAuth.configure(
          configuration: PowerAuthConfiguration(
            baseEndpointUrl:
                'https://powerauth.dev.jtrbsandbox.com/enrollment-server',
            configuration:
                'ARBPLn5q0LYl9cBMLrBEL9CmECYBioXPnVfuCdCvgymbY3kBAUEEl73AIzurlw7RpildYLiR6fk5TVG0+rIJGx3WFrUc4t02HznDE2tt3G1xmpDhHxpDq/le9NeYEuaa+oC7G18Irg==',
          ),
        );
        isConfigured = true;
        print('PowerAuth has been configured successfully');
      } catch (e) {
        print('PowerAuth start config failed: $e');
      }
    }
    print(
      'PowerAuth instant contain configuration: ${_powerAuth.configuration != null}',
    );
    // Check _powerAuth instant is usable on Hot Reload
    final hasValidActivation = await _powerAuth.hasValidActivation();
    print('PowerAuth instant has valid activation: $hasValidActivation');
    //* Create Mobile Token Instance (error on Hot Reload)
    if (isConfigured) {
      try {
        final mtoken = _powerAuth.createMobileToken();
        print('MobileToken instance created');
      } catch (e) {
        print('MobileToken instance creation failed: $e');
      }
    }
  }
}
