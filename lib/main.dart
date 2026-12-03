
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange)),
      debugShowCheckedModeBanner: false,
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int selectedIndex = 0;
  int _counter = 0;
  int _counter2 = 0;
  final Set<Marker> _markers = {
    Marker(markerId:MarkerId("first_marker"), position: LatLng(39.2090, -76.0660), 
    infoWindow: InfoWindow(title: "Marker 1", snippet: "test")),
  };
  final Set<Marker> _markers2 = {
    Marker(markerId:MarkerId("second_marker"), position: LatLng(39.2190, -76.1660), 
    infoWindow: InfoWindow(title: "Marker 2", snippet: "test")),
  };

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  final Widget myIcon = const Stack(
    alignment: Alignment.center,
    children: [
      Icon(Icons.car_rental, size: 60, color: Colors.green),
      Icon(Icons.do_disturb, size: 80, color: Colors.red),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      // HOME TAB
      Stack(
        children: [
          Image(image: AssetImage('assets/sunset.png'), fit: BoxFit.cover, width: double.infinity),
          Column(
            children: [
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SecondScreen(),
                    ),
                  );
                },
                child: const Text('Open Login screen'),
              ),
            ],
          ),
        ],
      ),
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(FontAwesomeIcons.fish, size: 80, color: Colors.blue),
            Text(
              'Fish 1',
              style: TextStyle(fontSize: 24),
            ), 
            
            SizedBox(height: 20),
            Text('Fish 1:'),
            Text(
              '$_counter',
              style: const TextStyle(fontSize: 30),
            ),
            FloatingActionButton(
              onPressed: _incrementCounter,
              child: const Icon(Icons.add),
            ),
            SizedBox(
              height: 600,
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(39.2090, -76.0660),
                  zoom: 12,
                ),
                markers: _markers,
               // mapType: MapType.normal,
               // zoomControlsEnabled: true,
              ),
            ),
          ],
        ),
      ),

      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.set_meal, size: 80, color: Colors.green),
            const Text(
              'Fish 2',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),
            const Text('Fish 2:'),
            Text(
              '$_counter2',
              style: const TextStyle(fontSize: 30),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _counter2 = _counter2 + 1;
                });
              },
              child: const Text("+"),
            ),
            SizedBox(
              height: 600,
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: LatLng(39.2090, -76.0660),
                  zoom: 12,
                ),
                markers: _markers2,
               // mapType: MapType.normal,
               // zoomControlsEnabled: true,
              ),
            ),
          ],
        ),
      ),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('1st screen'),
        //backgroundColor: Colors.blue,
      ),

      body: SingleChildScrollView(
        child: pages[selectedIndex],
      ),

      // THREE BOTTOM TABS
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
            
          ),
          BottomNavigationBarItem(
            icon: FaIcon(FontAwesomeIcons.fish),
            label: 'fish 1',
            //icon: ImageIcon(AssetImage('assets/sunset.png')),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: 'fish 2',
          ),
        ],
      ),
    );
  }
}

// LOGIN SCREEN


class SecondScreen extends StatefulWidget {
  const SecondScreen({super.key});

  @override
  State<SecondScreen> createState() => _SecondScreenState();
}

