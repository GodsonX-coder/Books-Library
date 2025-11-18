<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Magical Tome - Hogwarts Library</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        :root {
            --primary-color: #d4af37; /* Hogwarts gold */
            --primary-hover: #c9a227;
            --secondary-color: #740001; /* Gryffindor red */
            --light-color: #f8f9fa;
            --dark-color: #2d1a0e; /* Dark brown */
            --body-bg: #f0e6d2; /* Parchment background */
            --card-bg: rgba(255, 255, 255, 0.9);
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--body-bg);
            color: var(--dark-color);
            min-height: 100vh;
            background-image: url('https://images.unsplash.com/photo-1589998059171-988d887df646?q=80&w=2075&auto=format&fit=crop');
            background-size: cover;
            background-attachment: fixed;
            position: relative;
            padding-top: 2rem;
        }

        body::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(240, 230, 210, 0.85);
            z-index: -1;
        }

        .container {
            max-width: 700px;
            margin: 2rem auto;
            background: var(--card-bg);
            padding: 2.5rem;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            border-top: 5px solid var(--primary-color);
        }

        h2 {
            color: var(--secondary-color);
            font-weight: 700;
            margin-bottom: 1.5rem;
            text-align: center;
            border-bottom: 2px solid var(--primary-color);
            padding-bottom: 0.5rem;
        }

        .form-label {
            font-weight: 600;
            color: var(--secondary-color);
            margin-top: 1rem;
        }

        .form-control, .form-select, .form-textarea {
            background-color: white;
            border: 1px solid var(--primary-color);
            color: var(--dark-color);
            padding: 0.75rem 1rem;
            border-radius: 8px;
            transition: all 0.3s ease;
        }

        .form-control:focus, .form-select:focus, .form-textarea:focus {
            border-color: var(--secondary-color);
            box-shadow: 0 0 0 0.25rem rgba(212, 175, 55, 0.25);
        }

        .form-textarea {
            min-height: 120px;
            resize: vertical;
        }

        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
            color: var(--dark-color);
            font-weight: 600;
            padding: 0.75rem 1.5rem;
            margin-top: 1.5rem;
            transition: all 0.3s ease;
        }

        .btn-primary:hover {
            background-color: var(--secondary-color);
            border-color: var(--secondary-color);
            color: white;
            transform: translateY(-2px);
        }

        .back-link {
            display: inline-block;
            margin-top: 1.5rem;
            color: var(--secondary-color);
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .back-link:hover {
            color: var(--primary-color);
            text-decoration: underline;
        }

        .input-group-text {
            background-color: var(--primary-color);
            color: var(--dark-color);
            border: 1px solid var(--primary-color);
            font-weight: 600;
        }

        .character-tag {
            display: inline-block;
            background-color: var(--primary-color);
            color: var(--dark-color);
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            margin-right: 0.5rem;
            margin-bottom: 0.5rem;
            font-size: 0.85rem;
        }

        .genre-pill {
            display: inline-block;
            background-color: var(--secondary-color);
            color: white;
            padding: 0.25rem 0.75rem;
            border-radius: 20px;
            margin-right: 0.5rem;
            margin-bottom: 0.5rem;
            font-size: 0.85rem;
        }

        @media (max-width: 768px) {
            .container {
                margin: 1.5rem;
                padding: 1.5rem;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h2><i class="bi bi-book-plus"></i> Add New Magical Tome</h2>
        
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger">
                ${errorMessage}
            </div>
        </c:if>
        
        <form action="${pageContext.request.contextPath}/addBook" method="post">
            <div class="mb-3">
                <label for="title" class="form-label">Book Title</label>
                <input type="text" class="form-control" id="title" name="title" placeholder="Enter tome title (e.g., Advanced Potion Making)" required>
            </div>
            
            <div class="mb-3">
                <label for="author" class="form-label">Author</label>
                <input type="text" class="form-control" id="author" name="author" placeholder="Enter author's name (e.g., Libatius Borage)" required>
            </div>
            
            <div class="mb-3">
                <label for="date" class="form-label">Publication Date</label>
                <input type="date" class="form-control" id="date" name="date" required>
            </div>
            
            <div class="mb-3">
                <label for="genres" class="form-label">Magical Genres</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-tags"></i></span>
                    <input type="text" class="form-control" id="genres" name="genres" placeholder="Charms, Potions, Dark Arts (comma separated)" required>
                </div>
                <div class="mt-2">
                    <small class="text-muted">Example tags: </small>
                    <span class="genre-pill">Action</span>
                    <span class="genre-pill">Comedy</span>
                    <span class="genre-pill">Fiction</span>
                    <span class="genre-pill">Horror</span>
                </div>
            </div>
            
            <div class="mb-3">
                <label for="characters" class="form-label">Notable Characters</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-people"></i></span>
                    <input type="text" class="form-control" id="characters" name="characters" placeholder="Harry Potter, Hermione Granger (comma separated)" required>
                </div>
                <div class="mt-2">
                    <small class="text-muted">Example tags: </small>
                    <span class="character-tag">Harry Potter</span>
                    <span class="character-tag">Hermione Granger</span>
                    <span class="character-tag">Albus Dumbledore</span>
                </div>
            </div>
            
            <div class="mb-3">
                <label for="synopsis" class="form-label">Magical Synopsis</label>
                <textarea class="form-control form-textarea" id="synopsis" name="synopsis" placeholder="Enter the magical synopsis of this tome..." required></textarea>
            </div>
            
            <div class="d-flex justify-content-between align-items-center">
                <button type="submit" class="btn btn-primary">
                    <i class="bi bi-plus-circle"></i> Add Book to Library
                </button>
                <a href="${pageContext.request.contextPath}/booklist" class="back-link">
                    <i class="bi bi-arrow-left"></i> Back to Book Collection
                </a>
            </div>
        </form>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>