class MemoryService {
  static String? goal;
  static String? lastFood;
  static String? preference;

  static void updateMemory(String input) {
    input = input.toLowerCase();

    if (input.contains("fat")) {
      goal = "fat loss";
    } else if (input.contains("muscle")) {
      goal = "muscle gain";
    }

    if (input.contains("pizza") ||
        input.contains("burger") ||
        input.contains("fries")) {
      lastFood = input;
    }

    if (input.contains("veg")) {
      preference = "vegetarian";
    } else if (input.contains("non veg")) {
      preference = "non-vegetarian";
    }
  }

  static String getMemory() {
    return "Memory:\n"
        "Goal: ${goal ?? "unknown"}\n"
        "Preference: ${preference ?? "unknown"}\n"
        "Last food: ${lastFood ?? "none"}\n";
  }
}