class _SecondScreenState extends State<SecondScreen> {
  bool isLogin = true;
  bool hidePassword = true;
  bool isLoggedIn = false;

  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  // SAVE USER
  Future<void> saveUser() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      'username',
      usernameController.text.trim(),
    );

    await prefs.setBool('isLoggedIn', true);

    setState(() {
      isLoggedIn = true;
    });
  }

  // LOAD USER
  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();

    String? savedUsername = prefs.getString('username');
    bool loggedIn = prefs.getBool('isLoggedIn') ?? false;

    if (!mounted) return;

    setState(() {
      if (savedUsername != null) {
        usernameController.text = savedUsername;
      }

      isLoggedIn = loggedIn;
    });
  }

  // LOG OUT
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool('isLoggedIn', false);

    setState(() {
      isLoggedIn = false;
      isLogin = true;
      passwordController.clear();
    });
  }

  // MESSAGE
  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // LOGIN / SIGN UP
  Future<void> submitForm() async {
    if (usernameController.text.trim().isEmpty ||
        passwordController.text.isEmpty) {
      showMessage('Please enter your username and password.');
      return;
    }

    if (!isLogin) {
      if (emailController.text.trim().isEmpty ||
          confirmPasswordController.text.isEmpty) {
        showMessage('Please fill in all fields.');
        return;
      }

      if (!emailController.text.contains('@')) {
        showMessage('Please enter a valid email.');
        return;
      }

      if (passwordController.text !=
          confirmPasswordController.text) {
        showMessage('Passwords do not match!');
        return;
      }

      await saveUser();

      if (!mounted) return;
      showMessage('Account created successfully!');
    } else {
      showMessage(
        'This is a demo login. Connect Firebase to authenticate users.',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Account'),
        //backgroundColor: Colors.blue,
      ),

      body: Stack(
        fit: StackFit.expand,
        children: [
          // BACKGROUND
          Image.asset(
            'assets/sunset.png',
            fit: BoxFit.cover,
          ),

          Container(
            color: Colors.black.withOpacity(0.4),
          ),

          Center(
            child: SingleChildScrollView(
              child: Container(
                width: 350,
                padding: const EdgeInsets.all(25),
                margin: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    // ICON
                    const Icon(
                      Icons.account_circle,
                      size: 75,
                      color: Colors.blue,
                    ),

                    const SizedBox(height: 10),

                    // TITLE
                    Text(
                      isLoggedIn
                          ? 'Welcome!'
                          : isLogin
                              ? 'Welcome Back!'
                              : 'Create Account',
                      style: const TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      isLoggedIn
                          ? 'You are logged in as ${usernameController.text}'
                          : isLogin
                              ? 'Login to continue'
                              : 'Sign up to get started',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                    const SizedBox(height: 25),

                    // LOGGED IN SCREEN
                    if (isLoggedIn) ...[
                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 55,
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: logout,
                          child: const Text('LOG OUT'),
                        ),
                      ),
                    ] else ...[

                      // LOGIN / SIGNUP SWITCH
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  isLogin = true;
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isLogin
                                    ? Colors.blue
                                    : Colors.grey.shade300,
                                foregroundColor: isLogin
                                    ? Colors.white
                                    : Colors.black,
                              ),
                              child: const Text('Login'),
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  isLogin = false;
                                });
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: !isLogin
                                    ? Colors.blue
                                    : Colors.grey.shade300,
                                foregroundColor: !isLogin
                                    ? Colors.white
                                    : Colors.black,
                              ),
                              child: const Text('Sign Up'),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      // USERNAME
                      TextField(
                        controller: usernameController,
                        decoration: InputDecoration(
                          labelText: 'Username',
                          prefixIcon: const Icon(Icons.person),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      // EMAIL
                      if (!isLogin) ...[
                        const SizedBox(height: 15),

                        TextField(
                          controller: emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: 'Email',
                            prefixIcon: const Icon(Icons.email),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],

                      const SizedBox(height: 15),

                      // PASSWORD
                      TextField(
                        controller: passwordController,
                        obscureText: hidePassword,
                        decoration: InputDecoration(
                          labelText: 'Password',
                          prefixIcon: const Icon(Icons.lock),
                          suffixIcon: IconButton(
                            icon: Icon(
                              hidePassword
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () {
                              setState(() {
                                hidePassword = !hidePassword;
                              });
                            },
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),

                      // CONFIRM PASSWORD
                      if (!isLogin) ...[
                        const SizedBox(height: 15),

                        TextField(
                          controller: confirmPasswordController,
                          obscureText: hidePassword,
                          decoration: InputDecoration(
                            labelText: 'Confirm Password',
                            prefixIcon: const Icon(
                              Icons.lock_outline,
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],

                      const SizedBox(height: 25),

                      // SUBMIT BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            isLogin
                                ? 'LOGIN'
                                : 'CREATE ACCOUNT',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: 10),

                    // GO BACK
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text('Go Back'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
