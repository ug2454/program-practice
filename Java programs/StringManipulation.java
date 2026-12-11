import java.util.*;
import java.lang.*;
public class StringManipulation{
    public static void main(String[] args){
        StringBuffer sb= new StringBuffer();
        String text="my name is uday garg";
        String[] textarr=text.trim().split("\\s+");
        
        for(int i=0;i<textarr.length;i++){
            int rand= (int)(Math.random()*textarr[i].length())+0;
            for(int j=0;j<textarr[i].length();j++){
                if(j==rand){
                    sb.append(Character.toUpperCase(textarr[i].charAt(rand)));
                }
                else{
                    sb.append(textarr[i].charAt(j));
                }
                
            }
            sb.append(" ");
        }
        System.out.println(sb);
    }
}