package controllers;

import com.google.gson.Gson;
import javax.xml.bind.JAXBContext;
import javax.xml.bind.JAXBException;
import javax.xml.bind.Marshaller;

import models.Book;
import models.BookDAO;
import models.BooksWrapper;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.util.*;

@WebServlet("/Bookapi")
public class BookServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;
    private BookDAO bookDAO;
    private Gson gson;

    @Override
    public void init() {
        bookDAO = new BookDAO();
        gson = new Gson();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String format = req.getParameter("format");
        String idParam = req.getParameter("id");
        String title = req.getParameter("title");

        try {
            List<Book> result = new ArrayList<>();

            // Fetch book by ID if the 'id' parameter is provided
            if (idParam != null) {
                int id = Integer.parseInt(idParam);
                Book book = bookDAO.getBookByID(id);
                if (book != null) {
                    result.add(book);
                }
            } 
            // Fetch books by title if the 'title' parameter is provided
            else if (title != null && !title.isEmpty()) {
                result = bookDAO.searchBook(title,0,0); // Handle search by title
                if (result == null || result.isEmpty()) {
                    res.getWriter().write("No books found with the title: " + title);
                    return;  // Early exit if no books are found
                }
            } 
            // Fetch all books if no filters are provided
            else {
                result = bookDAO.getAllBooks();
                if (result == null || result.isEmpty()) {
                    res.getWriter().write("No books found in the database.");
                    return;
                }
            }

            // Send the response based on the format parameter
            sendResponse(res, result, format);
        } catch (Exception e) {
            res.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            res.getWriter().write("Error fetching books: " + e.getMessage());
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws IOException {
        try {
            // Parse incoming JSON to Book object
            Book book = gson.fromJson(req.getReader(), Book.class);
            bookDAO.addBook(book);
            res.setStatus(HttpServletResponse.SC_CREATED);
            res.getWriter().write("Book created successfully.");
        } catch (Exception e) {
            res.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            res.getWriter().write("Error creating book: " + e.getMessage());
        }
    }

    @Override
    protected void doPut(HttpServletRequest req, HttpServletResponse res) throws IOException {
        try {
            // Parse incoming JSON to Book object
            Book book = gson.fromJson(req.getReader(), Book.class);
            bookDAO.updateBook(book);
            res.getWriter().write("Book updated successfully.");
        } catch (Exception e) {
            res.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            res.getWriter().write("Error updating book: " + e.getMessage());
        }
    }

    @Override
    protected void doDelete(HttpServletRequest req, HttpServletResponse res) throws IOException {
        String idParam = req.getParameter("id");
        if (idParam == null) {
            res.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            res.getWriter().write("Missing id parameter.");
            return;
        }

        try {
            int id = Integer.parseInt(idParam);
            bookDAO.deleteBook(id);
            res.getWriter().write("Book deleted successfully.");
        } catch (Exception e) {
            res.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            res.getWriter().write("Error deleting book: " + e.getMessage());
        }
    }

    private void sendResponse(HttpServletResponse res, List<Book> books, String format) throws IOException {
        if (format == null || format.equalsIgnoreCase("json")) {
            // Send JSON response
            res.setContentType("application/json");
            res.getWriter().write(gson.toJson(books));
        } else if (format.equalsIgnoreCase("xml")) {
            // Send XML response
            res.setContentType("application/xml");
            try {
                BooksWrapper wrapper = new BooksWrapper();
                wrapper.setBooks(books);
                JAXBContext context = JAXBContext.newInstance(BooksWrapper.class);
                Marshaller marshaller = context.createMarshaller();
                marshaller.setProperty(Marshaller.JAXB_FORMATTED_OUTPUT, Boolean.TRUE);
                marshaller.marshal(wrapper, res.getWriter());
            } catch (JAXBException e) {
                res.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                res.getWriter().write("Error converting to XML: " + e.getMessage());
            }
        } else if (format.equalsIgnoreCase("text")) {
            // Send plain text response
            res.setContentType("text/plain");
            for (Book book : books) {
                res.getWriter().write(bookToString(book) + "\n");
            }
        } else {
            res.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            res.getWriter().write("Unsupported format: " + format);
        }
    }

    // Helper method to format a book as a string for plain text output
    private String bookToString(Book book) {
        return "ID: " + book.getId() + "\n" +
               "Title: " + book.getTitle() + "\n" +
               "Author: " + book.getAuthor() + "\n" +
               "Date: " + book.getDate() + "\n" +
               "Genres: " + book.getGenres() + "\n" +
               "Characters: " + book.getCharacters() + "\n" +
               "Synopsis: " + book.getSynopsis();
    }
}
