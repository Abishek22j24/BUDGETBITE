import 'package:budgetbite/models/food_budget.dart';
import 'package:budgetbite/services/food_cost_ratio_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const service = FoodCostRatioService();

  test('calculates food spending as a percentage of income', () {
    const budget = FoodBudget(monthlyIncome: 5000, foodSpending: 850);

    expect(service.calculate(budget), 17);
  });

  test('returns zero when there is no food spending', () {
    const budget = FoodBudget(monthlyIncome: 5000, foodSpending: 0);

    expect(service.calculate(budget), 0);
  });
}
