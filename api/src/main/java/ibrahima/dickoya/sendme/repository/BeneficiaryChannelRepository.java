package ibrahima.dickoya.sendme.repository;

import ibrahima.dickoya.sendme.entity.BeneficiaryChannel;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface BeneficiaryChannelRepository extends JpaRepository<BeneficiaryChannel, Long> {

    List<BeneficiaryChannel> findByBeneficiaryId(Long beneficiaryId);

    List<BeneficiaryChannel> findByBeneficiaryIdAndIsPrimaryTrue(Long beneficiaryId);

    /**
     * Supprime tous les canaux des bénéficiaires appartenant à un utilisateur.
     * Utilisé lors de la suppression d'un compte par un administrateur.
     */
    @Modifying
    @Query(value = "DELETE FROM beneficiary_channels WHERE beneficiary_id IN " +
                   "(SELECT id FROM beneficiaries WHERE user_id = :userId)", nativeQuery = true)
    int deleteAllByUserId(@Param("userId") Long userId);
}
