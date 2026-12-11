import java.util.*;
public class MoveZeroesToEnd{
    public static void main(String[] args){
        int insertPos=0;
        int[] arr={1,0,2,0,3,0,4};

        for(int i=0;i<arr.length;i++){
            if(arr[i]!=0){
                arr[insertPos]=arr[i];
                insertPos++;
            }
        }
        System.out.println(Arrays.toString(arr));
        for(int i=insertPos;i<arr.length;i++){
            arr[i]=0;
        }
        System.out.println(Arrays.toString(arr));
    }
}