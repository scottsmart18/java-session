package com.davidniu.servlet;

import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpSession;

public class SessionDemo01 extends HttpServlet {
    @Override
    protected void doGet(javax.servlet.http.HttpServletRequest req, javax.servlet.http.HttpServletResponse resp) throws javax.servlet.ServletException, java.io.IOException {
        req.setCharacterEncoding("utf-8");
        resp.setCharacterEncoding("utf-8");
        resp.setContentType("text/html;charset=utf-8");

        //1.获取Session
        HttpSession session = req.getSession();
        //2.存储数据
        session.setAttribute("name", "牛力");
        //3.获取数据
        Object name = session.getAttribute("name");
        System.out.println("name = " + name);
        String id = session.getId();
        if(session.isNew()) {
            resp.getWriter().write("session 创建成功！SessionId= " + id);
        } else {
            resp.getWriter().write("session 已经存在！SessionId= " + id);
        }

        //4.删除数据
        //session.removeAttribute("name");
        //5.销毁Session
        //session.invalidate();
        //6.获取Session的ID
        //String id = session.getId();
        //System.out.println("Session ID = " + id);
        //7.设置Session的存活时间(单位:秒)
        //session.setMaxInactiveInterval(60);
    }
    @Override
    protected void doPost(javax.servlet.http.HttpServletRequest req, javax.servlet.http.HttpServletResponse resp) throws javax.servlet.ServletException, java.io.IOException {
        doGet(req, resp);
    }
}
