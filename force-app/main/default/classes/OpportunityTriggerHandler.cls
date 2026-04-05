public class OpportunityTriggerHandler {
    Public static void closedOpp(list<Opportunity> oppList ,Map<Id,Opportunity> oppOldMap){
        Map<ID,Decimal> accRevnew = new Map<ID,Decimal>();
        
        for(Opportunity opp : oppList){
            if(oppOldMap == null && opp.StageName=='Closed Won' && opp.AccountId != null
              || oppOldMap != null && opp.StageName != oppOldMap.get(opp.id).StageName && opp.StageName == 'Closed Won' && opp.AccountId != null){
                accRevnew.Put(opp.AccountId , opp.Amount);
                 
              }}
         
         List<Account> accList1=new List<Account>();
            if(!accRevnew.isEmpty()){
                 for(Account acc:[Select id,Active__c,AnnualRevenue from Account where ID IN :accRevnew.keySet() ]){
                    Acc.Active__c ='Yes';
                   acc.AnnualRevenue=accRevnew.get(Acc.ID);
                    accList1.add(acc);
                }
                
            }
        	update accList1;
            }            
           
           
               
            
          
                
          /*  List<Account> accList = New List<Account>();
            for(Id accid : accSet){
               accList.add(new account(
               ID=accid,
               AnnualRevenue = AccRevnew.get(accid),Active__C ='Yes')) ;
                
            }
            Update accList;*/
                
            
            
        
    
    public static void oppDelete(List<Opportunity> oppList){
        for(Opportunity opp:oppList){
            if(opp.StageName == 'Closed Won'){
                opp.addError('Closed won opportunities cannot be deleted');
            }
            
        }
        
    }

}