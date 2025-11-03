package fit.iuh.edu.donguyenkhang_20059731_15.repository;

import fit.iuh.edu.donguyenkhang_20059731_15.entity.Book;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface BookRepository extends JpaRepository<Book, Long> {

    List<Book> findByTitleContainingIgnoreCase(String title);
}

