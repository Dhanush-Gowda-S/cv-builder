package com.cvbuilder.listener;

import com.cvbuilder.util.DatabaseConnectionPool;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

@WebListener
public class AppContextListener implements ServletContextListener {
    
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        // Initialization code when application starts
        System.out.println("Application started. Database connection pool initialized.");
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        // Cleanup code when application stops
        DatabaseConnectionPool.closePool();
        System.out.println("Application stopped. Database connection pool closed.");
    }
}