public class ContactTriggerHandler {
    
    Public Static void contactAfterDelete(List<Contact> ConList){
        set<ID> accset= new set<Id>();
       
       for(Contact con:ConList){
           if(con.accountId !=Null){
           accSet.add(con.AccountId);
            
        }
              }
        List<Account> accList= new List<account>();
        for(Account acc :[Select ID, Total_Contacts__c,(Select ID from Contacts) from Account Where ID IN : accSet]){
            acc.Total_Contacts__c=acc.Contacts.Size();
            accList.add(acc);
        }
        Update accList;
        
    }
    public Static void duplicateContact(List<Contact> conList){
        set<String> emailSet=new set<String>();
        for(contact con: conList){
            if(con.Email!=null){
                emailSet.add(con.Email.toLowerCase());
            }
            
        }
        Map<String,Contact> conMap=new Map<String,Contact>();
        for(Contact conLis : [Select ID,Email from Contact where Email IN : emailSet]){
            conMap.put(conLis.Email.toLowerCase() ,conLis);
        }
        for(Contact conEmail : conList){
            if(conEmail.Email != null && conMap.ContainsKey(conEmail.Email)){
                conEmail.addError('Contact Already is existed with the same Email Address');
            }
        }
    }

}