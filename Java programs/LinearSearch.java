import java.util.*;
public class LinearSearch {
    public static void main(String[] args){
        int[] arr = {6,4,4,3,2,2};
        int target=4;
        boolean isFound=false;
        LinkedHashMap<Integer,List<Integer>> map = new LinkedHashMap<>(); 
        for(int i=0;i<arr.length;i++){
            
                System.out.println("target found at index "+i);
                isFound=true;
                if(!map.containsKey(arr[i])){
                    map.put(arr[i],new ArrayList<>());
                }
                map.get(arr[i]).add(i);
            
        }
        System.out.println(map);
        if(!isFound){
            System.out.println("Target not found");
        }
        
    }


}
