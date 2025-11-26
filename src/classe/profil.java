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
public class profil {
    
    public static void enregistrer(String gp,
            String che,
            String chp,String chi
            ,String chu,String chpwd)
    {
        try {
            con=connectionbd.seconnecter(); st=con.createStatement();
            st.executeUpdate("Insert into profil(groupe,cheleve,chprofil,chinscription,chutilisateur,chpassword)"
                    + "values('"+gp+"','"+che+"','"+chp+"','"+chi+"','"+chu+"','"+chpwd+"')");
            con.close();
            st.close();
        } 
        catch (ClassNotFoundException | SQLException ex) {
            Logger.getLogger(profil.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
    
    public static void enregistreruser(String id,
            String profil,
            String pwd,String user
            )
    {
        try {
            con=connectionbd.seconnecter(); st=con.createStatement();
            st.executeUpdate("Insert into utilisateur(identifiant,profil,password,utilisateur)"
                    + "values('"+id+"','"+profil+"','"+pwd+"','"+user+"')");
            con.close();
            st.close();
        } 
        catch (ClassNotFoundException | SQLException ex) {
            Logger.getLogger(profil.class.getName()).log(Level.SEVERE, null, ex);
        }
    }
    
    
    
     
    
}
