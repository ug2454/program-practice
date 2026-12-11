import java.util.*;
public class ReverseWordSequence{
    public static void main(String[] args){
        String text="I am automation engineer";
        StringBuilder sb = new StringBuilder();
        String[] textArray=text.split("\\s+");
        for(int i=textArray.length-1;i>=0;i--){
            sb.append(textArray[i]);
            if(i!=0){
                sb.append(" ");
            }
        }
        System.out.print(sb);
    }
}