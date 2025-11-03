package fit.iuh.edu.donguyenkhang_20059731_15.config;

import fit.iuh.edu.donguyenkhang_20059731_15.entity.User;
import fit.iuh.edu.donguyenkhang_20059731_15.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

import java.util.Set;

@Component
public class DataInitializer implements CommandLineRunner {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private PasswordEncoder passwordEncoder;

    @Override
    public void run(String... args) throws Exception {
        // Create admin user if not exists
        if (userRepository.findByUsername("admin").isEmpty()) {
            User admin = new User();
            admin.setUsername("admin");
            admin.setPassword(passwordEncoder.encode("admin123"));
            admin.setEnabled(true);
            admin.setRoles(Set.of("ADMIN"));
            userRepository.save(admin);
            System.out.println("Admin user created: username=admin, password=admin123");
        }

        // Create bookseller user if not exists
        if (userRepository.findByUsername("bookseller").isEmpty()) {
            User bookseller = new User();
            bookseller.setUsername("bookseller");
            bookseller.setPassword(passwordEncoder.encode("seller123"));
            bookseller.setEnabled(true);
            bookseller.setRoles(Set.of("BOOKSELLER"));
            userRepository.save(bookseller);
            System.out.println("Bookseller user created: username=bookseller, password=seller123");
        }
    }
}

