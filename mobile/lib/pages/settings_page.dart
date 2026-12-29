import 'package:flutter_helper/config.dart' as helper;
import 'package:flutter_helper/config.dart' show BuildInfo;
import 'package:flutter_helper/theme.dart';
import 'package:material_ui/material_ui.dart';

import '../services/blood_test_service.dart';

/// Backend reads the server address setting, stored through flutter_helper
/// under the key every app shares.
class Backend {
  static const String defaultUrl = 'https://blood-test.some-name.ts.net';

  /// The port of a local development server, used for http:// addresses
  /// without a port.
  static const int defaultHttpPort = 8080;

  /// Builds a service for the configured server. Pages call this rather than
  /// holding a long lived client, so a changed address takes effect on the
  /// next screen without a restart.
  static Future<BloodTestService> buildService() async {
    final config = await helper.BackendConfig.load(
      defaultUrl: defaultUrl,
      defaultHttpPort: defaultHttpPort,
    );
    return BloodTestService(host: config.host, port: config.port);
  }
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final url = await helper.BackendConfig.loadUrl(
      defaultUrl: Backend.defaultUrl,
    );
    if (mounted) {
      _controller.text = url;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _controller,
            onChanged: helper.BackendConfig.save,
            decoration: const InputDecoration(
              labelText: 'Server address',
              helperText:
                  'The blood-test server on your tailnet, e.g. https://blood-test.example.ts.net. '
                  'Use http://localhost:8080 for a local server.',
              helperMaxLines: 3,
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 24),
          const ThemeModeField(),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                'Results are stored only on your server, which is reachable only over your tailnet. '
                'The app keeps nothing on this device apart from the server address and the theme. '
                'The server database is not encrypted at rest.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ),
          if (!BuildInfo.isDevBuild) ...[
            const SizedBox(height: 16),
            const ListTile(
              title: Text('Version'),
              subtitle: Text(BuildInfo.gitCommit),
            ),
          ],
        ],
      ),
    );
  }
}
