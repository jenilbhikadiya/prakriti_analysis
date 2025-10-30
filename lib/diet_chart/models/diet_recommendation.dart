// diet_recommendation.dart

import 'package:flutter/material.dart';

class DietRecommendation {
  final String dosha;
  final List<String> bestFoods;
  final List<String> foodsToAvoid;
  final Map<String, List<String>> mealPlan;
  final List<String> dietaryTips;
  final List<String> spicesAndHerbs;
  final Color primaryColor;

  DietRecommendation({
    required this.dosha,
    required this.bestFoods,
    required this.foodsToAvoid,
    required this.mealPlan,
    required this.dietaryTips,
    required this.spicesAndHerbs,
    required this.primaryColor,
  });

  static final recommendations = {
    'Vata': DietRecommendation(
      dosha: 'Vata',
      primaryColor: Colors.blue.shade200, // Matches profile screen
      bestFoods: [
        'Warm soups and stews',
        'Cooked grains (oats, rice)',
        'Root vegetables (carrots, beets)',
        'Nuts and seeds (almonds, sesame)',
        'Dairy products (warm milk, ghee)',
        'Sweet fruits (bananas, avocados)',
      ],
      foodsToAvoid: [
        'Raw vegetables (salads)',
        'Dried fruits',
        'Cold or frozen foods',
        'Carbonated drinks',
        'Excessive coffee or caffeine',
        'Bitter or astringent foods',
      ],
      mealPlan: {
        'Morning': ['Warm lemon water', 'Stewed apples', 'Warm oatmeal with nuts'],
        'Afternoon': ['Vegetable soup (Kitchari)', 'Steamed rice', 'Cooked vegetables'],
        'Evening': ['Light soup', 'Whole grain bread', 'Warm milk with ginger'],
      },
      dietaryTips: [
        'Eat warm, moist, and nourishing foods.',
        'Avoid cold drinks, especially with meals.',
        'Stick to regular meal times.',
        'Include healthy fats like ghee and olive oil.',
        'Stay hydrated with warm water or herbal teas.',
      ],
      spicesAndHerbs: [
        'Ginger',
        'Cinnamon',
        'Cardamom',
        'Cumin',
        'Black pepper',
        'Fennel',
      ],
    ),

    // --- ADDED PITTA ---
    'Pitta': DietRecommendation(
      dosha: 'Pitta',
      primaryColor: Colors.red.shade200, // Matches profile screen
      bestFoods: [
        'Cooling foods (cucumber, mint)',
        'Sweet fruits (grapes, melon, mango)',
        'Bitter greens (kale, dandelion)',
        'Grains (barley, quinoa, basmati rice)',
        'Milk and ghee',
        'Coconut and sunflower seeds',
      ],
      foodsToAvoid: [
        'Spicy foods (hot peppers, cayenne)',
        'Oily or fried foods',
        'Sour foods (vinegar, aged cheese)',
        'Salty foods',
        'Alcohol and coffee',
        'Red meat',
      ],
      mealPlan: {
        'Morning': ['Cool milk', 'Sweet fruits', 'Oatmeal with raisins'],
        'Afternoon': ['Quinoa salad', 'Steamed asparagus', 'Lentil soup (Mung dal)'],
        'Evening': ['Basmati rice', 'Steamed vegetables', 'Cilantro chutney'],
      },
      dietaryTips: [
        'Favor cool, heavy, and slightly dry foods.',
        'Do not skip meals, especially lunch.',
        'Avoid eating when angry or upset.',
        'Drink plenty of cool water.',
        'Eat in a calm, relaxed environment.',
      ],
      spicesAndHerbs: [
        'Coriander',
        'Fennel',
        'Mint',
        'Turmeric',
        'Cardamom',
        'Cilantro',
      ],
    ),

    // --- ADDED KAPHA ---
    'Kapha': DietRecommendation(
      dosha: 'Kapha',
      primaryColor: Colors.green.shade200, // Matches profile screen
      bestFoods: [
        'Light and dry foods',
        'Spicy foods (ginger, black pepper)',
        'Bitter and astringent vegetables (leafy greens)',
        'Legumes (lentils, chickpeas)',
        'Pungent fruits (apples, berries)',
        'Warm water with honey and lemon',
      ],
      foodsToAvoid: [
        'Heavy, oily, or cold foods',
        'Dairy products (cheese, yogurt, ice cream)',
        'Sweet or salty foods',
        'Processed or canned foods',
        'Cold drinks',
        'Overeating, especially at night',
      ],
      mealPlan: {
        'Morning': ['Warm water with honey', 'Poha (flattened rice) or barley'],
        'Afternoon': ['Spicy lentil soup', 'Millet or buckwheat', 'Steamed greens'],
        'Evening': ['Light vegetable soup', 'Toasted whole grain bread', 'Herbal tea'],
      },
      dietaryTips: [
        'Favor warm, light, and dry foods.',
        'Regular exercise is essential.',
        'Avoid oversleeping and daytime naps.',
        'Eat a light breakfast and dinner.',
        'Vary your routine to stay stimulated.',
      ],
      spicesAndHerbs: [
        'Ginger (especially dry)',
        'Black pepper',
        'Turmeric',
        'Cloves',
        'Mustard seeds',
        'Cayenne (in moderation)',
      ],
    ),
  };
}