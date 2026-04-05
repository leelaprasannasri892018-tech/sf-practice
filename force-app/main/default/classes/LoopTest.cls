public class LoopTest {
    
    public static void printNumber(Integer n){
        
        for(integer i =1 ; i<=n ; i++ ){
            system.debug(i);
            
        }
        
    }
    public static void loopName(){
        List<String> str = new List<String>{'leela','kiran','prasanna','kumar','sri'};
            if(str.size() >0){
                for(string name : str){
                    System.debug(name + '- Welcome');
                    
                }
    }

}
    public static void Hightest(){
        list<integer> int1= new list<integer>{5,12,8,20,3,15};
        if(int1.size()>0){
            for(integer ini:int1){
                if(ini >=10){
                    system.debug(ini);
                }
            }
            
            
            
            
        }
    }
    public static void multiplication(Integer n){
        for(integer i =1 ;i<=3;  i++){
            for(integer j=1 ;  j<=n; j++){
                 
            	 system.debug(i + 'x' + j + '=' + i * j);
        }
        }
    }
    public static void listOfAccount(){
        List<Account> acc= new List<Account>();
        acc=[SELECT id ,Name from Account LIMIT 5];
        if(acc.size()>0){
            for(Account accList : acc){
                system.debug(acclist);
            }
        }
    }
}