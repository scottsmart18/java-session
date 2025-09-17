package com.davidniu.servlet;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import java.io.PrintWriter;
import java.net.URLDecoder;
import java.net.URLEncoder;

public class CookieDemo03 extends HttpServlet {
    @Override
    protected void doGet(javax.servlet.http.HttpServletRequest req, javax.servlet.http.HttpServletResponse resp) throws javax.servlet.ServletException, java.io.IOException {
        req.setCharacterEncoding("utf-8");
        resp.setCharacterEncoding("utf-8");
        //1.创建Cookie对象
        Cookie cookie = new Cookie("name", URLEncoder.encode("牛 力", "utf-8"));

        //2.发送Cookie
        resp.addCookie(cookie);
        resp.setContentType("text/html;charset=UTF-8");
        PrintWriter out = resp.getWriter(); //响应流
        out.print("Cookie发送成功");

        Cookie[] cookies = req.getCookies();
        if (cookies != null) {

            for (Cookie c : cookies) {
                String name = c.getName();
                if (name.equals("name")) {
                    String value = URLDecoder.decode(c.getValue(), "utf-8");
                    out.write("name = " +value+ "<br/>");
                    System.out.println("cookie name = " + name + ", cookie value = " + c.getValue());
                    continue;
                }
                System.out.println("cookie name = " + name + ", cookie value = " + c.getValue());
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

