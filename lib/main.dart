import 'package:flutter/material.dart';
import 'package:math/screens/universal_screen.dart';
import 'package:math/user_manager.dart';
import 'package:provider/provider.dart';
import 'models/answer.dart';
import 'locale_manager.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:upgrader/upgrader.dart';


// flutter gen-l10n
// flutter pub get

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  // Hive инициализация
  await Hive.initFlutter();
  Hive.registerAdapter(AnswerAdapter());
  await Hive.openBox<Answer>('answers');

  final userManager = UserManager();
  await userManager.loadUserName();

  runApp(
    UpgradeAlert(
      showIgnore: false,
      showLater: false,
      canDismissDialog: false,
      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => LocaleManager()),
          ChangeNotifierProvider(create: (_) => userManager),
        ],
        child: const MathTrainerApp(),
      ),
    ),
  );
}


class MathTrainerApp extends StatelessWidget {
  const MathTrainerApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeManager = context.watch<LocaleManager>();

    return MaterialApp(
      locale: localeManager.locale,
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
        Locale('ru'),
        Locale('uk'),
      ],
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      builder: (context, child) {
        final loc = AppLocalizations.of(context)!;
        return Title(
          title: loc.appTitle,
          color: Colors.blue,
          child: child!,
        );
      },
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _hasPrompted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_hasPrompted) {
      final userManager = Provider.of<UserManager>(context, listen: false);
      if (!userManager.isUserNameSet) {
        _hasPrompted = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _promptForUserName(context);
        });
      }
    }
  }

  void _openTopic(BuildContext context, String topic) {
    final loc = AppLocalizations.of(context)!;
    if (topic == loc.topicMultiplication) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => UniversalScreen(action: '*')),
      );
    } else if (topic == loc.topicDivision) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => UniversalScreen(action: '/')),
      );
    } else if (topic == loc.topicAddition) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => UniversalScreen(action: '+')),
      );
    } else if (topic == loc.topicSubtraction) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => UniversalScreen(action: '-')),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => TopicScreen(topic: topic)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    final localeManager = context.watch<LocaleManager>();
    final userManager = context.watch<UserManager>();
    var currentLocale = localeManager.locale;

    final loc = AppLocalizations.of(context)!;
    final topics = [
      loc.topicMultiplication,
      loc.topicAddition,
      loc.topicSubtraction,
      loc.topicDivision
    ];

    final topicsG1 = [
      loc.topicMultiplication,
      loc.topicAddition,
    ];

    final topicsG2 = [
      loc.topicSubtraction,
      loc.topicDivision
    ];



    var screenWidth = MediaQuery.of(context).size.width;
    var screenHeight = MediaQuery.of(context).size.height;


    if (screenHeight > screenWidth) {

      if (screenWidth > 600) {
        screenWidth = 600.00;
      }
      if (screenHeight > 1000) {
        screenHeight = 1000;
      }

      final font24 = screenWidth*0.045;
      final font36 = screenWidth*0.06;

      final boxHeight36 = screenHeight*0.036;


      return Scaffold(
        backgroundColor: Colors.blue[900],
        body: Column(
          children: [
            Expanded(
              child: Center(
                child: Container(
                  width: screenWidth*0.95,
                  height: screenHeight*0.85,
                  color: Colors.blue[900],
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => _showLanguageDialog(context),
                                child: Image.asset(
                                  _flagAssetForLocale(currentLocale),
                                  width: 32,
                                  height: 32,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              const SizedBox(width: 18),
                              if (screenWidth >= 600)
                                SizedBox(
                                  width: screenWidth*0.6,
                                  child: Text(
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    softWrap: false,
                                    '${loc.student}: ${userManager.userName ?? ""}',
                                    style: TextStyle(color: Colors.white, fontSize: font24),
                                  ),
                                ),
                              if (screenWidth < 600)
                                SizedBox(
                                  width: screenWidth*0.6,
                                  child: Text(
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    softWrap: false,
                                    userManager.userName ?? "",
                                    style: TextStyle(color: Colors.white, fontSize: font24),
                                  ),
                                ),
                            ],
                          ),
                        ],
                      ),
                      SizedBox(height: boxHeight36),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            loc.chooseTopic,
                            style: TextStyle(color: Colors.yellowAccent, fontSize: font36),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: Column(
                          children: topics.map((topic) {
                            return Expanded(
                              child: Padding(
                                padding: EdgeInsets.symmetric(vertical: screenWidth*0.03),
                                child: InkWell(
                                  onTap: () => _openTopic(context, topic),
                                  borderRadius: BorderRadius.circular(12),
                                  child: Container(
                                    width: screenWidth*0.7,
                                    decoration: BoxDecoration(
                                      color: Colors.lightBlue.shade50,
                                      border: Border.all(
                                        color: Colors.yellowAccent,
                                        width: 5,
                                      ),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    alignment: Alignment.center,
                                    padding: const EdgeInsets.all(8),
                                    child: Text(
                                      topic,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.blue[900],
                                        fontWeight: FontWeight.bold,
                                        fontSize: font24,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),

                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    } else {

      if (screenWidth > 1000) {
        screenWidth = 1000.00;
      }
      if (screenHeight > 600) {
        screenHeight = 600;
      }

      final font24 = screenHeight*0.045;
      final font36 = screenHeight*0.06;

      final boxHeight36 = screenHeight*0.036;

      return Scaffold(
        backgroundColor: Colors.blue[900],
        body: Center(
          child: Container(
            width: screenWidth * 0.85,
            height: screenHeight * 0.95,
            color: Colors.blue[900],
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => _showLanguageDialog(context),
                          child: Image.asset(
                            _flagAssetForLocale(currentLocale),
                            width: 32,
                            height: 32,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(width: 18),
                        if (screenWidth >= 600)
                          SizedBox(
                            width: screenWidth*0.6,
                            child: Text(
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              softWrap: false,
                              '${loc.student}: ${userManager.userName ?? ""}',
                              style: TextStyle(color: Colors.white, fontSize: font24),
                            ),
                          ),
                        if (screenWidth < 600)
                          SizedBox(
                            width: screenWidth*0.6,
                            child: Text(
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              softWrap: false,
                              '${loc.student}: ${userManager.userName ?? ""}',
                              style: TextStyle(color: Colors.white, fontSize: font24),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: boxHeight36/2),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      loc.chooseTopic,
                      style: TextStyle(color: Colors.yellowAccent, fontSize: font36),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          itemCount: topicsG1.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: screenWidth * 0.03),
                              child: InkWell(
                                onTap: () => _openTopic(context, topicsG1[index]),
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  width: screenWidth * 0.3,
                                  decoration: BoxDecoration(
                                    color: Colors.lightBlue.shade50,
                                    border: Border.all(
                                      color: Colors.yellowAccent,
                                      width: 5,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.all(8),
                                  child: Text(
                                    topicsG1[index],
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.blue[900],
                                      fontWeight: FontWeight.bold,
                                      fontSize: font24,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: ListView.builder(
                          itemCount: topicsG2.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(vertical: screenWidth * 0.03),
                              child: InkWell(
                                onTap: () => _openTopic(context, topicsG2[index]),
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  width: screenWidth * 0.4,
                                  decoration: BoxDecoration(
                                    color: Colors.lightBlue.shade50,
                                    border: Border.all(
                                      color: Colors.yellowAccent,
                                      width: 5,
                                    ),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  alignment: Alignment.center,
                                  padding: const EdgeInsets.all(8),
                                  child: Text(
                                    topicsG2[index],
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: Colors.blue[900],
                                      fontWeight: FontWeight.bold,
                                      fontSize: font24,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }
}


void _promptForUserName(BuildContext context) async {
  final loc = AppLocalizations.of(context)!;
  final userManager = Provider.of<UserManager>(context, listen: false);

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final lastNameFocus = FocusNode();

  void submit() {
    final first = firstNameController.text.trim();
    final last = lastNameController.text.trim();
    if (first.isNotEmpty && last.isNotEmpty) {
      final fullName = '$first $last';
      userManager.setUserName(fullName);
      Navigator.of(context).pop();
    }
  }

  await showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => AlertDialog(
      title: Text(loc.enterYourName),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: firstNameController,
            decoration: InputDecoration(hintText: loc.firstNameHint),
            textInputAction: TextInputAction.next,
            onSubmitted: (_) => FocusScope.of(context).requestFocus(lastNameFocus),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: lastNameController,
            focusNode: lastNameFocus,
            decoration: InputDecoration(hintText: loc.lastNameHint),
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => submit(),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: submit,
          child: Text(loc.ok),
        ),
      ],
    ),
  );
}


void _showLanguageDialog(BuildContext context) {
  final localeManager = Provider.of<LocaleManager>(context, listen: false);
  final loc = AppLocalizations.of(context)!;

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(loc.selectLanguage),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _languageOption(context, localeManager, Locale('ru'), 'Русский', 'assets/flags/ru.png'),
            _languageOption(context, localeManager, Locale('uk'), 'Українська', 'assets/flags/ua.png'),
            _languageOption(context, localeManager, Locale('en'), 'English', 'assets/flags/gb.png'),
          ],
        ),
      );
    },
  );
}

Widget _languageOption(BuildContext context, LocaleManager localeManager, Locale locale, String languageName, String flagAsset) {
  return ListTile(
    leading: Image.asset(flagAsset, width: 24, height: 24),
    title: Text(languageName),
    onTap: () {
      localeManager.setLocale(locale);
      Navigator.of(context).pop();
    },
  );
}


String _flagAssetForLocale(Locale locale) {
  switch (locale.languageCode) {
    case 'ru':
      return 'assets/flags/ru.png';
    case 'uk':
      return 'assets/flags/ua.png';
    case 'en':
    default:
      return 'assets/flags/gb.png';
  }
}

class TopicScreen extends StatelessWidget {
  final String topic;

  const TopicScreen({super.key, required this.topic});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(topic)),
      body: Center(
        child: Text('Тренажёр по теме: $topic', style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}

