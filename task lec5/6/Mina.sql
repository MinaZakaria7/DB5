import jakarta.persistence.*;
import java.util.List;

@Entity
class Teacher {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String name;

    private double salary;

    @ManyToOne
    @JoinColumn(name = "language_id")
    private Language language;

    public Teacher() {
    }
}

@Entity
class Language {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String name;

    @OneToMany(mappedBy = "language")
    private List<Teacher> teachers;

    public Language() {
    }
}