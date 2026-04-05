public class CustomDemo {
    
    public static void sqlLimt(){
        List<Demo__c> demoList = [SELECT isActive__c, Name__c from Demo__c];
        for(Demo__c d:demoList){
            System.debug('isActive : ' + d.isActive__c);
            System.debug('Name : ' + d.Name__c);
        }
    }

}