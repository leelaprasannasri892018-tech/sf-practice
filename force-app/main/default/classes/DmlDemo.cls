public class DmlDemo {
    public static void deletedemo(){
        list<Account> accList=[Select id, name from account where name Like '%Test%'];
        if(accList.size()>0){
            delete acclist;
        }
    }
    public static void unDeletedemo(){
        list<Account> accList=[Select id, name from account where name Like '%Test%' ALL ROWS];
        if(accList.size()>0){
            undelete acclist;
        }
    }
    public static void insertDml(){
        List<Account> accList=new list<Account>();
        List<Contact> conList =new List<Contact>();
        Account acc =  new Account();
        acc.Name='InsertAccount2';
        acc.Active__c ='YES';
        accList.add(acc);
        
        Account acc1= new Account();
        acc1.Name ='InsertAccoun4';
        acc1.Active__c='YES';
        accList.add(acc1);
    
        insert accList;
        Contact con =New contact();
        con.FirstName=acc.Name;
        con.LastName=acc.Name;
        con.AccountId=acc.id;
        
        conList.add(con);
        
        Contact con1= new contact();
        con1.FirstName = acc1.Name;
        con1.LastName=acc1.name;
        con1.AccountId=acc1.id;
        
        conList.add(con1);
        
        insert conList;
    }   
        
        
        public static void updateDemo(){
            List<account> accList =[SELECT Id, NAME FROM ACCOUNT where Rating ='Hot'];
            for(Account acc :accList){
                acc.Industry= 'Energy';
            }
            for(Integer i=1; i<=5;i++){
                Account acc=new account();
                acc.Name='Upsert Test' + i;
                accList.add(acc);
            }
            if(!accList.isEmpty()){
                upsert accList;
            }
        }
        
        
        
        
    }