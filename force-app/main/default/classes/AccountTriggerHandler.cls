public class AccountTriggerHandler {
        Public static void prevetnAccountDeletion(List<Account> accList, Map<id,Account> accOldMap){
            
            set<id> accSet=new set<id>();
            for(account acc:accList){
                accset.add(acc.Id);
            }
            
           
           for(Account acc1: [Select id ,(Select ID ,AccountId from Opportunities)from account where ID IN:accSet]){
                    if(acc1.opportunities.size()==1){
                        Account oldAccount=accOldMap.get(acc1.ID);
                      		oldAccount.addError('you canot delete this account it has only one Opportunity');
                }  
                }
            
            
        }
        /*Public static void deleteAccount(List<Account> acclist){
            Profile P=[Select ID from Profile Where Name ='System Adminstrator'];
            for(Account acc:accList){
                if(UserInfo.getProfileId() != P.Id || acc.Active__c =='Yes'){
                    String CustomLabel=System.Label.PreventAccountDeletion;
                    acc.addError(CustomLabel);
                }
            }
            
            
        }*/
        Public static void updateDes(List<Account> accList, Map<Id,Account> accOldMap){
            List<Contact> conList=new List<Contact>();
            Map<id,account> accMap=new Map<Id,Account>();
            for(Account acc: accList){
                if(acc.Phone != accOldMap.get(acc.id).Phone){
                   // acc.Description= 'phone has new and old values Old  : ' + accOldMap.get(acc.id).Phone + ' NewPhone  : ' + acc.Phone;
                   accMap.put(acc.Id,acc);
                }
                for(Contact con:[Select Id,Phone ,AccountId from Contact Where AccountId IN : accMap.keySet()]){
                    con.phone=accMap.get(con.AccountId).Phone;
                    conList.add(con);
                }
                
                if(accOldMap.get(acc.ID).Industry != null && accOldMap.get(acc.ID).Industry=='Media'){
                    acc.Rating='Hot';
                }
            }
            
            
        }
        Public static void CreateOpp(List<Account> accList){
            List<Opportunity> oppList = new List<Opportunity>();
            for(Account acc:accList){
                Opportunity opp=new opportunity();
                opp.AccountID=acc.Id;
                opp.Name='New Oppo';
                opp.StageName='Closed Won';
                opp.CloseDate=System.today();
                oppList.add(opp);
            }
            Insert oppList;
        }
        public static void updateDesc(List<Account> accList){
            for(Account acc: accList){
                acc.Description='Account is now Created via Account Trigger';
                if(acc.Industry != null && acc.Industry == 'Media'){
                    acc.Rating='Hot';
                }
            }
            
        }
        
    }