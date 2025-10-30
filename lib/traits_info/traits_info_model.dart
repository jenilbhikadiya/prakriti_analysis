// traits_info_model.dart

class TraitInfo {
  final String dosha;
  final String elements;
  final String qualities;
  final String characteristics;
  final String physicalTraits;
  final String mentalTraits;
  final String balancingTips;
  final List<String> foods;

  const TraitInfo({
    required this.dosha,
    required this.elements,
    required this.qualities,
    required this.characteristics,
    required this.physicalTraits,
    required this.mentalTraits,
    required this.balancingTips,
    required this.foods,
  });
}

const List<TraitInfo> traitsInfo = [
  TraitInfo(
    dosha: 'Vata',
    elements: 'Ether & Air',
    qualities: 'Light, Dry, Cold, Rough, Mobile, Subtle',
    characteristics:
    'Governs all movement in the body, including nerve impulses, breathing, and elimination. Vata types are often creative, energetic, and lively.',
    physicalTraits:
    'Thin build, dry skin and hair, cold hands and feet. Tend to have irregular appetite and sleep patterns.',
    mentalTraits:
    'Quick-minded, flexible, and creative. When out of balance, can be anxious, worried, and prone to insomnia.',
    balancingTips:
    'Maintain routine, stay warm, and consume warm, nourishing foods. Meditation and grounding practices are very beneficial.',
    foods: [
      'Warm, cooked foods (soups, stews)',
      'Root vegetables (carrots, beets)',
      'Grains (rice, oats)',
      'Sweet fruits (bananas, avocados)',
      'Healthy fats (ghee, olive oil)'
    ],
  ),
  TraitInfo(
    dosha: 'Pitta',
    elements: 'Fire & Water',
    qualities: 'Hot, Sharp, Light, Oily, Liquid',
    characteristics:
    'Governs digestion, metabolism, and transformation. Pitta types are often intelligent, goal-oriented, and driven.',
    physicalTraits:
    'Medium build, strong appetite, warm body temperature. Often have sensitive skin, freckles, or moles.',
    mentalTraits:
    'Sharp intellect, strong concentration, and good leadership qualities. When out of balance, can be irritable, angry, and critical.',
    balancingTips:
    'Keep cool, avoid excessive heat (spicy food, sun), and practice moderation. Calming activities and spending time in nature are helpful.',
    foods: [
      'Cooling foods (cucumber, cilantro)',
      'Sweet fruits (grapes, melon)',
      'Bitter greens (kale, dandelion)',
      'Grains (barley, quinoa)',
      'Milk and ghee'
    ],
  ),
  TraitInfo(
    dosha: 'Kapha',
    elements: 'Earth & Water',
    qualities: 'Heavy, Slow, Cool, Oily, Smooth, Stable',
    characteristics:
    'Governs structure, stability, and lubrication. Kapha types are typically calm, compassionate, and strong.',
    physicalTraits:
    'Solid, heavier build, strong stamina. Tend to have smooth, oily skin and thick hair. Digestion can be slow.',
    mentalTraits:
    'Calm, steady, and loyal. Very compassionate and nurturing. When out of balance, can be lethargic, possessive, and resistant to change.',
    balancingTips:
    'Stay active, seek new experiences, and avoid oversleeping. Favor warm, light, and spicy foods. Regular exercise is key.',
    foods: [
      'Light and dry foods',
      'Spicy foods (ginger, black pepper)',
      'Bitter and astringent vegetables (leafy greens)',
      'Legumes (lentils, chickpeas)',
      'Warm water with honey'
    ],
  ),
];