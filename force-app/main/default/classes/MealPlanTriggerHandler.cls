public with sharing class MealPlanTriggerHandler {
    public static void generateMealPlan(List<Customer__c> customers) {
        List<Meal_plan__c> plansToInsert = new List<Meal_plan__c>();
        
        for (Customer__c cust: Customers){
            plansToInsert.add(new Meal_plan__c(
                Customer__c = cust.Id,
                Program_Type__c = cust.Goal__c,
                Start_Date__c = date.today(),
                End_Date__c = date.today().addDays(6),
                Status__c= 'Active',
                Scheduled_Time__c = datetime.now().addHours(24)
            
            ));
            
        }
        
        if(!plansToInsert.isEmpty()){
            insert plansToInsert;
            
        }
        
        





    }
}