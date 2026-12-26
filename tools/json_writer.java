import java.io.BufferedWriter;
import java.io.FileWriter;
import java.util.*;


public class json_writer {


public static void main(String[] args){
    Scanner sc = new Scanner(System.in);
    System.out.println("Welcome to the JSON Writer!\n_____________");
    System.out.println("Would you like to add to JSONS.txt?");
    String cont = sc.nextLine();
    String name;
    String id;
    String type;
    List<String> seasons = new ArrayList<>();
    List<String> locations = new ArrayList<>();
    String Loop = "y";
    String input;

    while(!cont.equalsIgnoreCase("n")){
        seasons.clear();
        locations.clear();
        System.out.println("Please enter item name: ");
        name = '"'+sc.nextLine()+'"';

        System.out.println("Please enter ID: ");
        id = '"'+sc.nextLine()+'"';

        System.out.println("Please enter Item Type");
        type = '"'+sc.nextLine()+'"';
        
        System.out.println("Please enter all seasons the item can be found. (enter 'd' when finished): ");
        while(true){
            input = sc.nextLine();
            if(input.equalsIgnoreCase("d")){
                break;}
            else{
                seasons.add('"'+input+'"');
                System.out.println(input+" Added. Enter next item or enter 'd' to move on");
            }
        }

        System.out.println("Please enter all locations the item can be found. (enter 'd' when finished): ");
        while(true){
            input = sc.nextLine();
            if(input.equalsIgnoreCase("d")){
                break;}
            else{
                locations.add('"'+input+'"');
                System.out.println(input+" Added. Enter next item or enter 'd' to move on");
            }
        }
        String result = ("{   \"id\": "+id + ",\r\n"+ //
                        "    \"name\": "+name+",\r\n" + //
                        "    \"type\": "+type+",\r\n" + //
                        "\r\n" + //
                        "    \"obtain\": {\r\n" + //
                        "        \"seasons\": "+seasons+ ",\r\n" + //
                        "        \"locations\": "+locations+"\r\n" + //
                        "    }\n},");
        System.out.println(result);
        System.out.println("Is this correct? (Y/N)");
        if(sc.nextLine().equalsIgnoreCase("y")){
            try (BufferedWriter bw = new BufferedWriter(new FileWriter("jsons.txt",true))){
                bw.write(result);
                bw.newLine();
                }
            catch (Exception e){
                System.out.println(e);
            }
        }
        result="";
        System.out.println("Continue?(Y/N)");
        cont = sc.nextLine();
    }
    }
}
