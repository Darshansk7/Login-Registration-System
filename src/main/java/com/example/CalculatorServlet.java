package com.example;

import java.io.IOException;
import java.net.URLEncoder;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/CalculatorServlet")
public class CalculatorServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String number1Str = request.getParameter("number1");
        String number2Str = request.getParameter("number2");
        String operation = request.getParameter("operation");
        String resultStr = "";

        try {
            double num1 = Double.parseDouble(number1Str);
            double num2 = Double.parseDouble(number2Str);

            if (operation.equals("add")) {
                resultStr = String.valueOf(num1 + num2);
            } else if (operation.equals("subtract")) {
                resultStr = String.valueOf(num1 - num2);
            } else if (operation.equals("multiply")) {
                resultStr = String.valueOf(num1 * num2);
            } else if (operation.equals("divide")) {
                if (num2 != 0) {
                    resultStr = String.valueOf(num1 / num2);
                } else {
                    resultStr = "Error: Division by zero";
                }
            } else {
                resultStr = "Error: Invalid operation";
            }
        } catch (NumberFormatException e) {
            resultStr = "Error: Invalid number format";
        }

        // Encode the result for URL redirection
        String encodedResult = URLEncoder.encode(resultStr, "UTF-8");
        response.sendRedirect("welcome.jsp?result=" + encodedResult);
    }
}
