package org.example.listener;

import org.example.util.HibernateUtil;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;

@WebListener
public class HibernateListener implements ServletContextListener {

    private static final String LOG_PREFIX = "[HibernateInit] ";

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        try {
            HibernateUtil.getSessionFactory();
            sce.getServletContext().log(LOG_PREFIX + "Session factory initialized");
        } catch (Exception e) {
            sce.getServletContext().log(LOG_PREFIX + "Initialization failed", e);
            throw new RuntimeException("Database initialization failed", e);
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        try {
            HibernateUtil.close();
            sce.getServletContext().log(LOG_PREFIX + "Session factory closed");
        } catch (Exception e) {
            sce.getServletContext().log(LOG_PREFIX + "Shutdown error", e);
        }
    }
}