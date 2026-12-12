public class Main {
    public static void main(String[] args) {
        String student1 = "Sameh Ghanem";
        String student2 = "Habiba Zein";
        int total = 0;

        System.out.println("========================================");
        System.out.println("  Operating Systems Project");
        System.out.println("  By: " + student1 + " & " + student2);
        System.out.println("========================================");

        for (int i = 1; i <= 5; i++) {
            total = total + i;
        }

        System.out.println("Sum of 1 to 5 = " + total);
    }
}
