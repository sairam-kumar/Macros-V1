public class MealItemController {

    @AuraEnabled(Cacheable=true)
    public Static List<Meal_Item__c> getMealItems (ID mealPlanId) {

        return[
            SELECT Id, Day__c, Meal_Type__c, Food_Name__c,
            Calories__c, Protein__c, Carbs__c, Fat__c, Is_Veg__c
            FROM Meal_Item__c
            WHERE Meal_Plan__c = :mealPlanId
            ORDER BY Day__c, Meal_Type__c

        ];

    }

    @AuraEnabled 

    public Static Void addMealItem (
        Id      mealPlanId,
        String  day,
        String  mealType,
        String  foodName,
        Decimal calories,
        Decimal protein,
        Decimal carbs,
        Decimal fat,
        Boolean isVeg


    ){
        try{
            insert new Meal_Item__c(
                Meal_Plan__c  = mealPlanId,
                Day__c        = day,
                Meal_Type__c  = mealType,
                Food_Name__c  = foodName,
                Calories__c   = calories,
                Protein__c    = protein,
                Carbs__c      = carbs,
                Fat__c        = fat,
                Is_Veg__c     = isVeg
            );

        }
        Catch(Exception e){
            throw new AuraHandledException(e.getMessage());

        }

    }

    @AuraEnabled
    Public Static Void deleteMealItem(Id mealItemId){
        try{
            delete new Meal_Item__c(Id=mealItemId); 
        }
        Catch (Exception e){
            throw new AuraHandledException (e.getMessage());

        }
    }



}