class AiLogic {
  static String getResponse(
    String input,
    String weight,
    String height,
    String bodyType,
    String dietType,
    String mode,
  ) {
    print("⚡ OFFLINE AI CALLED");
    input = input.toLowerCase();

    double w = double.tryParse(weight) ?? 70;

    double baseCalories =
        bodyType == "Lean" ? w * 35 : bodyType == "Mid" ? w * 30 : w * 25;

    // ================= 🍱 MEAL MODE =================
   // ================= 🍱 ADVANCED MEAL PLAN MODE =================
if (mode == "meal") {

  // STEP 1 — START
  if (input.contains("plan") || input.contains("meal")) {
    return "🔥 Let’s build your PERFECT diet plan\n\n"
        "Answer a few things 👇\n\n"
        "👉 Veg or Non-Veg?\n"
        "👉 Goal (Fat Loss / Muscle Gain / Maintenance)\n"
        "👉 Activity level (Low / Medium / High)\n"
        "👉 Meals per day (3 / 5)\n\n"
        "I’ll customize everything for you 💪";
  }

  // STEP 2 — VEG FAT LOSS
  if (input.contains("veg") && input.contains("fat")) {
    return "🥗 VEG FAT LOSS PLAN\n\n"
        "🎯 Target: ~${(baseCalories - 300).toInt()} kcal\n\n"

        "🍳 Breakfast:\n"
        "Oats (50g) + milk + almonds (~300 kcal)\n\n"

        "🥤 Mid Meal:\n"
        "Apple + green tea (~100 kcal)\n\n"

        "🍱 Lunch:\n"
        "2 roti + sabzi + dal (~450 kcal)\n\n"

        "🍎 Evening Snack:\n"
        "Roasted chana (~150 kcal)\n\n"

        "🌙 Dinner:\n"
        "Paneer (100g) + salad (~350 kcal)\n\n"

        "🌿 Extras:\n"
        "Jeera water + lemon water\n\n"

        "🔥 Tip: Keep carbs low at night\n"
        "Consistency = fat loss 💪";
  }

  // STEP 3 — NON VEG FAT LOSS
  if (input.contains("non") && input.contains("fat")) {
    return "🍗 NON-VEG FAT LOSS PLAN\n\n"
        "🎯 Target: ~${(baseCalories - 300).toInt()} kcal\n\n"

        "🍳 Breakfast:\n"
        "Boiled eggs (3) + toast (~300 kcal)\n\n"

        "🥤 Mid Meal:\n"
        "Fruit (~100 kcal)\n\n"

        "🍱 Lunch:\n"
        "Chicken (150g) + roti + sabzi (~500 kcal)\n\n"

        "🍎 Snack:\n"
        "Boiled eggs (2 ~140 kcal)\n\n"

        "🌙 Dinner:\n"
        "Grilled chicken + salad (~350 kcal)\n\n"

        "🌿 Extras:\n"
        "Green tea + hydration\n\n"

        "🔥 Tip: High protein = fat burn\n"
        "Stay disciplined 💪";
  }

  // STEP 4 — VEG MUSCLE GAIN
  if (input.contains("veg") && input.contains("muscle")) {
    return "💪 VEG MUSCLE GAIN PLAN\n\n"
        "🎯 Target: ~${(baseCalories + 300).toInt()} kcal\n\n"

        "🍳 Breakfast:\n"
        "Oats + peanut butter (~400 kcal)\n\n"

        "🥤 Mid Meal:\n"
        "Banana + milk (~250 kcal)\n\n"

        "🍱 Lunch:\n"
        "Roti + paneer + dal (~600 kcal)\n\n"

        "🍎 Snack:\n"
        "Nuts + fruit (~250 kcal)\n\n"

        "🌙 Dinner:\n"
        "Paneer + veggies (~500 kcal)\n\n"

        "🌿 Extras:\n"
        "Protein rich foods + hydration\n\n"

        "🔥 Tip: Eat more + train hard\n"
        "Growth mode 💪";
  }

  // STEP 5 — NON VEG MUSCLE GAIN
  if (input.contains("non") && input.contains("muscle")) {
    return "🔥 NON-VEG MUSCLE GAIN PLAN\n\n"
        "🎯 Target: ~${(baseCalories + 400).toInt()} kcal\n\n"

        "🍳 Breakfast:\n"
        "Eggs (4) + toast (~400 kcal)\n\n"

        "🥤 Mid Meal:\n"
        "Banana shake (~300 kcal)\n\n"

        "🍱 Lunch:\n"
        "Chicken (200g) + rice (~700 kcal)\n\n"

        "🍎 Snack:\n"
        "Eggs + nuts (~300 kcal)\n\n"

        "🌙 Dinner:\n"
        "Chicken + veggies (~500 kcal)\n\n"

        "🌿 Extras:\n"
        "Hydration + protein intake\n\n"

        "🔥 Tip: Progressive overload + food\n"
        "Build strength 💪";
  }

  // STEP 6 — ACTIVITY BASED RESPONSE
  if (input.contains("low")) {
    return "🧘 Low activity detected\n\n"
        "👉 Keep calories controlled\n"
        "👉 Focus on clean eating\n\n"
        "Stay consistent 💪";
  }

  if (input.contains("high")) {
    return "🏋️ High activity lifestyle\n\n"
        "👉 You need more calories\n"
        "👉 Add protein + carbs\n\n"
        "Fuel your performance 💪";
  }

  // STEP 7 — MEALS COUNT
  if (input.contains("3")) {
    return "🍽️ 3 Meals Plan\n\n"
        "👉 Bigger meals\n"
        "👉 Balanced macros\n\n"
        "Works well 👍";
  }

  if (input.contains("5")) {
    return "🍽️ 5 Meals Plan\n\n"
        "👉 Smaller frequent meals\n"
        "👉 Better metabolism\n\n"
        "Smart choice 💪";
  }

  // DEFAULT
  return "😄 Tell me:\n\n"
      "👉 Veg or Non-Veg\n"
      "👉 Goal (Fat Loss / Muscle Gain)\n"
      "👉 Activity level\n"
      "👉 Meals per day\n\n"
      "I’ll build a FULL personalized plan 💪";
}

    // ================= 🍔 CHEAT MODE =================

    // 🍕 JUNK
    if (input.contains("pizza")) {
      return "😂 Pizza attack!\n\n~800 kcal\n\n👉 Eat protein + salad\n👉 Walk 20 mins\n\nBack on track 💪";
    }

    if (input.contains("burger")) {
      return "😅 Burger hit (~700–900 kcal)\n\n👉 Light dinner\n👉 No sugar\n\nBalance it 💪";
    }

    if (input.contains("fries")) {
      return "🍟 Fries (~300 kcal)\n\n👉 Avoid oil next meal\n👉 Add fiber\n\nEasy fix 👍";
    }

    if (input.contains("momos")) {
      return "🥟 Momos (~400 kcal)\n\n👉 Add protein meal later\n👉 Walk\n\nStill manageable 💪";
    }

    if (input.contains("chocolate")) {
      return "🍫 Sweet craving (~200 kcal)\n\n👉 Skip sugar later\n👉 Add protein\n\nNo guilt 😄";
    }

    // 🥤 DRINKS
    if (input.contains("coke") || input.contains("pepsi")) {
      return "🥤 Sugary drink (~140 kcal)\n\n👉 Drink water\n👉 Add protein\n\nFix done 💪";
    }

    if (input.contains("juice")) {
      return "🧃 Juice (~120 kcal)\n\n👉 Prefer whole fruit next time\n👉 Add fiber now\n\nSmart swap 👍";
    }

    if (input.contains("milkshake")) {
      return "🥤 Milkshake (~300 kcal)\n\n👉 Skip dessert later\n👉 Light meal\n\nBalance it 💪";
    }

    // 🍱 HEALTHY
    if (input.contains("roti")) {
      return "👌 Roti meal (~300 kcal)\n\n👉 Add protein\n👉 Add salad\n\nGood job 💪";
    }

    if (input.contains("rice")) {
      return "🍚 Rice (~400 kcal)\n\n👉 Add dal/curd\n👉 Control portion\n\nNice 👍";
    }

    if (input.contains("dal")) {
      return "🥣 Dal (~180 kcal)\n\n👉 Good protein\n👉 Add veggies\n\nSolid 💪";
    }

    if (input.contains("paneer")) {
      return "🧀 Paneer (~265 kcal)\n\n👉 Great protein\n👉 Keep portion moderate\n\nGood choice 💪";
    }

    if (input.contains("chicken")) {
      return "🍗 Chicken (~165 kcal)\n\n👉 Lean protein\n👉 Perfect for balance\n\nExcellent 💪";
    }

    if (input.contains("egg")) {
      return "🥚 Eggs (~70 kcal each)\n\n👉 Great protein\n👉 Keep 2–4 eggs\n\nStrong choice 💪";
    }

    // 🥗 SALADS / HEALTH
    if (input.contains("salad")) {
      return "🥗 Salad (~80 kcal)\n\n👉 Great fiber\n👉 Add protein\n\nPerfect 💪";
    }

    if (input.contains("fruit")) {
      return "🍎 Fruit (~80–100 kcal)\n\n👉 Natural sugar\n👉 Good choice\n\nKeep going 💪";
    }

    if (input.contains("banana")) {
      return "🍌 Banana (~100 kcal)\n\n👉 Quick energy\n👉 Good pre-workout\n\nNice 👍";
    }

    // ❌ NOTHING
    if (input.contains("nothing") || input.contains("skip")) {
      return "⚠️ Skipping meals\n\n👉 Eat something light now (~200 kcal)\n👉 Don’t overeat later\n\nFuel your body 💪";
    }

    // 😄 EMOTIONAL
    if (input.contains("messed") || input.contains("bad")) {
      return "💯 Relax — one meal doesn’t matter\n\n👉 Fix next meal\n👉 Stay active\n\nProgress > perfection 💪";
    }

    if (input.contains("hungry")) {
      return "😄 Eat smart\n\n👉 Protein snack (~200 kcal)\n👉 Avoid junk\n\nStay sharp 💪";
    }

    // 🏋️ FITNESS
    if (input.contains("gym")) {
      return "🏋️ Gym day!\n\n👉 Protein intake important\n👉 Stay hydrated\n\nGo hard 💪";
    }

    if (input.contains("walk")) {
      return "🚶 Walking helps burn ~100 kcal/20 mins\n\n👉 Keep moving\n\nNice 👍";
    }

    // 🌿 SKIN / HEALTH
    if (input.contains("skin") || input.contains("glow")) {
      return "✨ Skin boost\n\n👉 Lemon water\n👉 Cucumber\n👉 Hydration\n\nGlow incoming 💧";
    }

    if (input.contains("digestion")) {
      return "🌿 Digestion fix\n\n👉 Jeera water\n👉 Fiber foods\n\nStay light 👍";
    }

    // 🔁 DEFAULT
    return "😄 Tell me exactly what you ate\n\nI’ll calculate and fix it smartly 💪";
  }
}