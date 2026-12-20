import 'package:material_ui/material_ui.dart';

import 'package:supabase_flutter/supabase_flutter.dart';

Future<String> connect() async {
  const url = String.fromEnvironment('SUPABASE_URL');
  const key = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');
  if (url.isEmpty || key.isEmpty) throw StateError('Missing development configuration');
  await Supabase.initialize(url: url, publishableKey: key);
  return Supabase.instance.client.auth.currentSession == null ? 'Signed out' : 'Signed in';
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(Bootstrap(status: connect()));
}

class Bootstrap extends StatelessWidget {
  final Future<String> status;
  const Bootstrap({super.key, required this.status});
  @override
  Widget build(BuildContext context) => MaterialApp(home: Scaffold(
    body: Center(child: FutureBuilder<String>(future: status, builder: (_,snapshot) {
      if (snapshot.hasError) return const Text('Configuration unavailable');
      return Text(snapshot.data ?? 'Starting');
    })),
  ));
}
