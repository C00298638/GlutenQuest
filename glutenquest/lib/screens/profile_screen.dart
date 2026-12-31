
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final supabase = Supabase.instance.client;

  bool _isLoading = true;
  String _fullName = 'User';
  String _email = 'Not available';

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  // Retrieve the current user's profile from Supabase
  Future<void> _loadProfile() async {
    final user = supabase.auth.currentUser;

    if (user == null) {
      setState(() {
        _isLoading = false;
      });
      return;
    }

    try {
      final profile = await supabase
          .from('profiles')
          .select('full_name')
          .eq('id', user.id)
          .maybeSingle();

      if (!mounted) return;

      setState(() {
        _fullName = profile?['full_name'] ?? 'User';
        _email = user.email ?? 'Not available';
        _isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        _email = user.email ?? 'Not available';
        _isLoading = false;
      });

      debugPrint('Error loading profile: $error');
    }
  }

  // Sign out of Supabase and return to login
  Future<void> _logout() async {
    try {
      await supabase.auth.signOut();

      if (!mounted) return;

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
        (route) => false,
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to log out. Please try again.'),
        ),
      );

      debugPrint('Logout error: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    const darkGreen = Color(0xFF146B3A);
    const lightGreen = Color(0xFFE8F5E9);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: darkGreen,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: _isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 12),

                    // Profile avatar
                    Center(
                      child: Container(
                        width: 110,
                        height: 110,
                        decoration: const BoxDecoration(
                          color: lightGreen,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.person,
                          size: 65,
                          color: darkGreen,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      'Your Profile',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: darkGreen,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Manage your GlutenQuest account.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 15,
                        color: Colors.black54,
                      ),
                    ),

                    const SizedBox(height: 32),

                    _profileInfo(
                      icon: Icons.person_outline,
                      label: 'Name',
                      value: _fullName,
                    ),

                    const SizedBox(height: 14),

                    _profileInfo(
                      icon: Icons.email_outlined,
                      label: 'Email',
                      value: _email,
                    ),

                    const SizedBox(height: 14),

                    _profileInfo(
                      icon: Icons.emoji_events_outlined,
                      label: 'Total points',
                      value: '0 points',
                    ),

                    const SizedBox(height: 14),

                    _profileInfo(
                      icon: Icons.quiz_outlined,
                      label: 'Quizzes completed',
                      value: '0 quizzes',
                    ),

                    const SizedBox(height: 32),

                    OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Profile editing will be added later.',
                            ),
                          ),
                        );
                      },
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Edit Profile'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: darkGreen,
                        side: const BorderSide(color: darkGreen),
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    ElevatedButton.icon(
                      onPressed: _logout,
                      icon: const Icon(Icons.logout),
                      label: const Text('Log Out'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: darkGreen,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _profileInfo({
    required IconData icon,
    required String label,
    required String value,
  }) {
    const darkGreen = Color(0xFF146B3A);
    const lightGreen = Color(0xFFE8F5E9);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: lightGreen.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFDCE8DE)),
      ),
      child: Row(
        children: [
          Icon(icon, color: darkGreen, size: 28),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
