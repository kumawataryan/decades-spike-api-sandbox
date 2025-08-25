
import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  static String get spikeApiKey => dotenv.env['SPIKE_API_KEY'] ?? '';
  static String get spikeProjectId => dotenv.env['SPIKE_PROJECT_ID'] ?? '';
}
