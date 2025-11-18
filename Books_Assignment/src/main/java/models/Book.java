package models;

import jakarta.xml.bind.annotation.XmlElement;
import jakarta.xml.bind.annotation.XmlRootElement;
import jakarta.xml.bind.annotation.XmlAccessorType;
import jakarta.xml.bind.annotation.XmlAccessType;

@XmlRootElement(name = "books")
@XmlAccessorType(XmlAccessType.FIELD)
public class Book {

    private int id;
    private String title;
    private String author;
    private String date;
    private String genres;
    private String characters;
    private String synopsis;

    // Default constructor required for JAXB
    public Book() {}

    // Parameterized constructor
    public Book(int id, String title, String author, String date, String genres, String characters, String synopsis) {
        this.id = id;
        this.title = title;
        this.author = author;
        this.date = date;
        this.genres = genres;
        this.characters = characters;
        this.synopsis = synopsis;
        
    }

    // Getters and setters

    public int getId() {
        return id;
    }

    @XmlElement
    public void setId(int id) {
        this.id = id;
    }

    public String getTitle() {
        return title;
    }

    @XmlElement
    public void setTitle(String title) {
        this.title = title;
    }

    public String getAuthor() {
        return author;
    }

    @XmlElement
    public void setAuthor(String author) {
        this.author = author;
    }

    public String getDate() {
        return date;
    }

    @XmlElement
    public void setDate(String date) {
        this.date = date;
    }

    public String getGenres() {
        return genres;
    }

    @XmlElement
    public void setGenres(String genres) {
        this.genres = genres;
    }

    public String getCharacters() {
        return characters;
    }

    @XmlElement
    public void setCharacters(String characters) {
        this.characters = characters;
    }

    public String getSynopsis() {
        return synopsis;
    }

    @XmlElement
    public void setSynopsis(String synopsis) {
        this.synopsis = synopsis;
    }
        


    // Override toString for text/plain response format
    @Override
    public String toString() {
        return String.format("ID: %d\nTitle: %s\nAuthor: %s\nDate: %s\nGenres: %s\nCharacters: %s\nSynopsis: %s",
                id, title, author, date, genres, characters, synopsis);
    }
}
