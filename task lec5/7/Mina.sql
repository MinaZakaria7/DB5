import jakarta.persistence.*;

@Entity
class Employee {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String name;

    private int age;

    @OneToOne
    @JoinColumn(name = "phone_id")
    private Phone phone;

    public Employee() {
    }
}

@Entity
class Phone {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    private String phoneNumber;

    @OneToOne(mappedBy = "phone")
    private Employee employee;

    public Phone() {
    }
}