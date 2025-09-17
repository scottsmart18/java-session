package com.davidniu.servlet;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;

public class HelloServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        //ServletOutputStream outputStream =
//        resp.getOutputStream();
        ServletContext context = this.getServletContext();
        String username = "David 牛力";
        context.setAttribute("username", username);

        resp.setContentType("text/html;charset=UTF-8");
        PrintWriter writer = resp.getWriter(); //响应流
        writer.print("Hello,Servlet0001");
    } @
            Override
    protected void doPost(HttpServletRequest req,
                          HttpServletResponse resp) throws ServletException, IOException {
        doGet(req, resp);
    }
}
