import 'package:supabase_flutter/supabase_flutter.dart';

class SupbaseAuthService {
  static late Supabase supabase;
  static initSupabase() async {
    supabase = await Supabase.initialize(
      url: 'https://pbrghthmuvbwhtizgbwf.supabase.co',
      anonKey:
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBicmdodGhtdXZid2h0aXpnYndmIiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTc1OTQ4NzU1NCwiZXhwIjoyMDc1MDYzNTU0fQ.wP4qW9yq9YR7jNPmuTWAanlo_Y1atn_LXF2eB7nLRCc',
    );
  }
}
