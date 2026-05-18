trigger DeliveryOrderTrigger on Delivery_Order__c (before insert, before update) {

    if(trigger.isBefore)
    {
        DeliveryOrderTriggerHandler.setDeliveryCharge(trigger.new);
    }

}