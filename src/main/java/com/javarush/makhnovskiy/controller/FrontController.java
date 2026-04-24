package com.javarush.makhnovskiy.controller;

import com.javarush.makhnovskiy.service.GameService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet({"", "/", "/quest"})
public class FrontController extends HttpServlet {

    private final GameService gameService = new GameService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("index.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            HttpSession session = req.getSession();
            String question = req.getParameter("question");

            if (question == null) {
                session.setAttribute("name", req.getParameter("name"));
                session.setAttribute("question", 1);
                session.setAttribute("numberOfGames", 0);
            } else {
                if (req.getParameter("question").equals("")) {
                    session.setAttribute("question", 1);
                    gameService.setNumberOfGames(session);
                }
                String answer = req.getParameter("answer");
                gameService.checkAnswer(question, answer, session);
            }
            req.getRequestDispatcher("/WEB-INF/quest.jsp").forward(req, resp);
        } catch (RuntimeException | ServletException e) {
            req.getSession().setAttribute("errorMessage", e.getMessage());
            resp.sendRedirect(req.getRequestURI());
        }
    }

}
