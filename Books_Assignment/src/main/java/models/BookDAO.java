package models;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookDAO {
    
    private Connection conn = null;
    private String user = "root";
    private String password = "admin#12345";
    // Note: None default port used, 6306, not 3306
    private String url = "jdbc:mysql://books-db.cjuw00ieqjmm.eu-west-2.rds.amazonaws.com:3306/hogwarts_library?useSSL=false&serverTimezone=UTC";

    // Constructor
    public BookDAO() {}

    // Open Connection Method
    private void openConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver").getDeclaredConstructor().newInstance();
            conn = DriverManager.getConnection(url, user, password);
            conn.createStatement();
            System.out.println("Database connection successful!");  // Ensure this prints to the console.
        } catch (Exception e) {
            e.printStackTrace();  // Logs any errors
            System.out.println("Database connection failed.");
        }
    }



    // Close Connection Method
    private void closeConnection() {
        try {
            if (conn != null && !conn.isClosed()) {
                conn.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // Convert ResultSet to Book object
    private Book getNextBook(ResultSet rs) {
        Book thisBook = null;
        try {
            thisBook = new Book(
                rs.getInt("id"),
                rs.getString("title"),
                rs.getString("author"),
                rs.getString("date"),
                rs.getString("genres"),
                rs.getString("characters"),
                rs.getString("synopsis")
            );
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return thisBook;
    }

    public List<Book> getAllBooks() {
        List<Book> books = new ArrayList<>();
        String sql = "SELECT * FROM books";

        try (Connection connection = DriverManager.getConnection(url, user, password);
             PreparedStatement ps = connection.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            System.out.println("Executing query: " + sql); // Log the SQL query

            // Check if result set is empty
            if (!rs.isBeforeFirst()) {
                System.out.println("No books found in the database.");
            }

            while (rs.next()) {
                Book book = new Book();
                book.setId(rs.getInt("id"));
                book.setTitle(rs.getString("title"));
                book.setAuthor(rs.getString("author"));
                book.setDate(rs.getString("date"));
                book.setGenres(rs.getString("genres"));
                book.setCharacters(rs.getString("characters"));
                book.setSynopsis(rs.getString("synopsis"));
                books.add(book);

                // Log each book fetched
                System.out.println("Fetched book: " + book.getTitle());
            }

            System.out.println("Total books retrieved: " + books.size());

        } catch (SQLException e) {
            e.printStackTrace(); // Log the exception
        }

        return books;
    }


    // Get book by ID
    public Book getBookByID(int id) {
        String selectSQL = "SELECT * FROM books WHERE id = ?";
        try {
            openConnection(); // Open connection
            PreparedStatement pstmt = conn.prepareStatement(selectSQL);
            pstmt.setInt(1, id);
            ResultSet rs = pstmt.executeQuery();
            if (rs.next()) {
                return getNextBook(rs);
            }
            rs.close();
        } catch (SQLException se) {
            se.printStackTrace();
        } finally {
            closeConnection(); // Close connection
        }
        return null;
    }

    // Add new book
    public void addBook(Book b) {
        String query = "INSERT INTO books (title, author, date, genres, characters, synopsis) VALUES (?, ?, ?, ?, ?, ?)";
        try {
            openConnection(); // Open connection
            PreparedStatement pstmt = conn.prepareStatement(query);
            pstmt.setString(1, b.getTitle());
            pstmt.setString(2, b.getAuthor());
            pstmt.setString(3, b.getDate());
            pstmt.setString(4, b.getGenres());
            pstmt.setString(5, b.getCharacters());
            pstmt.setString(6, b.getSynopsis());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeConnection(); // Close connection
        }
    }

    // Update book
    public void updateBook(Book b) {
        String query = "UPDATE books SET title = ?, author = ?, date = ?, genres = ?, characters = ?, synopsis = ? WHERE id = ?";
        try {
            openConnection(); // Open connection
            PreparedStatement pstmt = conn.prepareStatement(query);
            pstmt.setString(1, b.getTitle());
            pstmt.setString(2, b.getAuthor());
            pstmt.setString(3, b.getDate());
            pstmt.setString(4, b.getGenres());
            pstmt.setString(5, b.getCharacters());
            pstmt.setString(6, b.getSynopsis());
            pstmt.setInt(7, b.getId());
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeConnection(); // Close connection
        }
    }

    // Delete book by ID
    public void deleteBook(int id) {
        String query = "DELETE FROM books WHERE id = ?";
        try {
            openConnection(); // Open connection
            PreparedStatement pstmt = conn.prepareStatement(query);
            pstmt.setInt(1, id);
            pstmt.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            closeConnection(); // Close connection
        }
    }

 // Paginated search method
    public List<Book> searchBook(String query, int page, int pageSize) throws SQLException {
        List<Book> books = new ArrayList<>();
        
        // Handle null or empty query
        if (query == null || query.trim().isEmpty()) {
            return getAllBooks(); // You could return an empty list or all books
        }
        
        String sql = "SELECT * FROM books WHERE LOWER(title) LIKE LOWER(?) LIMIT ? OFFSET ?";
        
        try (Connection conn = DriverManager.getConnection(url, user, password);
             PreparedStatement stmt = conn.prepareStatement(sql)) {
        	
        	openConnection(); 
            // Set the query parameter, ensuring it's case-insensitive
            stmt.setString(1, "%" + query.trim() + "%");
            
            // Validate pagination parameters
            if (page <= 0) page = 1;  // Default to the first page if invalid
            if (pageSize <= 0) pageSize = 10; // Default to 10 items per page if invalid

            stmt.setInt(2, pageSize);
            stmt.setInt(3, (page - 1) * pageSize);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    books.add(getNextBook(rs));  // Assuming getNextBook maps ResultSet to a Book
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();  // Log exception details for debugging
            throw e;
        } finally {
            closeConnection(); // Close connection
        }
        
        return books;
    }


    // Method to get the total number of books matching the search query
    public int getTotalBooksForSearch(String query) throws SQLException {
        String sql = "SELECT COUNT(*) FROM books WHERE title LIKE ?";
        try (Connection conn = DriverManager.getConnection(url, user, password);
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, "%" + query + "%");
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);  // Return the count of books matching the query
                }
            }
        }
        return 0;
    }

    
    // Get books with pagination
    public int getTotalBooks() throws SQLException {
        openConnection();  // Make sure to open the connection
        String query = "SELECT COUNT(*) FROM books";
        try (PreparedStatement ps = conn.prepareStatement(query); 
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);  // Return the total count of books
            }
        } finally {
            closeConnection();  // Always close the connection after the query
        }
        return 0;
    }

    public List<Book> getBooks(int page, int pageSize) throws SQLException {
        openConnection();  // Make sure to open the connection
        List<Book> books = new ArrayList<>();
        int offset = (page - 1) * pageSize;

        String query = "SELECT * FROM books LIMIT ? OFFSET ?";
        try (PreparedStatement ps = conn.prepareStatement(query)) {
            ps.setInt(1, pageSize);
            ps.setInt(2, offset);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Book book = new Book();
                    book.setId(rs.getInt("id"));
                    book.setTitle(rs.getString("title"));
                    book.setAuthor(rs.getString("author"));
                    book.setDate(rs.getString("date"));
                    book.setGenres(rs.getString("genres"));
                    book.setCharacters(rs.getString("characters"));
                    book.setSynopsis(rs.getString("synopsis"));
                    books.add(book);
                }
            }
        } finally {
            closeConnection();  // Always close the connection after the query
        }
        return books;
    }

}
