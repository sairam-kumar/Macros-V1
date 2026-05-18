trigger MealPlanTrigger on Customer__c (before insert) {

    if(trigger.isInsert && trigger.IsAfter){
        MealPlanTriggerHandler.generateMealPlan(trigger.new);
    }

}