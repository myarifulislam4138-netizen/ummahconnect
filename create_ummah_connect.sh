#!/bin/bash
# create_ummah_connect.sh
# Usage: bash create_ummah_connect.sh
set -e

PROJECT_NAME="ummah_connect"
APP_DISPLAY_NAME="Ummah Connect"
WORKDIR="$PWD/$PROJECT_NAME"

echo "Creating Flutter starter project at: $WORKDIR"

# check flutter command
if ! command -v flutter >/dev/null 2>&1; then
  echo "Warning: 'flutter' not found in PATH."
  echo "If you want me to proceed creating files without flutter, reply 'yes' to continue (files created only)."
  read -p "Continue creating project files only? (y/n) " yn
  case $yn in
    [Yy]* ) CREATE_ONLY=true ;;
    * ) echo "Please install Flutter first. Exiting."; exit 1 ;;
  esac
else
  CREATE_ONLY=false
fi

# create directory
mkdir -p "$WORKDIR"
cd "$WORKDIR"

if [ "$CREATE_ONLY" = false ]; then
  echo "flutter create --org com.yourcompany --project-name $PROJECT_NAME ."
  flutter create --org com.yourcompany --project-name "$PROJECT_NAME" .
fi

# write pubspec.yaml (overwrite safely)
cat > pubspec.yaml <<'PUB'
name: ummah_connect
description: Ummah Connect - starter
publish_to: 'none'
version: 1.0.0+1
environment:
  sdk: ">=2.18.0 <3.0.0"

dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.2

flutter:
  uses-material-design: true
  assets:
    - assets/logo.png
PUB

# create lib directory and main.dart
mkdir -p lib
cat > lib/main.dart <<'DART'
import 'package:flutter/material.dart';

void main() {
  runApp(UmmahConnectApp());
}

class UmmahConnectApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final primary = Color(0xFF0B4F3A);
    final accent = Color(0xFFD9B44A);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ummah Connect',
      theme: ThemeData(
        primaryColor: primary,
        colorScheme: ColorScheme.fromSeed(seedColor: primary, primary: primary, secondary: accent),
        scaffoldBackgroundColor: primary,
        appBarTheme: AppBarTheme(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        textTheme: TextTheme(
          bodyText1: TextStyle(color: Colors.white),
          bodyText2: TextStyle(color: Colors.white70),
          headline6: TextStyle(color: Colors.white),
        ),
        iconTheme: IconThemeData(color: Colors.white),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: accent,
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
        ),
      ),
      home: SplashPage(),
    );
  }
}

class SplashPage extends StatefulWidget {
  @override
  _SplashPageState createState() => _SplashPageState();
}
class _SplashPageState extends State<SplashPage> {
  @override
  void initState(){
    super.initState();
    Future.delayed(Duration(milliseconds: 900), (){
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => MainNav()));
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: 160,
            height: 160,
            decoration: BoxDecoration(
              color: Color(0xFF0F7B57),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18.0),
              child: Image.asset('assets/logo.png'),
            ),
          ),
          SizedBox(height: 18),
          Text('Ummah Connect', style: TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold))
        ]),
      ),
    );
  }
}

class MainNav extends StatefulWidget {
  @override
  _MainNavState createState() => _MainNavState();
}
class _MainNavState extends State<MainNav> {
  int _idx = 0;
  final _pages = [HomePage(), StorePage(), QuizPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    final accent = Color(0xFFD9B44A);
    return Scaffold(
      body: _pages[_idx],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _idx,
        onTap: (i)=> setState(()=>_idx=i),
        backgroundColor: Color(0xFF0B4F3A),
        selectedItemColor: accent,
        unselectedItemColor: Colors.white70,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Store'),
          BottomNavigationBarItem(icon: Icon(Icons.quiz), label: 'Quiz'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: ListView(
          children: [
            Card(
              color: Color(0xFF0F7B57),
              child: ListTile(
                leading: CircleAvatar(child: Icon(Icons.person)),
                title: Text('Welcome to Ummah Connect', style: TextStyle(color: Colors.white)),
                subtitle: Text('Share posts, join groups, earn coins', style: TextStyle(color: Colors.white70)),
              ),
            ),
            SizedBox(height: 16),
            PostTile(title: 'আমার প্রথম পোস্ট', subtitle: 'এইখানে পোস্টের বর্ণনা হবে।'),
            PostTile(title: 'আরেকটি পোস্ট', subtitle: 'কমেন্ট ও লাইক করে আয় করুন।'),
          ],
        ),
      ),
    );
  }
}

class PostTile extends StatelessWidget {
  final String title;
  final String subtitle;
  PostTile({required this.title, required this.subtitle});
  @override
  Widget build(BuildContext context){
    return Card(
      color: Color(0xFF0B4F3A),
      child: ListTile(
        title: Text(title, style: TextStyle(color: Colors.white)),
        subtitle: Text(subtitle, style: TextStyle(color: Colors.white70)),
        trailing: Icon(Icons.favorite_border, color: Colors.white),
      ),
    );
  }
}

class StorePage extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('Store')),
      body: Center(child: Text('Store (coming soon)', style: TextStyle(color: Colors.white))),
    );
  }
}

class QuizPage extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('Quiz')),
      body: Center(child: Text('Islamic Quiz (coming soon)', style: TextStyle(color: Colors.white))),
    );
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Center(child: Text('Profile page', style: TextStyle(color: Colors.white))),
    );
  }
}
DART

# create assets folder
mkdir -p assets
echo "Put your logo file at assets/logo.png (replace existing) if you have one."

# done
echo "Files written. Next steps:"
echo "1) Copy assets/logo.png into $WORKDIR/assets/logo.png"
echo "2) If flutter is installed: run 'flutter pub get' then 'flutter run' or 'flutter build apk'."
echo "   If using Termux and no flutter: you can transfer this folder to a computer with Flutter and build there."
echo ""
echo "Project ready at: $WORKDIR"