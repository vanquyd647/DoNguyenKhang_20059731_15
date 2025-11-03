package fit.iuh.edu.donguyenkhang_20059731_15.repository;

import fit.iuh.edu.donguyenkhang_20059731_15.entity.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface UserRepository extends JpaRepository<User, Long> {

    Optional<User> findByUsername(String username);
}

