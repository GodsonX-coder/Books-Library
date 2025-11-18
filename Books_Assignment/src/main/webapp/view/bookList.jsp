<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hogwarts Library</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <link href="https://fonts.googleapis.com/css2?family=Cinzel+Decorative:wght@400;700&family=Cinzel:wght@400;700&family=Cormorant+Garamond:wght@400;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #d4af37; /* Hogwarts gold */
            --secondary-color: #740001; /* Gryffindor red */
            --light-color: #f8f9fa;
            --dark-color: #2d1a0e; /* Dark brown */
            --card-bg: #fffbf5; /* Parchment-like */
            --body-bg: #f0e6d2; /* Light parchment */
        }

        body {
            font-family: 'Cormorant Garamond', serif;
            background-color: var(--body-bg);
            color: var(--dark-color);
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
            background: rgba(10, 10, 10, 0.85);
            z-index: -1;
        }

        .header {
            background: linear-gradient(to right, #1a1a1a, #2d1a0e, #1a1a1a);
            color: #d4af37;
            padding: 2rem 0;
            margin-bottom: 2rem;
            border-bottom: 2px solid #d4af37;
            font-family: 'Cinzel Decorative', cursive;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
        }

        .header h1 {
            font-weight: 700;
            letter-spacing: 2px;
        }

        .hogwarts-crest {
            background-color: #1a1a1a;
            border-radius: 50%;
            padding: 5px;
            border: 2px solid #d4af37;
        }

        .book-card {
            border: none;
            border-radius: 8px;
            overflow: hidden;
            background: linear-gradient(145deg, #1a1a1a, #2d1a0e);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.6);
            transition: all 0.3s ease;
            height: 100%;
            position: relative;
            border: 1px solid #3a2a1a;
        }

        .book-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 25px rgba(212, 175, 55, 0.3);
            border: 1px solid #d4af37;
        }

        .book-card .card-img-top {
            height: 280px;
            background: linear-gradient(135deg, #2d1a0e, #1a1a1a);
            display: flex;
            align-items: center;
            justify-content: center;
            border-bottom: 1px solid #3a2a1a;
        }

        .book-card .card-img-top .default-cover {
            font-size: 3.5rem;
            color: #d4af37;
            opacity: 0.7;
        }

        .book-card .card-body {
            padding: 1.5rem;
            background: linear-gradient(to bottom, #1a1a1a, #2d1a0e);
        }

        .book-card .card-title {
            font-family: 'Cinzel', serif;
            font-weight: 700;
            margin-bottom: 0.75rem;
            color: #d4af37;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            min-height: 3em;
            letter-spacing: 0.5px;
        }

        .book-card .card-text {
            color: #e0d4b7;
            opacity: 0.9;
            font-size: 0.95rem;
        }

        .badge-genre {
            background-color: #3a2a1a;
            color: #d4af37;
            margin-right: 0.5rem;
            margin-bottom: 0.5rem;
            font-weight: normal;
            font-family: 'Cinzel', serif;
            border: 1px solid #d4af37;
        }

        /* Pagination Styles */
        .pagination-container {
            position: relative;
            width: 100%;
            margin: 2rem 0;
        }

        .pagination-scroller {
            display: flex;
            overflow-x: auto;
            scroll-behavior: smooth;
            padding-bottom: 10px;
            -ms-overflow-style: none;
            scrollbar-width: none;
        }

        .pagination-scroller::-webkit-scrollbar {
            display: none;
        }

        .page-indicator {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: rgba(58, 42, 26, 0.5);
            border-radius: 2px;
        }

        .page-indicator-progress {
            height: 100%;
            background: linear-gradient(to right, #d4af37, #f1c40f);
            border-radius: 2px;
            width: 0;
            transition: width 0.3s ease;
        }

        .page-btn {
            min-width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 0 15px;
            margin: 0 5px;
            border-radius: 6px;
            background: transparent;
            border: 1px solid #3a2a1a;
            color: #e0d4b7;
            font-weight: 500;
            transition: all 0.2s ease;
            flex-shrink: 0;
            font-family: 'Cinzel', serif;
        }

        .page-btn:hover, .page-btn.active {
            background: linear-gradient(to bottom, #d4af37, #a67c00);
            color: #1a1a1a;
            border-color: #d4af37;
            font-weight: 600;
        }

        .page-nav {
            background: linear-gradient(to bottom, #2d1a0e, #1a1a1a);
            border: 1px solid #3a2a1a;
            border-radius: 6px;
            padding: 0.5rem 1rem;
            margin: 0 5px;
            font-weight: 500;
            transition: all 0.2s ease;
            color: #e0d4b7;
            font-family: 'Cinzel', serif;
        }

        .page-nav:hover {
            background: linear-gradient(to bottom, #d4af37, #a67c00);
            color: #1a1a1a;
            border-color: #d4af37;
        }

        /* New Pagination Scroll Controls */
        .pagination-scroll-container {
            width: 100%;
            margin-top: 1rem;
            position: relative;
        }
        
        .pagination-scroll-track {
            height: 6px;
            background-color: rgba(212, 175, 55, 0.2);
            border-radius: 3px;
            margin-bottom: 10px;
        }
        
        .pagination-scroll-thumb {
            height: 100%;
            background-color: var(--primary-color);
            border-radius: 3px;
            width: 0;
            transition: width 0.3s ease;
        }
        
        .pagination-scroll-controls {
            display: flex;
            justify-content: space-between;
            margin-top: 5px;
        }
        
        .pagination-scroll-btn {
            background: none;
            border: none;
            color: var(--primary-color);
            cursor: pointer;
            font-family: 'Cinzel', serif;
            font-size: 0.9rem;
            padding: 0.25rem 0.5rem;
            border-radius: 4px;
            transition: all 0.2s ease;
        }
        
        .pagination-scroll-btn:hover {
            background-color: rgba(212, 175, 55, 0.1);
        }
        
        .pagination-scroll-btn:disabled {
            color: var(--primary-color);
            opacity: 0.5;
            cursor: not-allowed;
        }

        /* Search and Filter */
        .search-container {
            background: linear-gradient(to bottom, #1a1a1a, #2d1a0e);
            border-radius: 8px;
            padding: 1.5rem;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.6);
            margin-bottom: 2rem;
            border: 1px solid #3a2a1a;
        }

        /* Loading Skeleton */
        .skeleton {
            animation: skeleton-loading 1.5s infinite ease-in-out;
            background: linear-gradient(90deg, rgba(58, 42, 26, 0.1) 25%, rgba(212, 175, 55, 0.2) 50%, rgba(58, 42, 26, 0.1) 75%);
            background-size: 200% 100%;
            border-radius: 4px;
        }

        @keyframes skeleton-loading {
            0% { background-position: 200% 0; }
            100% { background-position: -200% 0; }
        }

        /* Responsive Adjustments */
        @media (max-width: 768px) {
            .book-card .card-img-top {
                height: 200px;
            }
            
            .search-container {
                padding: 1rem;
            }
            
            .header h1 {
                font-size: 1.8rem;
            }
        }
    </style>
</head>
<body>
<header class="header">
    <div class="container">
        <div class="d-flex justify-content-between align-items-center">
            <h1 class="mb-0" id="hogwartsHeader" style="cursor: pointer;">
                <i class="bi bi-book me-2"></i>Hogwarts Library
            </h1>
            <div class="d-flex align-items-center">
                <small class="me-2" style="color: #d4af37;">For MMU only - by Prajnesh ©</small>
            </div>
        </div>
    </div>
</header>

<div class="container">
    <!-- Search and Filter Section -->
    <div class="search-container">
        <form method="get" action="${pageContext.request.contextPath}/booklist" id="searchForm">
            <div class="row">
                <div class="col-md-8 mb-3 mb-md-0">
                    <div class="input-group">
                        <span class="input-group-text"><i class="bi bi-search"></i></span>
                        <input type="text" name="search" class="form-control" placeholder="Accio book by title, author or spell..." value="${param.search}" id="searchInput">
                        <button class="btn btn-primary" type="submit"><i class="bi bi-magic"></i> Search</button>
                    </div>
                </div>
                
                <div class="col-md-4">
                    <select class="form-select" name="genre" id="genreFilter" onchange="this.form.submit()">
                        <option value="" ${empty param.genre ? 'selected' : ''}>All Magical Genres</option>
                        <option value="Fiction" ${param.genre == 'Fiction' ? 'selected' : ''}>Fiction</option>
                        <option value="Adventure" ${param.genre == 'Adventure' ? 'selected' : ''}>Adventure</option>
                        <option value="Classics" ${param.genre == 'Classics' ? 'selected' : ''}>Classics</option>
                        <option value="Audiobooks" ${param.genre == 'Audiobooks' ? 'selected' : ''}>Audiobooks</option>
                    </select>
                </div>
            </div>
        </form>
    </div>

    <!-- Book List -->
    <div class="row" id="bookList">
        <c:choose>
            <c:when test="${empty bookList}">
                <div class="col-12 text-center py-5">
                    <div class="alert alert-info">
                        <i class="bi bi-eye-slash me-2"></i>No magical books found in the Restricted Section.
                    </div>
                </div>
            </c:when>
            <c:otherwise>
                <c:forEach var="book" items="${bookList}">
                    <div class="col-md-4 mb-4">
                        <div class="book-card">
                            <div class="card-img-top">
                                <i class="bi bi-book default-cover"></i>
                            </div>
                            <div class="card-body">
                                <h5 class="card-title">${book.title}</h5>
                                <p class="card-text"><strong>Author:</strong> ${book.author}</p>
                                <div class="mb-2">
                                    <c:forTokens items="${book.genres}" delims="," var="genre">
                                        <span class="badge badge-genre">${genre}</span>
                                    </c:forTokens>
                                </div>
                                <p class="card-text"><small class="text-muted">Published: ${book.date}</small></p>
                                <div class="d-flex justify-content-between mt-3">
                                    <a href="${pageContext.request.contextPath}/editBook?id=${book.id}" class="btn btn-sm btn-outline-primary">
                                        <i class="bi bi-quill"></i> Edit
                                    </a>
                                    <a href="${pageContext.request.contextPath}/deleteBook?id=${book.id}" class="btn btn-sm btn-outline-danger" onclick="return confirm('Are you sure you want to vanish this book?');">
                                        <i class="bi bi-ban"></i> Vanish
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- Enhanced Pagination -->
    <div class="pagination-container">
        <div class="pagination-scroller" id="paginationScroller">
            <c:if test="${currentPage > 1}">
                <a href="?page=1&search=${param.search}&genre=${param.genre}" class="page-nav"><i class="bi bi-skip-backward"></i></a>
                <a href="?page=${currentPage - 1}&search=${param.search}&genre=${param.genre}" class="page-nav"><i class="bi bi-caret-left"></i></a>
            </c:if>
            <c:forEach var="i" begin="1" end="${totalPages}">
                <a href="?page=${i}&search=${param.search}&genre=${param.genre}" class="page-btn ${currentPage == i ? 'active' : ''}">${i}</a>
            </c:forEach>
            <c:if test="${currentPage < totalPages}">
                <a href="?page=${currentPage + 1}&search=${param.search}&genre=${param.genre}" class="page-nav"><i class="bi bi-caret-right"></i></a>
                <a href="?page=${totalPages}&search=${param.search}&genre=${param.genre}" class="page-nav"><i class="bi bi-skip-forward"></i></a>
            </c:if>
        </div>
        <div class="page-indicator">
            <div class="page-indicator-progress" id="pageIndicator"></div>
        </div>
        <div class="pagination-scroll-container">
            <div class="pagination-scroll-track">
                <div class="pagination-scroll-thumb" id="paginationScrollThumb"></div>
            </div>
            <div class="pagination-scroll-controls">
                <button class="pagination-scroll-btn" id="scrollToStart" disabled>
                    <i class="bi bi-chevron-double-left"></i> First
                </button>
                <button class="pagination-scroll-btn" id="scrollToEnd">
                    Last <i class="bi bi-chevron-double-right"></i>
                </button>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS and dependencies -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
	// Make the Hogwarts Library header clickable to refresh and show all books
	document.getElementById('hogwartsHeader').addEventListener('click', function() {
    // Remove any search parameters and reload the page
    window.location.href = '${pageContext.request.contextPath}/booklist';
	});
    // Pagination scroll indicator
    const paginationScroller = document.getElementById('paginationScroller');
    const pageIndicator = document.getElementById('pageIndicator');

    function updateScrollIndicator() {
        const scrollWidth = paginationScroller.scrollWidth - paginationScroller.clientWidth;
        if (scrollWidth > 0) {
            const scrollPosition = paginationScroller.scrollLeft;
            const progress = (scrollPosition / scrollWidth) * 100;
            pageIndicator.style.width = `${progress}%`;
        } else {
            pageIndicator.style.width = '0';
        }
    }

    paginationScroller.addEventListener('scroll', updateScrollIndicator);
    window.addEventListener('load', updateScrollIndicator);

    document.getElementById('scrollToStart').addEventListener('click', () => {
        paginationScroller.scrollTo({ left: 0, behavior: 'smooth' });
    });

    document.getElementById('scrollToEnd').addEventListener('click', () => {
        paginationScroller.scrollTo({ left: paginationScroller.scrollWidth, behavior: 'smooth' });
    });
</script>
</body>
</html>