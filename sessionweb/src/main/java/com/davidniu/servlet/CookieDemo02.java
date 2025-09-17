package com.davidniu.servlet;

import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import java.io.PrintWriter;

public class CookieDemo02 extends HttpServlet {
    @Override
    protected void doGet(javax.servlet.http.HttpServletRequest req, javax.servlet.http.HttpServletResponse resp) throws javax.servlet.ServletException, java.io.IOException {
        req.setCharacterEncoding("utf-8");
        resp.setCharacterEncoding("utf-8");
        //1.创建Cookie对象
        Cookie cookie = new Cookie("lastLoginTime", System.currentTimeMillis()+"");
        cookie.setMaxAge(0); //设置Cookie存活时间为1天
        //2.发送Cookie
        resp.addCookie(cookie);
        resp.setContentType("text/html;charset=UTF-8");
        PrintWriter out = resp.getWriter(); //响应流
        out.print("Cookie发送成功");


    }


    @Override
    protected void doPost(javax.servlet.http.HttpServletRequest req, javax.servlet.http.HttpServletResponse resp) throws javax.servlet.ServletException, java.io.IOException {
        doGet(req, resp);
    }

}

