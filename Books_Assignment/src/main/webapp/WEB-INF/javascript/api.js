const apiUrl = "http://localhost:8080/Books_Assignment/Bookapi";

function getSelectedFormat() {
    return document.getElementById("format").value;
}

function fetchBooks() {
    const format = getSelectedFormat();
    fetch(`${apiUrl}?format=${format}`)
        .then(res => res.text())
        .then(data => {
            const container = document.getElementById("bookList");
            if (format === "json") {
                const books = JSON.parse(data);
                container.innerHTML = books.map(bookToHtml).join("");
            } else if (format === "xml") {
                const xmlDoc = new DOMParser().parseFromString(data, "application/xml");
                const books = xmlDoc.getElementsByTagName("book");
                container.innerHTML = [...books].map(book => {
                    return `
                        <div class="card mb-2 p-2">
                            <strong>ID:</strong> ${book.getElementsByTagName("id")[0].textContent}<br>
                            <strong>Title:</strong> ${book.getElementsByTagName("title")[0].textContent}<br>
                            <strong>Author:</strong> ${book.getElementsByTagName("author")[0].textContent}<br>
                            <strong>Date:</strong> ${book.getElementsByTagName("date")[0].textContent}<br>
                            <strong>Genres:</strong> ${book.getElementsByTagName("genres")[0].textContent}<br>
                            <strong>Characters:</strong> ${book.getElementsByTagName("characters")[0].textContent}<br>
                            <strong>Synopsis:</strong> ${book.getElementsByTagName("synopsis")[0].textContent}
                        </div>
                    `;
                }).join("");
            } else {
                // Plain text
                document.getElementById("bookList").innerHTML = `<pre>${data}</pre>`;
            }
        });
}

function bookToHtml(book) {
    return `
        <div class="card mb-2 p-2">
            <strong>ID:</strong> ${book.id}<br>
            <strong>Title:</strong> ${book.title}<br>
            <strong>Author:</strong> ${book.author}<br>
            <strong>Date:</strong> ${book.date}<br>
            <strong>Genres:</strong> ${book.genres}<br>
            <strong>Characters:</strong> ${book.characters}<br>
            <strong>Synopsis:</strong> ${book.synopsis}
        </div>
    `;
}

function submitBook(event) {
    event.preventDefault();
    const book = {
        id: document.getElementById("bookId").value || 0,
        title: document.getElementById("title").value,
        author: document.getElementById("author").value,
        date: document.getElementById("date").value,
        genres: document.getElementById("genres").value,
        characters: document.getElementById("characters").value,
        synopsis: document.getElementById("synopsis").value,
    };

    const format = getSelectedFormat();
    let headers = {};
    let body;

    if (format === "json") {
        headers["Content-Type"] = "application/json";
        body = JSON.stringify(book);
    } else if (format === "xml") {
        headers["Content-Type"] = "application/xml";
        body = `
            <book>
                <id>${book.id}</id>
                <title>${book.title}</title>
                <author>${book.author}</author>
                <date>${book.date}</date>
                <genres>${book.genres}</genres>
                <characters>${book.characters}</characters>
                <synopsis>${book.synopsis}</synopsis>
            </book>
        `;
    } else {
        headers["Content-Type"] = "text/plain";
        body = `ID: ${book.id}
Title: ${book.title}
Author: ${book.author}
Date: ${book.date}
Genres: ${book.genres}
Characters: ${book.characters}
Synopsis: ${book.synopsis}`;
    }

    fetch(apiUrl, {
        method: book.id && book.id !== "0" ? "PUT" : "POST",
        headers: headers,
        body: body
    })
    .then(() => {
        document.getElementById("bookForm").reset();
        fetchBooks();
    });
}

window.onload = fetchBooks;
