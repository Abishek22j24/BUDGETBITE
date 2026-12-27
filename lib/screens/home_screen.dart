import 'package:material_ui/material_ui.dart';

import '../models/food_budget.dart';
import '../services/food_cost_ratio_service.dart';
import '../theme/app_theme.dart';
import '../widgets/amount_input_field.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _incomeController = TextEditingController();
  final _foodSpendingController = TextEditingController();
  final _ratioService = const FoodCostRatioService();

  double? _foodCostRatio;

  @override
  void dispose() {
    _incomeController.dispose();
    _foodSpendingController.dispose();
    super.dispose();
  }

  String? _validateIncome(String? value) {
    final amount = double.tryParse(value?.trim() ?? '');
    if (amount == null || !amount.isFinite) {
      return 'Enter a valid monthly income.';
    }
    if (amount <= 0) {
      return 'Income must be greater than zero.';
    }
    return null;
  }

  String? _validateFoodSpending(String? value) {
    final amount = double.tryParse(value?.trim() ?? '');
    if (amount == null || !amount.isFinite) {
      return 'Enter a valid food spending amount.';
    }
    if (amount < 0) {
      return 'Food spending cannot be negative.';
    }
    return null;
  }

  void _calculateRatio() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final budget = FoodBudget(
      monthlyIncome: double.parse(_incomeController.text.trim()),
      foodSpending: double.parse(_foodSpendingController.text.trim()),
    );

    setState(() {
      _foodCostRatio = _ratioService.calculate(budget);
    });
    FocusScope.of(context).unfocus();
  }

  void _clearForm() {
    _formKey.currentState?.reset();
    _incomeController.clear();
    _foodSpendingController.clear();
    setState(() {
      _foodCostRatio = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: AppSpacing.large,
        title: Row(
          children: [
            Icon(Icons.restaurant_rounded, color: colors.primary),
            const SizedBox(width: AppSpacing.small + AppSpacing.xSmall),
            const Text(
              'BUDGETBITE',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.large,
                AppSpacing.medium,
                AppSpacing.large,
                AppSpacing.xLarge,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'A clearer view of your food budget.',
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: AppSpacing.small),
                  Text(
                    'See how much of your monthly income goes toward '
                    'groceries and dining.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xLarge),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.medium),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'Monthly amounts',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: AppSpacing.medium),
                            AmountInputField(
                              controller: _incomeController,
                              label: 'Household monthly income',
                              hint: 'e.g. 5000',
                              icon: Icons.account_balance_wallet_outlined,
                              validator: _validateIncome,
                            ),
                            const SizedBox(height: AppSpacing.medium),
                            AmountInputField(
                              controller: _foodSpendingController,
                              label: 'Monthly food spending',
                              hint: 'e.g. 850',
                              icon: Icons.shopping_basket_outlined,
                              validator: _validateFoodSpending,
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) => _calculateRatio(),
                            ),
                            const SizedBox(height: AppSpacing.small),
                            Text(
                              'Use the same currency for both amounts.',
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(color: colors.onSurfaceVariant),
                            ),
                            const SizedBox(height: AppSpacing.medium),
                            FilledButton.icon(
                              onPressed: _calculateRatio,
                              icon: const Icon(Icons.calculate_outlined),
                              label: const Text('Calculate my ratio'),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.medium),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    child: _foodCostRatio == null
                        ? _EmptyResultCard(key: const ValueKey('empty'))
                        : _RatioResultCard(
                            key: ValueKey(_foodCostRatio),
                            ratio: _foodCostRatio!,
                          ),
                  ),
                  const SizedBox(height: AppSpacing.medium),
                  Center(
                    child: TextButton.icon(
                      onPressed: _clearForm,
                      icon: const Icon(Icons.refresh_rounded, size: 18),
                      label: const Text('Clear amounts'),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.small),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.lock_outline_rounded,
                        size: 16,
                        color: colors.onSurfaceVariant,
                      ),
                      const SizedBox(width: AppSpacing.xSmall + 2),
                      Text(
                        'Your numbers stay on this device.',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EmptyResultCard extends StatelessWidget {
  const _EmptyResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.medium,
        vertical: AppSpacing.large,
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.outlineVariant),
        borderRadius: BorderRadius.circular(AppRadii.card),
      ),
      child: Column(
        children: [
          Icon(
            Icons.pie_chart_outline_rounded,
            size: 32,
            color: colors.primary,
          ),
          const SizedBox(height: AppSpacing.small),
          Text(
            'Your food cost ratio',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.xSmall),
          Text(
            'Enter your amounts to see your monthly ratio.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class _RatioResultCard extends StatelessWidget {
  const _RatioResultCard({required this.ratio, super.key});

  final double ratio;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.large),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(AppRadii.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'FOOD COST RATIO',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: colors.onPrimaryContainer,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: AppSpacing.small),
          Text(
            '${ratio.toStringAsFixed(1)}%',
            key: const ValueKey('ratio-value'),
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
              color: colors.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: AppSpacing.xSmall),
          Text(
            'of your monthly income goes to food.',
            style: Theme.of(context).textTheme.bodyLarge
                ?.copyWith(color: colors.onPrimaryContainer),
          ),
        ],
      ),
    );
  }
}
