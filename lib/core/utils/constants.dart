import 'package:nihongo_memo/features/memos/data/models/onboarding.dart';

String MEMO_ENTITY = 'memos';
String ON_BOARDING_ENTITY = 'onboarding';
final List<Onboarding> onBoardingPages = [
  Onboarding(
    title: 'Never lose a new word',
    description: 'Learned a word today? Save it here in seconds, so it is still yours tomorrow.',
    image: 'assets/svg/Notes.json',
    duration: 2,
  ),
  Onboarding(
    title: 'Review today, speak better tomorrow',
    description: 'Every memo you review makes your conversations sound more natural.',
    image: 'assets/svg/checklist.json',
    duration: 3,
  ),
  Onboarding(
    title: 'Ready for your first word?',
    description: "Little by little, your vocabulary will grow. Let's go!",
    image: 'assets/svg/Successful.json',
    duration: 3,
  ),
];