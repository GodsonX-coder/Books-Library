package controllers;

import models.BookDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/deleteBook")
public class DeleteBookServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;
	private BookDAO bookDAO;

    @Override
    public void init() {
        bookDAO = new BookDAO(); // Initialize the BookDAO object
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String bookId = request.getParameter("id");  // Get the book ID from the URL parameter
        if (bookId != null && !bookId.isEmpty()) {
            try {
                int id = Integer.parseInt(bookId);  // Parse the book ID to an integer
                bookDAO.deleteBook(id);  // Call the deleteBook method from BookDAO

                // Redirect back to the book list page after deletion
                response.sendRedirect(request.getContextPath() + "/booklist");
            } catch (NumberFormatException e) {
                // If the ID is invalid, display an error message
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid book ID");
            }
        } else {
            // If no ID is provided, display an error message
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Book ID is required");
        }
    }
}
