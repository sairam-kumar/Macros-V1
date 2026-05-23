public class MealPlanTriggerHandler {

    public static void generateMealPlan(List<Customer__c> customers) {

        List<Meal_Plan__c> plansToInsert = new List<Meal_Plan__c>();

        for(Customer__c cust : customers) {
            plansToInsert.add(new Meal_Plan__c(
                Customer__c       = cust.Id,
                Program_Type__c   = cust.Goal__c,
                Start_Date__c     = Date.today(),
                End_Date__c       = Date.today().addDays(6),
                Status__c         = 'Active',
                Scheduled_Time__c = DateTime.now().addHours(24)
            ));
        }

        if(!plansToInsert.isEmpty()) {
            insert plansToInsert;
        }
    }
}