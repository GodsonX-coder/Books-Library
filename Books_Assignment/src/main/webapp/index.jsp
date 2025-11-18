<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Management System</title>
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
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: var(--body-bg);
            color: var(--dark-color);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            background-image: url('https://images.unsplash.com/photo-1589998059171-988d887df646?q=80&w=2075&auto=format&fit=crop');
            background-size: cover;
            background-attachment: fixed;
            position: relative;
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

        .hero-section {
            background: linear-gradient(135deg, rgba(212, 175, 55, 0.2), rgba(116, 0, 1, 0.1));
            padding: 5rem 0;
            margin-bottom: 3rem;
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
        }

        .hero-title {
            font-weight: 700;
            color: var(--secondary-color);
            margin-bottom: 1.5rem;
            text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.1);
        }

        .hero-subtitle {
            color: var(--dark-color);
            max-width: 700px;
            margin: 0 auto 2.5rem;
            font-size: 1.2rem;
        }

        .action-card {
            border: none;
            border-radius: 12px;
            overflow: hidden;
            background-color: rgba(255, 255, 255, 0.9);
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            height: 100%;
            padding: 2rem;
            text-align: center;
            border-top: 5px solid var(--primary-color);
        }

        .action-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(212, 175, 55, 0.2);
        }

        .action-icon {
            font-size: 3rem;
            color: var(--primary-color);
            margin-bottom: 1.5rem;
        }

        .action-title {
            font-weight: 600;
            margin-bottom: 1rem;
            color: var(--secondary-color);
        }

        .action-description {
            color: var(--dark-color);
            margin-bottom: 1.5rem;
            font-size: 0.95rem;
        }

        .action-btn {
            background-color: var(--primary-color);
            color: var(--dark-color);
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 8px;
            font-weight: 600;
            transition: all 0.2s ease;
            text-decoration: none;
            display: inline-block;
            border: 1px solid rgba(45, 26, 14, 0.2);
        }

        .action-btn:hover {
            background-color: var(--secondary-color);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(116, 0, 1, 0.2);
        }

        .features-section {
            padding: 4rem 0;
            background-color: rgba(255, 255, 255, 0.8);
            border-top: 1px solid rgba(212, 175, 55, 0.3);
            border-bottom: 1px solid rgba(212, 175, 55, 0.3);
        }

        .feature-icon {
            font-size: 2.5rem;
            color: var(--primary-color);
            margin-bottom: 1rem;
        }

        footer {
            background-color: var(--dark-color);
            color: var(--primary-color);
            padding: 2rem 0;
            margin-top: auto;
            border-top: 3px solid var(--primary-color);
        }

        @media (max-width: 768px) {
            .hero-section {
                padding: 3rem 0;
            }
            
            .hero-title {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <div class="hero-section">
        <div class="container">
            <h1 class="hero-title">Hogwarts Library System</h1>
            <p class="hero-subtitle">
                Manage your magical book collection with ease. Add, edit, and organize your books in one enchanted platform.
            </p>
            <div class="row justify-content-center g-4">
                <div class="col-md-5 col-lg-4">
                    <div class="action-card">
                        <i class="bi bi-book action-icon"></i>
                        <h3 class="action-title">View Book Collection</h3>
                        <p class="action-description">
                            Browse your complete magical inventory with sorting and filtering spells.
                        </p>
                        <a href="${pageContext.request.contextPath}/booklist" class="action-btn">
                            <i class="bi bi-arrow-right"></i> View books
                        </a>
                    </div>
                </div>
                <div class="col-md-5 col-lg-4">
                    <div class="action-card">
                        <i class="bi bi-plus-circle action-icon"></i>
                        <h3 class="action-title">Add New Book</h3>
                        <p class="action-description">
                            Add a new magical book to your collection with all the details you need.
                        </p>
                        <a href="${pageContext.request.contextPath}/addBook" class="action-btn">
                            <i class="bi bi-plus"></i> Add book
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <div class="features-section">
        <div class="container">
            <h2 class="text-center mb-5">Magical Features</h2>
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="text-center p-3">
                        <i class="bi bi-collection feature-icon"></i>
                        <h3>Comprehensive Management</h3>
                        <p>Keep track of all your magical tomes in one organized place with detailed information.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="text-center p-3">
                        <i class="bi bi-search feature-icon"></i>
                        <h3>Accio Search</h3>
                        <p>Quickly summon any book in your collection with our powerful searching spell.</p>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="text-center p-3">
                        <i class="bi bi-pencil-square feature-icon"></i>
                        <h3>Simple Editing</h3>
                        <p>Update book details anytime with our enchanted editing interface.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <footer class="text-center">
        <div class="container">
            <p class="mb-1">© 2023 Hogwarts Library System</p>
            <p class="mb-0">All magical rights reserved</p>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>