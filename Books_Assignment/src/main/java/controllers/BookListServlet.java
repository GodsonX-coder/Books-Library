package controllers;

import models.Book;
import models.BookDAO;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/booklist")
public class BookListServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private BookDAO bookDAO;

    @Override
    public void init() {
        bookDAO = new BookDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int page = 1;
        int pageSize = 10;
        String query = request.getParameter("search"); // Get search query from form input
        String pageParam = request.getParameter("page");

        // Get current page number from the request, default to 1 if not specified
        if (pageParam != null) {
            try {
                page = Integer.parseInt(pageParam);
            } catch (NumberFormatException e) {
                page = 1;
            }
        }

        try {
            List<Book> books;
            int totalBooks;
            int totalPages;

            // If a search query exists, search for books and apply pagination
            if (query != null && !query.trim().isEmpty()) {
                books = bookDAO.searchBook(query, page, pageSize);  // Paginate search results
                totalBooks = bookDAO.getTotalBooksForSearch(query);  // Get total books for search
                totalPages = (int) Math.ceil((double) totalBooks / pageSize);  // Calculate total pages
            } else {
                // If no search query, show all books with pagination
                totalBooks = bookDAO.getTotalBooks();
                totalPages = (int) Math.ceil((double) totalBooks / pageSize);
                books = bookDAO.getBooks(page, pageSize);  // Get paginated books
            }

            // Set request attributes to be used in the JSP
            request.setAttribute("bookList", books);
            request.setAttribute("totalPages", totalPages);
            request.setAttribute("currentPage", page);
            request.setAttribute("searchQuery", query);  // Retain the search query in form for persistence

            // Forward the request and response to the JSP page
            RequestDispatcher dispatcher = request.getRequestDispatcher("/view/bookList.jsp");
            dispatcher.forward(request, response);

        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error");
        }
    }


}
