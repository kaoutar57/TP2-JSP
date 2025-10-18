package com.example.demo1;
import java.io.Serializable;

public class Agence implements Serializable {
    private String nom;
    private String ville;
    private String codePostal;

    public Agence() {}

    public String getNom() { return nom; }
    public void setNom(String nom) { this.nom = nom; }

    public String getVille() { return ville; }
    public void setVille(String ville) { this.ville = ville; }

    public String getCodePostal() { return codePostal; }
    public void setCodePostal(String codePostal) { this.codePostal = codePostal; }
}
