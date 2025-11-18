package controllers;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import models.BookDAO;
import models.Book;

@WebServlet("/addBook")
public class AddBookServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private BookDAO bookDAO;

    @Override
    public void init() throws ServletException {
        bookDAO = new BookDAO(); // Ensure BookDAO is properly configured
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            // Get form parameters
            String title = request.getParameter("title");
            String author = request.getParameter("author");
            String date = request.getParameter("date");
            String genres = request.getParameter("genres");
            String characters = request.getParameter("characters");
            String synopsis = request.getParameter("synopsis");

            // Validate inputs
            if (title == null || title.trim().isEmpty() || author == null || author.trim().isEmpty()) {
                request.setAttribute("errorMessage", "Title and Author are required fields");
                request.getRequestDispatcher("/view/addBook.jsp").forward(request, response);
                return;
            }

            // Create a new Book object
            Book newBook = new Book();
            newBook.setTitle(title);
            newBook.setAuthor(author);
            newBook.setDate(date);
            newBook.setGenres(genres);
            newBook.setCharacters(characters);
            newBook.setSynopsis(synopsis);

            // Insert the book into the database
            bookDAO.addBook(newBook);

            // Redirect to book list after successful insert
            response.sendRedirect(request.getContextPath() + "/booklist");

        } catch (Exception e) {
            e.printStackTrace(); // Log error
            request.setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("/view/addBook.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/view/addBook.jsp").forward(request, response);
    }
}
