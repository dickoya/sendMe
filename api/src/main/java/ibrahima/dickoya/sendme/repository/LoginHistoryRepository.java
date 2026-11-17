package ibrahima.dickoya.sendme.repository;

import ibrahima.dickoya.sendme.entity.LoginHistory;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

import java.util.List;

public interface LoginHistoryRepository extends JpaRepository<LoginHistory, Long> {
    List<LoginHistory> findByUserIdOrderByLoginTimeDesc(Long userId);

    List<LoginHistory> findTop10ByUserIdOrderByLoginTimeDesc(Long userId);

    /**
     * Supprime l'historique de connexion d'un utilisateur.
     * Utilisé lors de la suppression d'un compte par un administrateur.
     */
    @Modifying
    @Query(value = "DELETE FROM login_history WHERE user_id = :userId", nativeQuery = true)
    int deleteAllByUserId(@Param("userId") Long userId);
}
