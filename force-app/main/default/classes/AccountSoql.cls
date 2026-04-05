public class AccountSoql {
    Public static void secnario4(){
        List<Account> accList2=new List<Account>();
        accList2=[Select id,name,Total_Contacts__c,(Select id FROM Contacts ) from account where CreatedDate=Last_Year];
        if(!accList2.isEmpty()){
            for(Account acc:accList2){
                acc.Total_Contacts__c =acc.contacts.Size();
            }
        }
        update accList2;
    }
    public static void secnario3(){
        List<Opportunity> oppList=new List<opportunity>();
        oppList=[Select Id, Name,StageName from opportunity where CreatedDate = Last_YEAR];
        if(!oppList.isEmpty()){
            for(opportunity opp:oppList){
                if(opp.StageName=='Closed Won'){
                    opp.Description='Opportunity is closed won';
                }
                else if (opp.StageName=='Closed Lost'){
                    opp.Description='Opportunity is closed lost';
                }
                else{
                    opp.Description='Opportunit is open';
                }
                
            }
            Update oppList;
            
        }
        
    }
    Public static void Secnario2(){
        //this will calculate sum of all opportuintes under a account ammount and will show
        List<Account> accList1=[SELECT ID,name, (SELECT ID,amount from opportunities) from Account where phone !=null];
        if(!accList1.isEmpty()){
            for(Account acc:accList1){
                Decimal total= 0;
                for(opportunity opp :acc.opportunities){
                    if(opp.amount!=null){
                        total = total+opp.Amount;
                        
                    }
                    
                }
                System.debug(acc.Name + ' has ' + total + 'worth of OPPs');
            }
        }
    }
    public static void accountNumberOfcontact(){
        List<Account> accList =[Select Id, name ,(select id,LastName from contacts)from account where phone != null ];
        if(!accList.isempty()){
            for(Account acc:accList){
                System.debug(acc.Name + ' has ' + acc.contacts.size() + 'of contacts');
            }
            
    }

}
}