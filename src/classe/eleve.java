/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package classe;

import static gestecole.formmain.*;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import javax.swing.table.DefaultTableModel;

/**
 *
 * @author HP
 */
public class eleve {
    
    public static void enregistrer(String matricule,String nom,String prenom,String genre,String dtnaiss,String lnaiss,String nationalite)
    {
        try {
            con=connectionbd.seconnecter(); st=con.createStatement();
            st.executeUpdate("Insert into eleves(matricule,nom,prenom,genre,daten,lieun,nationalite)values('"+matricule+"','"+nom+"','"+prenom+"','"+genre+"','"+dtnaiss+"','"+lnaiss+"','"+nationalite+"')");
            con.close();
            st.close();
        } 
        catch (ClassNotFoundException | SQLException ex) {
            Logger.getLogger(eleve.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
    
    public static void actualiser(DefaultTableModel tm) {
        tm.setRowCount(0);//pour ne pas dupliquer lorsqu'on actualise
        try {
            con=connectionbd.seconnecter();
            st=con.createStatement();
            rs=st.executeQuery("select * from eleves order by nom, prenom");
            while(rs.next()){
                tm.addRow(new Object[]{
                    rs.getString("matricule"),
                    rs.getString("nom"),
                    rs.getString("prenom"),
                    false
                });
            }
        } catch (ClassNotFoundException | SQLException ex) {
            Logger.getLogger(eleve.class.getName()).log(Level.SEVERE, null, ex);
        }
        
    }
    
    
     public static void inscrire(String annee,String classe,String matricule)
    {
        try {
            con=connectionbd.seconnecter(); st=con.createStatement();
            rs=st.executeQuery("select * from inscription where annee='"+annee+"' and matricule='"+matricule+"'");
            if(!rs.next()){
                
               st.executeUpdate("Insert into inscription(annee,classe,matricule)values('"+annee+"','"+classe+"','"+matricule+"')");
             
            }
            con.close();
            st.close();
        } 
        catch (ClassNotFoundException | SQLException ex) {
            Logger.getLogger(eleve.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
    
}
