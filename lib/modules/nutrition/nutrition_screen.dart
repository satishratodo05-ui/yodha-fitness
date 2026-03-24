import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/nutrition_provider.dart';
import '../../providers/user_provider.dart';
import '../../utils/constants.dart';
import '../../models/nutrition_model.dart';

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
      // Ensure NutritionProvider is initialized once after first build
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
      appBar: AppBar(
        title: Text('NUTRITION GUIDE', 
          style: AppTextStyles.headline3.copyWith(
            letterSpacing: 2.0, 
            fontSize: 18,
            fontWeight: FontWeight.w900,
          )
        ),
        centerTitle: false,
        actions: [
          _buildDietTypeSelector(context, nutritionProvider, userProvider.user!.level),
          const SizedBox(width: AppSpacing.sm),
          if (userProvider.user?.level == FitnessLevel.advanced)
            _buildDietModeSelector(context, nutritionProvider, userProvider.user!.level),
          const SizedBox(width: AppSpacing.md),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Calorie summary Container - Visual Redesign
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    boxShadow: AppShadows.medium,
                  ),
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('ENERGY BALANCE', 
                                style: AppTextStyles.caption.copyWith(
                                  fontWeight: FontWeight.w900, 
                                  letterSpacing: 2.0,
                                  color: AppColors.textHint,
                                )
                              ),
                              const SizedBox(height: 8),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.baseline,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text('${nutritionProvider.getTotalCalories()}', 
                                    style: AppTextStyles.headline1.copyWith(
                                      color: AppColors.primary, 
                                      fontSize: 48,
                                      fontWeight: FontWeight.w900,
                                    )
                                  ),
                                  const SizedBox(width: 8),
                                  Text('KCAL', 
                                    style: AppTextStyles.caption.copyWith(
                                      fontWeight: FontWeight.w900,
                                      color: AppColors.textHint,
                                    )
                                  ),
                                ],
                              ),
                            ],
                          ),
                          _buildGoalBadge(nutritionProvider.isCalorieGoalMet),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: LinearProgressIndicator(
                              value: nutritionProvider.getCalorieProgress(),
                              minHeight: 16,
                              backgroundColor: AppColors.surfaceVariant,
                              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
                            ),
                          ),
                          if (nutritionProvider.getCalorieProgress() > 0.1)
                            Positioned.fill(
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Padding(
                                  padding: const EdgeInsets.only(left: 12.0),
                                  child: Container(
                                    width: 4,
                                    height: 4,
                                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('INTAKE: ${nutritionProvider.getTotalCalories()} KCAL', 
                            style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w900, fontSize: 10)),
                          Text('GOAL: ${nutritionProvider.dailyCalorieGoal} KCAL', 
                            style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w900, fontSize: 10, color: AppColors.primary)),
                        ],
                      ),
                    ],
                  ),
                ),

            const SizedBox(height: AppSpacing.xl),

            _sectionHeader('MACRO BREAKDOWN'),
            const SizedBox(height: AppSpacing.md),

            Container(
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                boxShadow: AppShadows.soft,
              ),
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildMacroColumn('Protein', '${nutritionProvider.getTotalProtein()}g', AppColors.primary, nutritionProvider.getMacroBreakdown()['protein']!),
                  _buildMacroColumn('Carbs', '${nutritionProvider.getTotalCarbs()}g', AppColors.secondary, nutritionProvider.getMacroBreakdown()['carbs']!),
                  _buildMacroColumn('Fats', '${nutritionProvider.getTotalFats()}g', AppColors.warning, nutritionProvider.getMacroBreakdown()['fats']!),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            _sectionHeader('TODAY\'S MEALS'),
            const SizedBox(height: AppSpacing.md),

            ...nutritionProvider.meals.map((meal) => _buildMealCard(meal)),

            const SizedBox(height: AppSpacing.xl),

            Container(
              width: double.infinity,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(AppRadius.lg), boxShadow: AppShadows.premium),
              child: ElevatedButton.icon(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => GroceryListScreen(groceries: nutritionProvider.getGroceryList()))),
                icon: const Icon(Icons.shopping_bag_outlined),
                label: const Text('GENERATE GROCERY LIST'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.textPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),
          ],
        ),
      ),
    ),
    ),
  );
 }

  Widget _buildDietTypeSelector(BuildContext context, NutritionProvider provider, FitnessLevel level) {
    return PopupMenuButton<DietType>(
      onSelected: (type) => provider.updateDietType(type, level),
      offset: const Offset(0, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
      itemBuilder: (context) => [
        PopupMenuItem(value: DietType.vegetarian, child: _buildDietTypeMenuItem('VEGETARIAN', Icons.eco_rounded, AppColors.success)),
        PopupMenuItem(value: DietType.nonVegetarian, child: _buildDietTypeMenuItem('NON-VEG', Icons.restaurant_rounded, AppColors.error)),
        PopupMenuItem(value: DietType.vegan, child: _buildDietTypeMenuItem('VEGAN', Icons.spa_rounded, AppColors.secondary)),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: provider.dietType.color.withOpacity(0.1), 
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: provider.dietType.color.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(provider.dietType.icon, size: 16, color: provider.dietType.color),
            const SizedBox(width: 6),
            Text(provider.dietType.name.toUpperCase(), 
              style: AppTextStyles.caption.copyWith(
                color: provider.dietType.color, 
                fontWeight: FontWeight.w900, 
                fontSize: 11,
                letterSpacing: 0.5,
              )
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDietTypeMenuItem(String label, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 12),
        Text(label, style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1.0)),
      ],
    );
  }

  Widget _buildDietModeSelector(BuildContext context, NutritionProvider provider, FitnessLevel level) {
    return PopupMenuButton<DietMode>(
      onSelected: (mode) => provider.updateDietMode(mode, level),
      offset: const Offset(0, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
      itemBuilder: (context) => [
        PopupMenuItem(value: DietMode.bulk, child: _buildDietMenuItem('BULK MODE', Icons.add_chart_rounded, AppColors.success)),
        PopupMenuItem(value: DietMode.cut, child: _buildDietMenuItem('CUT MODE', Icons.query_stats_rounded, AppColors.error)),
        PopupMenuItem(value: DietMode.maintenance, child: _buildDietMenuItem('BALANCE', Icons.balance_rounded, AppColors.secondary)),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1), 
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppColors.primary.withOpacity(0.2)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(provider.dietMode.name.toUpperCase(), 
              style: AppTextStyles.caption.copyWith(
                color: AppColors.primary, 
                fontWeight: FontWeight.w900, 
                fontSize: 11,
                letterSpacing: 1.0,
              )
            ),
            const SizedBox(width: 4),
            const Icon(Icons.tune_rounded, size: 16, color: AppColors.primary),
          ],
        ),
      ),
    );
  }

  Widget _buildDietMenuItem(String label, IconData icon, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 12),
        Text(label, style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1.0)),
      ],
    );
  }

  Widget _buildGoalBadge(bool met) {
    final color = met ? AppColors.success : AppColors.warning;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1), 
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(met ? Icons.check_circle_rounded : Icons.bolt_rounded, size: 14, color: color),
          const SizedBox(width: 6),
          Text(met ? 'GOAL MET' : 'ON TRACK', 
            style: AppTextStyles.caption.copyWith(
              color: color, 
              fontWeight: FontWeight.w900, 
              fontSize: 10,
              letterSpacing: 1.0,
            )
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Text(title, 
      style: AppTextStyles.headline3.copyWith(
        letterSpacing: 2.0, 
        fontWeight: FontWeight.w900, 
        color: AppColors.textPrimary,
        fontSize: 18,
      )
    );
  }

  Widget _buildMacroColumn(String label, String value, Color color, double percentage) {
    return Column(
      children: [
        SizedBox(
          width: 80,
          height: 80,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CircularProgressIndicator(
                value: percentage / 100,
                backgroundColor: color.withOpacity(0.1),
                valueColor: AlwaysStoppedAnimation<Color>(color),
                strokeWidth: 8,
                strokeCap: StrokeCap.round,
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('${percentage.toStringAsFixed(0)}%', 
                      style: AppTextStyles.bodyBold.copyWith(fontSize: 16, color: color, fontWeight: FontWeight.w900)),
                    Text('%', style: AppTextStyles.caption.copyWith(fontSize: 8, color: color, fontWeight: FontWeight.w900)),
                  ],
                )
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(value, style: AppTextStyles.headline3.copyWith(fontSize: 18, fontWeight: FontWeight.w900)),
        Text(label, style: AppTextStyles.caption.copyWith(fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.0, color: AppColors.textHint)),
      ],
    );
  }

  Widget _buildMealCard(MealModel meal) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: AppShadows.soft,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.all(20),
          iconColor: AppColors.primary,
          collapsedIconColor: AppColors.textHint,
          leading: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary.withOpacity(0.2), AppColors.primary.withOpacity(0.05)],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              meal.mealType.toLowerCase().contains('breakfast') ? Icons.coffee_rounded : 
              meal.mealType.toLowerCase().contains('lunch') ? Icons.restaurant_rounded : Icons.nights_stay_rounded, 
              color: AppColors.primary, 
              size: 24
            ),
          ),
          title: Text(meal.name.toUpperCase(), 
            style: AppTextStyles.bodyBold.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1.0)),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Row(
              children: [
                Icon(Icons.local_fire_department_rounded, size: 14, color: AppColors.primary.withOpacity(0.7)),
                const SizedBox(width: 4),
                Text('${meal.calories} KCAL', 
                  style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w800, color: AppColors.primary)),
                const SizedBox(width: 12),
                const Text('•', style: TextStyle(color: AppColors.textHint)),
                const SizedBox(width: 12),
                Text(meal.mealType.toUpperCase(), 
                  style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w800, color: AppColors.textHint)),
              ],
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(height: 32),
                  Text('RECIPE INGREDIENTS', 
                    style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w900, letterSpacing: 1.5, color: AppColors.textPrimary)),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: meal.ingredients.map((ing) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceVariant, 
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.add_circle_outline_rounded, size: 12, color: AppColors.textPrimary),
                          const SizedBox(width: 8),
                          Text(ing.toUpperCase(), 
                            style: AppTextStyles.caption.copyWith(fontSize: 10, fontWeight: FontWeight.w900)),
                        ],
                      ),
                    )).toList(),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('MACRO SUMMARY', 
                          style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w900, color: AppColors.textHint)),
                        Text(meal.macrosSummary, 
                          style: AppTextStyles.bodyBold.copyWith(fontSize: 12, color: AppColors.textPrimary)),
                      ],
                    ),
                  ),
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
                  color: AppColors.cardBackground,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  boxShadow: AppShadows.soft,
                ),
                child: CheckboxListTile(
                  value: false,
                  onChanged: (_) {},
                  title: Text(groceries[index].toUpperCase(), 
                    style: AppTextStyles.bodyBold.copyWith(fontWeight: FontWeight.w900, letterSpacing: 0.5)),
                  activeColor: AppColors.primary,
                  checkboxShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  secondary: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: AppColors.background,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.lunch_dining_rounded, color: AppColors.primary, size: 18),
                  ),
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
