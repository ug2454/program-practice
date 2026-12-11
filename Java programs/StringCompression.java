public class StringCompression{
    public static void main(String[] args){
        String text = "aaaabbbccd";
        int count=1;
        StringBuilder sb = new StringBuilder();
        for(int i=0;i<text.length()-1;i++){
            ch=text.charAt(i);
            if(text.charAt(i)==text.charAt(i+1)){
                count++;

            }else{
                sb.append(text.charAt(i)+""+count);
                count=1;
            }
            
        }
        sb.append(text.charAt(text.length() - 1)).append(count);
        System.out.print(sb);
    }
}