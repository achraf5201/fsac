package td2;
class Etudiant{
    String nom;
    int age;
    String etudiantId;
    int totalEtudiants;

    public Etudiant(String nom, int age, String etudiantId, int totalEtudiants){
        this.nom = nom;
        this.age = age;
        this.etudiantId = etudiantId;
        this.totalEtudiants = totalEtudiants;
    }

    public void incrementerTotalEtudiants(){
        totalEtudiants++;
    }
    
    public String getName(){
        return nom;
    }
    
    public int getAge(){
        return age;
    }
    
    public String getEtudiantId(){
        return etudiantId;
    }

    public int getTotalEtudiants(){
        return totalEtudiants;
    }
}

public class td2ex2{
    public static void main(String[] args){
        Etudiant e = new Etudiant("achraf", 20, "bb22", 170);
        System.out.printf("nom: %s\n", e.getName());
        System.out.printf("age: %d\n", e.getAge());
        System.out.printf("id: %s\n", e.getEtudiantId());
        System.out.printf("total etudiants: %d\n", e.getTotalEtudiants());
    }
}