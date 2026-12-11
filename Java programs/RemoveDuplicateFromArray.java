import java.util.*;
public class RemoveDuplicateFromArray{
    public static void main(String[] args){
        int pointer =0;
        int[] arr={1,1,2,2,3,4,4};

        int[] uniqueNumbers = Arrays.stream(arr).distinct().toArray();
        System.out.println(Arrays.toString(uniqueNumbers));
    }
}
