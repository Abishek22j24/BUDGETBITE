import '../models/food_budget.dart';

class FoodCostRatioService {
  const FoodCostRatioService();

  double calculate(FoodBudget budget) {
    return budget.foodSpending / budget.monthlyIncome * 100;
  }
}
