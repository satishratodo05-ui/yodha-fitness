import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/nutrition_provider.dart';
import '../../providers/user_provider.dart';
import '../../utils/constants.dart';
import '../../models/nutrition_model.dart';
import 'package:animate_do/animate_do.dart';
import '../../utils/validators.dart';

class NutritionScreen extends StatefulWidget {
  const NutritionScreen({super.key});

  @override
  State<NutritionScreen> createState() => _NutritionScreenState();
}

class _NutritionScreenState extends State<NutritionScreen> {
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final nutritionProvider = context.read<NutritionProvider>();
        final userProvider = context.read<UserProvider>();
        final level = userProvider.user?.level ?? FitnessLevel.beginner;
        nutritionProvider.initializeNutrition(level);
      });
      _initialized = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final nutritionProvider = context.watch<NutritionProvider>();
    final userProvider = context.watch<UserProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // ── Hero Header ──
          SliverToBoxAdapter(
            child: Container(
              height: 440,
              decoration: const BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: Stack(
                children: [
                   // Background Image with dark overlay
                  Positioned.fill(
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.asset(
                            'assets/images/hero_bg.png',
                            fit: BoxFit.cover,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.black.withOpacity(0.6),
                                  AppColors.primary.withOpacity(0.8),
                                  Colors.black.withOpacity(0.9),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  // Content
                  Padding(
                    padding: const EdgeInsets.fromLTRB(28, 60, 28, 36),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            FadeInDown(
                              child: Text(
                                'NUTRITION',
                                style: AppTextStyles.headline1.copyWith(
                                  color: Colors.white,
                                  fontSize: 28,
                                  letterSpacing: -1,
                                ),
                              ),
                            ),
                            FadeInDown(
                              delay: const Duration(milliseconds: 100),
                              child: Row(
                                children: [
                                  _buildDietTypeSelector(context, nutritionProvider, userProvider.user!.level),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        // Calorie Ring
                        Center(
                          child: FadeIn(
                            delay: const Duration(milliseconds: 200),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 210,
                                  height: 210,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.white.withOpacity(0.1), width: 10),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.primary.withOpacity(0.3),
                                        blurRadius: 40,
                                        spreadRadius: 5,
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      '${nutritionProvider.getTotalCalories()}',
                                      style: const TextStyle(
                                        fontFamily: AppTextStyles.fontFamily,
                                        color: Colors.white,
                                        fontSize: 52,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                    Text(
                                      'DAILY KCAL',
                                      style: AppTextStyles.caption.copyWith(
                                        color: Colors.white,
                                        letterSpacing: 2,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Spacer(),
                        // Macros Summary
                        FadeInUp(
                          delay: const Duration(milliseconds: 400),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              _macroHeroStat('PROTEIN', '${nutritionProvider.getTotalProtein()}g', Colors.redAccent),
                              _vMacroDivider(),
                              _macroHeroStat('CARBS', '${nutritionProvider.getTotalCarbs()}g', Colors.orangeAccent),
                              _vMacroDivider(),
                              _macroHeroStat('FATS', '${nutritionProvider.getTotalFats()}g', Colors.yellowAccent),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: SingleChildScrollView(
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FadeInUp(
                      delay: const Duration(milliseconds: 500),
                      child: Row(
                        children: [
                          Container(width: 4, height: 20, color: AppColors.primary),
                          const SizedBox(width: 12),
                          Text(
                            'PRESCRIBED MEALS',
                            style: AppTextStyles.caption.copyWith(
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2.0,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: nutritionProvider.meals.length,
                      itemBuilder: (context, index) {
                        return FadeInUp(
                          delay: Duration(milliseconds: 600 + (index * 100)),
                          child: _mealCard(nutritionProvider.meals[index]),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: FloatingActionButton.extended(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => GroceryListScreen(groceries: nutritionProvider.getGroceryList()),
            ),
          ),
          backgroundColor: AppColors.primary,
          elevation: 20,
          label: const Text('SHOPPING LIST', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
          icon: const Icon(Icons.shopping_basket_rounded),
        ),
      ),
    );
  }

  Widget _macroHeroStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontFamily: AppTextStyles.fontFamily,
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.w900,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontFamily: AppTextStyles.fontFamily,
            color: color,
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _vMacroDivider() {
    return Container(
      width: 1.5,
      height: 32,
      color: Colors.white.withOpacity(0.1),
    );
  }

  Widget _buildDietTypeSelector(BuildContext context, NutritionProvider provider, FitnessLevel level) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: PopupMenuButton<DietType>(
        initialValue: provider.dietType,
        onSelected: (type) => provider.updateDietType(type, level),
        itemBuilder: (context) => DietType.values.map((type) => PopupMenuItem(
          value: type,
          child: Row(
            children: [
              Icon(type.icon, size: 18, color: type.color),
              const SizedBox(width: 12),
              Text(type.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
        )).toList(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(provider.dietType.icon, size: 16, color: provider.dietType.color),
              const SizedBox(width: 8),
              Text(provider.dietType.name.toUpperCase(), 
                style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w900, color: Colors.white)),
              const Icon(Icons.arrow_drop_down, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mealCard(MealModel meal) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider),
      ),
      child: Theme(
        data: ThemeData(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.all(16),
          leading: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.restaurant_rounded, color: AppColors.primary, size: 24),
          ),
          title: Text(meal.name.toUpperCase(), 
            style: AppTextStyles.bodyBold.copyWith(fontSize: 16, letterSpacing: 0.5)),
          subtitle: Text(meal.mealType.toUpperCase(), 
            style: AppTextStyles.caption.copyWith(color: AppColors.primary, fontWeight: FontWeight.w900)),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(color: AppColors.divider),
                  const SizedBox(height: 8),
                  Text('ESSENTIAL INGREDIENTS', 
                    style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1.5, color: Colors.white)),
                  const SizedBox(height: 12),
                  ...meal.ingredients.map((ing) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle_outline_rounded, size: 14, color: AppColors.success),
                        const SizedBox(width: 8),
                        Text(ing.toUpperCase(), style: AppTextStyles.caption.copyWith(fontSize: 12)),
                      ],
                    ),
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class GroceryListScreen extends StatelessWidget {
  final List<String> groceries;
  const GroceryListScreen({super.key, required this.groceries});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('SHOPPING LIST', 
          style: AppTextStyles.headline3.copyWith(fontWeight: FontWeight.w900, letterSpacing: 2.0)),
        centerTitle: false,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: ListView.builder(
            padding: const EdgeInsets.all(AppSpacing.lg),
            itemCount: groceries.length,
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.only(bottom: AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.divider),
                ),
                child: CheckboxListTile(
                  value: false,
                  onChanged: (_) {},
                  title: Text(groceries[index].toUpperCase(), 
                    style: AppTextStyles.bodyBold.copyWith(fontWeight: FontWeight.w900, letterSpacing: 0.5)),
                  activeColor: AppColors.primary,
                  checkboxShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  secondary: const Icon(Icons.shopping_basket_rounded, color: AppColors.primary),
                  controlAffinity: ListTileControlAffinity.trailing,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
