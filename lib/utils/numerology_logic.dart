class NumerologyLogic {
  static int reduceToSingleDigit(int number, {bool keepMasterNumbers = false}) {
    if (keepMasterNumbers && (number == 11 || number == 22 || number == 33)) {
      return number;
    }
    while (number > 9) {
      if (keepMasterNumbers && (number == 11 || number == 22 || number == 33)) {
        return number;
      }
      int sum = 0;
      for (var char in number.toString().split('')) {
        sum += int.parse(char);
      }
      number = sum;
    }
    return number;
  }

  static int calculateLifePathNumber(DateTime dob) {
    int day = reduceToSingleDigit(dob.day);
    int month = reduceToSingleDigit(dob.month);
    int year = reduceToSingleDigit(dob.year);
    return reduceToSingleDigit(day + month + year, keepMasterNumbers: true);
  }

  static int calculateBirthNumber(DateTime dob) {
    return reduceToSingleDigit(dob.day);
  }

  static Map<int, int> calculateLoShuGrid(DateTime dob) {
    Map<int, int> grid = {};
    String dobStr = "${dob.day}${dob.month}${dob.year}";
    for (var char in dobStr.split('')) {
      int digit = int.parse(char);
      if (digit != 0) {
        grid[digit] = (grid[digit] ?? 0) + 1;
      }
    }
    return grid;
  }

  static int calculateChaldeanNameNumber(String name) {
    const Map<String, int> chaldeanTable = {
      'A': 1, 'I': 1, 'J': 1, 'Q': 1, 'Y': 1,
      'B': 2, 'K': 2, 'R': 2,
      'C': 3, 'G': 3, 'L': 3, 'S': 3,
      'D': 4, 'M': 4, 'T': 4,
      'E': 5, 'H': 5, 'N': 5, 'X': 5,
      'U': 6, 'V': 6, 'W': 6,
      'O': 7, 'Z': 7,
      'F': 8, 'P': 8,
    };

    int sum = 0;
    for (var char in name.toUpperCase().split('')) {
      sum += chaldeanTable[char] ?? 0;
    }
    return reduceToSingleDigit(sum);
  }

  static int calculatePhoneNumberLuck(String phone) {
    int sum = 0;
    for (var char in phone.split('')) {
      int? digit = int.tryParse(char);
      if (digit != null) sum += digit;
    }
    return reduceToSingleDigit(sum);
  }

  static String getLifePathMeaning(int number) {
    switch (number) {
      case 1: return "The Leader: Independent, creative, and ambitious.";
      case 2: return "The Peacemaker: Diplomatic, sensitive, and cooperative.";
      case 3: return "The Communicator: Expressive, social, and optimistic.";
      case 4: return "The Builder: Practical, disciplined, and reliable.";
      case 5: return "The Adventurer: Versatile, freedom-loving, and curious.";
      case 6: return "The Nurturer: Responsible, caring, and harmonious.";
      case 7: return "The Seeker: Analytical, spiritual, and introspective.";
      case 8: return "The Powerhouse: Authoritative, business-minded, and balanced.";
      case 9: return "The Humanitarian: Compassionate, idealistic, and selfless.";
      case 11: return "Master Number - The Visionary: Intuitive and inspirational.";
      case 22: return "Master Number - The Master Builder: Practical visionary.";
      default: return "A unique and complex vibration.";
    }
  }

  static Map<String, dynamic> calculateCompatibility(DateTime dob1, DateTime dob2) {
    int lp1 = calculateLifePathNumber(dob1);
    int lp2 = calculateLifePathNumber(dob2);
    
    // Normalize master numbers for simple score calculation if needed
    int n1 = lp1 > 9 ? reduceToSingleDigit(lp1) : lp1;
    int n2 = lp2 > 9 ? reduceToSingleDigit(lp2) : lp2;

    // A simple but effective compatibility algorithm based on Life Path Numbers
    int score = 0;
    String loveEnergy = "";
    String marriageMatch = "";
    List<String> strengths = [];
    List<String> weaknesses = [];
    
    // Sum of numbers determines the "Relationship Number"
    int relNumber = reduceToSingleDigit(n1 + n2);

    if (n1 == n2) {
      score = 90;
      loveEnergy = "Perfect mirror souls. Deep understanding and shared values.";
      marriageMatch = "High marriage compatibility. Strong foundations.";
      strengths = ["Mutual Understanding", "Shared Vision", "Harmony"];
      weaknesses = ["Lack of variety", "Magnified common flaws"];
    } else if ((n1 + n2) % 2 == 0) {
      score = 85;
      loveEnergy = "Strong emotional bond with balanced energies.";
      marriageMatch = "Very good prospects for a stable long-term union.";
      strengths = ["Emotional Balance", "Stability", "Loyalty"];
      weaknesses = ["Predictability", "Avoidance of conflict"];
    } else {
      score = 75;
      loveEnergy = "Dynamic and exciting energy. Creative but needs effort.";
      marriageMatch = "Good potential if communication remains a priority.";
      strengths = ["Passion", "Growth", "Excitement"];
      weaknesses = ["Communication gaps", "Occasional friction"];
    }

    // Adjust score based on specific pairings (example logic)
    if ((n1 == 1 && n2 == 3) || (n1 == 3 && n2 == 1)) score = 95;
    if ((n1 == 2 && n2 == 6) || (n1 == 6 && n2 == 2)) score = 92;

    return {
      "score": score,
      "loveEnergy": loveEnergy,
      "marriageMatch": marriageMatch,
      "strengths": strengths,
      "weaknesses": weaknesses,
      "luckyNumber": relNumber,
      "advice": "Embrace your differences as opportunities for growth. Open communication is your strongest tool."
    };
  }
}
