package com.davidniu.servlet;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import java.io.PrintWriter;

public class CookieDemo01 extends HttpServlet {
    @Override
    protected void doGet(javax.servlet.http.HttpServletRequest req, javax.servlet.http.HttpServletResponse resp) throws javax.servlet.ServletException, java.io.IOException {
        req.setCharacterEncoding("utf-8");
        resp.setCharacterEncoding("utf-8");
        //1.创建Cookie对象
        Cookie cookie = new Cookie("lastLoginTime", System.currentTimeMillis()+"");
        cookie.setMaxAge(24*60*60); //设置Cookie存活时间为1天
        //2.发送Cookie
        resp.addCookie(cookie);
        resp.setContentType("text/html;charset=UTF-8");
        PrintWriter out = resp.getWriter(); //响应流
        out.print("Cookie发送成功");

        Cookie[] cookies = req.getCookies();
        if (cookies != null) {
            out.print("您上次访问的时间是：");
            for (Cookie c : cookies) {
                String name = c.getName();
                if (name.equals("lastLoginTime")) {
                    long lastLoginTime = Long.parseLong(c.getValue());
                    out.write(new java.util.Date(lastLoginTime).toLocaleString() + "<br/>");
                    continue;
                }


            }
        } else {
            out.write("这是您第一次访问本站！No cookies found<br/>");
        }
    }


    @Override
    protected void doPost(javax.servlet.http.HttpServletRequest req, javax.servlet.http.HttpServletResponse resp) throws javax.servlet.ServletException, java.io.IOException {
        doGet(req, resp);
    }

}

