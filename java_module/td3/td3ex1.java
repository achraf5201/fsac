package td3;

import java.util.*;

import file_imports.main;

import java.time.*;
import java.time.format.DateTimeFormatter;

class Date {
    int heure;
    String date;

    public Date(int heure, String date) {
        this.heure = heure;
        this.date = date;
    }
}

class Passager {
    String nom;
    String prenom;
    String date_de_naissance;
}

class Agence {
    ArrayList<main> vols = new ArrayList<>();
    ArrayList<Reservation> reservations = new ArrayList<>();
    ArrayList<Passager> passagers = new ArrayList<>();
}

class Reservation {
    main vol;
    Passager passager;
    boolean estConfirmee;
}

class Escale {
    String aeroport;
    Date heureDepart;
    Date heureArrivee;
}

class Vol {
    String compagnie;
    String aeroportDepart;
    String aeroportArrivee;
    Date dateDepart;
    Date dateArrivee;
    boolean estOuvert;
    ArrayList<Escale> escales = new ArrayList<>();

    public Vol(String compagnie, String aeroportDepart, String aeroportArrivee, Date dateDepart, Date dateArrivee) {
        this.compagnie = compagnie;
        this.aeroportDepart = aeroportDepart;
        this.aeroportArrivee = aeroportArrivee;
        this.dateDepart = dateDepart;
        this.dateArrivee = dateArrivee;
    }

    public void ajouterEscale(Escale escale) {
        escales.add(escale);
    }

    public void supprimerEscale(Escale escale) {
        escales.remove(escale);
    }

    public double getDuree() {
        LocalDateTime startTime = LocalDate.parse(dateDepart.date)
                .atTime(LocalTime.of(dateDepart.heure, 0));

        LocalDateTime endTime = LocalDate.parse(dateArrivee.date)
                .atTime(LocalTime.of(dateArrivee.heure, 0));

        return Duration.between(startTime, endTime).toMinutes() / 60.0;
    }

    public void getNombrePlacesLibres() {

    }

}

public class td3ex1 {
    public static void main(String[] args) {
        main vol = new main("air", "casa", "rabat", new Date(7, "2026-11-21"), new Date(8, "2026-11-21"));
        double dur = vol.getDuree();
        System.out.println(dur);
    }
}
