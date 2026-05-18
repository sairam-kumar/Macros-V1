public with sharing class DeliveryOrderTriggerHandler {
    public static void setDeliveryCharge(List<Delivery_Order__c> Orders) {

        for (Delivery_Order__c ord: Orders){
            if(ord.Delivery_Type__c=='HOME'){
                ord.Charge__c=50;

            }
            else if(ord.Delivery_type__c=='GYM'){

                ord.Charge__c=0;
            }
        }

    }
}