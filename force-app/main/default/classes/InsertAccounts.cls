public class InsertAccounts {
    public static void insert100Accounts(){
        List<Account> accList = new list<Account>();
        for(Integer i=1; i<=100; i++){
            Account acc= new Account();
            acc.name = 'Test Dml Test' +i;
            accList.add(acc);
        }
        insert accList;
        
    }
    public static void UpdateRating(){
        List<Account> accList1= new List<Account>();
        accList1=[Select Id, name from account where Rating='Hot'];
        if(!accList1.isEmpty()){
            for(Account acc : accList1){
                acc.Rating='Cold';
            }
        }
        update accList1;
    }

}