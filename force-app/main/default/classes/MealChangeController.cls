public  class MealChangeController {

    @auraEnabled (cacheable=true)
    public static boolean canChangeMeal(Id mealItemId) {

        try {
            Meal_Item__c item =[SELECT Id,
                       Meal_Plan__r.Scheduled_Time__c,
                       Meal_Plan__r.Status__c
                FROM Meal_Item__c
                WHERE Id = :mealItemId
                LIMIT 1];
        
        if (item.Meal_Plan__r.status__c != 'Active'){
            return false;
        }
        DateTime scheduledTime= item.Meal_Plan__r.Scheduled_Time__c;
        if(scheduledTime ==null) return false;

        return scheduledTime> DateTime.now().addHours(10);
    }
        catch(Exception e) {
            throw new AuraHandledException(
                'Error checking meal window: ' + e.getMessage()
            );
        }

    }


    @AuraEnabled
    Public static void swapMealItem(
        Id      mealItemId,
        String  newFoodName,
        Decimal newCalories,
        Decimal newProtein,
        Decimal newCarbs,
        Decimal newFat

    ) { 
        try{
        if (!canChangeMeal(mealItemId)){
            throw new AuraHandledException(
             'Meal Item cant be changed or updated as the 10 hours window is closed or the meal plan is not Active'
            );
        }

        update new Meal_Item__c(
                Id           = mealItemId,
                Food_Name__c = newFoodName,
                Calories__c  = newCalories,
                Protein__c   = newProtein,
                Carbs__c     = newCarbs,
                Fat__c       = newFat

        );
    }

    catch (AuraHandledException e){
        throw e;

    }
    catch (Exception e){
        throw new AuraHandledException('Error Swapping Meal :' + e.getMessage());
    }
    }
}