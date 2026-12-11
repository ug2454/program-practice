public class CheckSortedArray{
    public static void main(String[] args){
        int[] arr={-11,2,3,4};
        boolean isSorted=true;
        for(int i=0;i<arr.length-1;i++){
            if(arr[i]>arr[i+1]){
                isSorted=false;
                break;
            }
        }
        if(isSorted){
            System.out.println("array is sorted");
        }
        else{
            System.out.println("array is not sorted");
        }
    }
}

RestAssured response = 
given()
    .baseUri("https://www.example.com")
.when()
    .get("/users/102")
.then()
    .statusCode(200)
    .body("user.id",equalsTo(102));
    .body("user.name",equalsTo("Uday"))
    .body("user.address.city",equalsTo("Noida"))
    .body("user.address.pincode",equalsTo("201301"));

    //if json has array

    .then()
    .body("users[0].id",equalsTo(1))
    .body("users[0].skills[1]",equalsTo("Java"))

    