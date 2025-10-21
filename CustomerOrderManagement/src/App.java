import business.UserController;
import core.Database;
import core.Helper;
import entity.User;
import view.DashboardUI;
import view.LoginUI;

import java.sql.Connection;

public class App {
    public static void main(String[] args) {
        Connection connect1 = Database.getInstance();
        Connection connect2 = Database.getInstance();

        Helper.setTheme();
        LoginUI login = new LoginUI();
        /*
        UserController userController = new UserController();
        User user = userController.findByLogin("user@hotmail.com","123");
        DashboardUI dashboardUI = new DashboardUI(user);
        */
    }
}
