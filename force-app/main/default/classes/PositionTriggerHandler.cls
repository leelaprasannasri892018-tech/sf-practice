public class PositionTriggerHandler {
    public Static void updatePos(List<Position__c> posList){
        for(Position__c pos:posList){
            if(pos.Max_Pay__c== Null && pos.Min_Pay__c==Null && pos.Open_Date__c==null && pos.Status__c =='New Position'){
                pos.Max_Pay__c=10000;
                pos.Min_Pay__c=5000;
                pos.Open_Date__c=system.today();
            }
                
        }
    }
    public Static void createTask(List<Position__c> posList){
        List<Task> taskList=new List<Task>();
        for(position__c pos:posList){
            if(pos.Status__c !=Null && pos.Status__c =='New Position'){
                Task tas=new Task();
                Tas.Subject='Email';
                tas.WhatId=pos.ID;
                taskList.add(tas);
            }
        }
        if(!taskList.isEmpty()){
            insert taskList;}
    }

}