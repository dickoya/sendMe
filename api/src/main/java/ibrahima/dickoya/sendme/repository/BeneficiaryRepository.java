package ibrahima.dickoya.sendme.repository;

import ibrahima.dickoya.sendme.entity.Beneficiary;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;
import java.util.List;
import java.util.Optional;

@Repository
public interface BeneficiaryRepository extends JpaRepository<Beneficiary, Long> {
    List<Beneficiary> findByUserId(Long userId);

    // @EntityGraph : charge les canaux (channels) avec le bénéficiaire pour
    // éviter la LazyInitializationException hors transaction (open-in-view=false).
    @EntityGraph(attributePaths = "channels")
    Page<Beneficiary> findByUserId(Long userId, Pageable pageable);

    @EntityGraph(attributePaths = "channels")
    Optional<Beneficiary> findById(Long id); 

    /**
     * Supprime tous les bénéficiaires d'un utilisateur.
     * Utilisé lors de la suppression d'un compte par un administrateur.
     */
    @Modifying
    @Query(value = "DELETE FROM beneficiaries WHERE user_id = :userId", nativeQuery = true)
    int deleteAllByUserId(@Param("userId") Long userId);
}
