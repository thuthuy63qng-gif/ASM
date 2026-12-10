package com.poly.filter;

import com.poly.util.XJpa;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;

/**
 * Đóng EntityManagerFactory khi Tomcat tắt hoặc redeploy ứng dụng.
 */
@WebListener
public class AppLifecycleListener implements ServletContextListener {

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        XJpa.shutdown();
    }
}
