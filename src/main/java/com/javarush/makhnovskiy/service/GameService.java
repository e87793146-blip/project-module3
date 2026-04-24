package com.javarush.makhnovskiy.service;

import jakarta.servlet.http.HttpSession;

public class GameService {

    public GameService() {
    }

    public void checkAnswer(String question, String answer, HttpSession session) {
        if (question.equals("1") && answer.equals("1")) {
            session.setAttribute("question", 2);
        }  else if (question.equals("1") && answer.equals("2")) {
            session.setAttribute("question", null);
            session.setAttribute("message", "Ты отклонил вызов. Поражение");
        } else if (question.equals("2") && answer.equals("1")) {
            session.setAttribute("question", 3);
        }  else if (question.equals("2") && answer.equals("2")) {
            session.setAttribute("question", null);
            session.setAttribute("message", "Ты не пошел на переговоры. Поражение");
        } else if (question.equals("3") && answer.equals("1")) {
            session.setAttribute("question", null);
            session.setAttribute("message", "Тебя вернули домой. Победа");
        } else if (question.equals("3") && answer.equals("2")) {
            session.setAttribute("question", null);
            session.setAttribute("message", "Твою ложь разоблачили. Поражение");
        }
    }

    public void setNumberOfGames(HttpSession session) {
        Integer numberOfGames = (Integer) session.getAttribute("numberOfGames");
        session.setAttribute("numberOfGames", ++numberOfGames);
    }

}
