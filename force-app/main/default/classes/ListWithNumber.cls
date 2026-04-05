/*Exercise 1.2 - List with Numbers (No Loops)
Your Task:
Write an Apex code that:

Creates a List of integers and manually add numbers 1, 5, 10, 3, 8
Calculate sum by accessing each element individually
Find max and min by comparing elements using Math.max() and Math.min()
Remove specific numbers (remove 10 and 8 from the list)
Print the final list*/

public class ListWithNumber {
    Public Static void Lisrpract1(){
        List<Integer> intlist = new List<Integer>();
        intlist.add(1);
        intlist.add(5);
        intlist.add(10);
        intlist.add(3);
        intlist.add(8);
        System.debug('first list' + intlist);
        integer sum =intlist.get(0)+intlist.get(1)+intlist.get(2)+intlist.get(3)+intlist.get(4);
        System.debug('sum of intlist is' + sum);
        Integer max = Math.max(intlist[2], intlist[4]);
        integer min =Math.min(intlist[2], intlist[4]);
        System.debug('MAX of intlist is' + max);
        System.debug('MIN of intlist is' + min);
        intlist.remove(2);
        intlist.remove(intlist.size()-1);
        
        System.debug('final list' + intlist);
        
    }
    
}