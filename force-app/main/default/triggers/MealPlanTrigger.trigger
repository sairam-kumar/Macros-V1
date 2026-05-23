trigger MealPlanTrigger on Customer__c (after insert) {

    if(trigger.isInsert && trigger.IsAfter){
        MealPlanTriggerHandler.generateMealPlan(trigger.new);
    }

}