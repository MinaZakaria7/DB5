import jakarta.persistence.*;

@Entity
class Player {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(nullable = false, unique = true)
    private int id;

    @Column(unique = true)
    private String name;

    private int age;

    public Player() {
    }
}

@Entity
@Table(
        uniqueConstraints = {
                @UniqueConstraint(columnNames = {"id", "name"})
        }
)
class Manager1 {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(nullable = false)
    private int id;

    private String name;

    private double salary;

    public Manager1() {
    }
}

@Entity
class Manager2 {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String name;

    private int age;

    public Manager2() {
    }
}