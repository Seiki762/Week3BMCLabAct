import 'dart:io';

void main() {

  bool running = true;

  while (running) {
    print('\n=== MAIN MENU ===');
    print('1. Budget Tracker');
    print('2. Grade Calculator');
    print('3. Exit');
    stdout.write('Choose an option: ');

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        budgetTracker();
        break;

      case '2':
        gradeCalculator();
        break;

      case '3':
        running = false;
        print('UWIAN NA');
        break;

      default:
        print('Invalid option, try again.');
    }
  }
}

void budgetTracker() {

  stdout.write('Enter monthly allowance: ');
  String? allowanceInput = stdin.readLineSync();

  double? allowance = double.tryParse(allowanceInput ?? '');

  if (allowance == null || allowance <= 0) {
    print('Invalid allowance.');
    return;
  }

  stdout.write('Food expense: ');
  double? food = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Transportation expense: ');
  double? transport = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('School materials expense: ');
  double? school = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Other expense: ');
  double? others = double.tryParse(stdin.readLineSync() ?? '');

  if (food == null ||
      transport == null ||
      school == null ||
      others == null ||
      food < 0 ||
      transport < 0 ||
      school < 0 ||
      others < 0) {
    print('Invalid expense input.');
    return;
  }

  double totalExpenses = food + transport + school + others;
  double remaining = allowance - totalExpenses;

  double foodPercent = (food / allowance) * 100;
  double transportPercent = (transport / allowance) * 100;
  double schoolPercent = (school / allowance) * 100;
  double othersPercent = (others / allowance) * 100;

  print('\n=== BUDGET SUMMARY ===');
  print('Allowance: ₱${allowance.toStringAsFixed(2)}');

  print('\nExpenses:');
  print('Food: ₱${food.toStringAsFixed(2)} (${foodPercent.toStringAsFixed(2)}%)');
  print('Transportation: ₱${transport.toStringAsFixed(2)} (${transportPercent.toStringAsFixed(2)}%)');
  print('School Materials: ₱${school.toStringAsFixed(2)} (${schoolPercent.toStringAsFixed(2)}%)');
  print('Others: ₱${others.toStringAsFixed(2)} (${othersPercent.toStringAsFixed(2)}%)');

  print('\nTotal Expenses: ₱${totalExpenses.toStringAsFixed(2)}');
  print('Remaining Balance: ₱${remaining.toStringAsFixed(2)}');

  if (totalExpenses > allowance) {
    print('Warning: Your plan exceeds your allowance!');
  } else if (totalExpenses == allowance) {
    print('You are spending exactly your allowance. No savings left.');
  } else if (totalExpenses < allowance &&
      remaining >= allowance * 0.20) {
    print('Great! You are saving at least 20% of your allowance.');
  } else {
    print('You are within budget, but your savings are less than 20%.');
  }
}

void gradeCalculator() {

  stdout.write('How many quizzes do you have? ');
  int? numberOfQuizzes =
      int.tryParse(stdin.readLineSync() ?? '');

  if (numberOfQuizzes == null || numberOfQuizzes <= 0) {
    print('Invalid number of quizzes.');
    return;
  }

  double totalQuiz = 0;

  for (int i = 1; i <= numberOfQuizzes; i++) {

    stdout.write('Enter Quiz $i score: ');
    double? score =
        double.tryParse(stdin.readLineSync() ?? '');

    if (score == null) {
      print('Invalid score.');
      return;
    }

    totalQuiz += score;
  }

  double quizAverage = totalQuiz / numberOfQuizzes;

  stdout.write('Enter Midterm Score: ');
  double? midtermScore =
      double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Enter Final Score: ');
  double? finalScore =
      double.tryParse(stdin.readLineSync() ?? '');

  if (midtermScore == null || finalScore == null) {
    print('Invalid input.');
    return;
  }

  double finalGrade =
      quizAverage * 0.30 +
      midtermScore * 0.30 +
      finalScore * 0.40;

  print('\n=== GRADE SUMMARY ===');
  print('Quiz Average: ${quizAverage.toStringAsFixed(2)}');
  print('Final Grade: ${finalGrade.toStringAsFixed(2)}');

  if (finalGrade >= 90) {
    print('Excellent, Aliah! Grade: A');
  } else if (finalGrade >= 80) {
    print('Very good, Aliah! Grade: B');
  } else if (finalGrade >= 70) {
    print('Good, Aliah! Grade: C');
  } else if (finalGrade >= 60) {
    print('Needs improvement. Grade: D');
  } else {
    print('At risk, Aliah. Grade: F');
  }
}