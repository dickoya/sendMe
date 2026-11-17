package ibrahima.dickoya.sendme.controller;

import ibrahima.dickoya.sendme.dto.request.ExchangeRateConfigRequest;
import ibrahima.dickoya.sendme.dto.request.FeeConfigRequest;
import ibrahima.dickoya.sendme.dto.request.PaymentChannelRequest;
import ibrahima.dickoya.sendme.dto.request.RoleUpdateRequest;
import ibrahima.dickoya.sendme.dto.response.*;
import ibrahima.dickoya.sendme.enums.Role;
import ibrahima.dickoya.sendme.enums.TransactionStatus;
import ibrahima.dickoya.sendme.service.AdminService;
import ibrahima.dickoya.sendme.service.ExchangeRateService;
import ibrahima.dickoya.sendme.service.PaymentChannelService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.*;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.security.core.Authentication;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import lombok.extern.slf4j.Slf4j;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Contrôleur REST gérant tous les endpoints d'administration.
 *
 * ACCÈS RESTREINT : Toutes les routes de ce contrôleur nécessitent
 * le rôle ROLE_ADMIN. La vérification est faite par Spring Security
 * via l'annotation @PreAuthorize sur chaque méthode.
 *
 * Un utilisateur normal qui tente d'accéder à ces routes
 * recevra une erreur 403 Forbidden.
 *
 * Routes disponibles :
 * GET /api/admin/dashboard → statistiques globales
 * GET /api/admin/users → liste paginée des utilisateurs
 * GET /api/admin/users/{id} → détail d'un utilisateur
 * PUT /api/admin/users/{id}/toggle → activer/désactiver un compte
 * DELETE /api/admin/users/{id} → supprimer définitivement un compte
 * GET /api/admin/transactions → toutes les transactions
 * GET /api/admin/transactions/status → transactions par statut
 * PUT /api/admin/config/fees → modifier le taux de commission
 */
@RestController
@RequestMapping("/api/admin")
@RequiredArgsConstructor
@Validated
@Slf4j
@Tag(name = "Administration", description = """
                Module d'administration — accès restreint au rôle ROLE_ADMIN.

                **Compte admin par défaut :**
                - Email : `admin@sendme.com`
                - Mot de passe : `Admin@sendme2025`

                **Fonctionnalités :**
                - Tableau de bord avec statistiques en temps réel
                - Gestion des comptes utilisateurs
                - Consultation de toutes les transactions
                - Paramétrage des frais de la plateforme

                 Toute tentative d'accès sans le rôle ADMIN retourne **403 Forbidden**.
                """)
public class AdminController {

        /** Service contenant toute la logique métier admin. */
        private final AdminService adminService;
        private final ExchangeRateService exchangeRateService;
        private final PaymentChannelService paymentChannelService;

        /**
         * Retourne le tableau de bord avec toutes les statistiques.
         *
         * Contient :
         * - Statistiques utilisateurs (total, actifs, inactifs)
         * - Statistiques transactions (par statut, taux de succès)
         * - Statistiques financières (volume total, frais, stats du jour)
         * - Répartition par canal de réception
         * - Nombre de connexions SSE actives
         *
         * @return 200 OK avec DashboardResponse
         */
        @GetMapping("/dashboard")
        @PreAuthorize("hasRole('ADMIN')")
        // getDashboard()
        @Operation(summary = "Tableau de bord", description = "Retourne toutes les statistiques globales de la plateforme "
                        +
                        "en temps réel : utilisateurs, transactions, volume financier, " +
                        "répartition par canal et connexions SSE actives.")

        public ResponseEntity<ApiResponse<DashboardResponse>> getDashboard() {

                DashboardResponse dashboard = adminService.getDashboard();
                return ResponseEntity.ok(
                                ApiResponse.success("Tableau de bord administrateur", dashboard));
        }

        /**
         * Retourne la configuration actuelle des taux de change.
         * Utilisé par le dashboard admin pour afficher les valeurs en cours.
         *
         * GET /api/admin/config/exchange-rate
         *
         * @return 200 OK avec la configuration actuelle
         */
        @GetMapping("/config/exchange-rate")
        @PreAuthorize("hasRole('ADMIN')")
        @Operation(summary = "Configuration des taux de change", description = "Retourne la configuration actuelle des taux de change (durée du cache et marge).")
        public ResponseEntity<ApiResponse<Map<String, Object>>> getExchangeRateConfig() {
                Map<String, Object> config = new HashMap<>();
                config.put("cacheDurationMinutes", exchangeRateService.getCacheDurationMinutes());
                config.put("marginPercent", exchangeRateService.getMarginPercentage());
                return ResponseEntity.ok(
                                ApiResponse.success("Configuration des taux de change", config));
        }

        /**
         * Retourne les informations debug d'un taux de change pour un couple de devises.
         * Utilisé par le dashboard admin pour afficher le taux brut, le taux avec marge
         * et le timestamp du cache.
         *
         * GET /api/admin/debug/rate?from=EUR&to=XOF
         *
         * @return 200 OK avec { from, to, rawRate, marginRate, cacheTimestamp }
         */
        @GetMapping("/debug/rate")
        @PreAuthorize("hasRole('ADMIN')")
        @Operation(summary = "Taux de change debug", description = "Retourne le taux brut, le taux avec marge et le timestamp du cache pour un couple de devises.")
        public ResponseEntity<ApiResponse<Map<String, Object>>> getExchangeRateDebug(
                        @RequestParam(defaultValue = "EUR") String from,
                        @RequestParam(defaultValue = "XOF") String to) {
                Map<String, Object> data = new HashMap<>();
                data.put("from", from);
                data.put("to", to);
                data.put("rawRate", exchangeRateService.getRawRate(from, to));
                data.put("marginRate", exchangeRateService.getMarginRate(from, to));
                data.put("cacheTimestamp", exchangeRateService.getCacheTimestamp(from));
                return ResponseEntity.ok(
                                ApiResponse.success("Taux de change debug", data));
        }

        /**
         * Récupère la liste paginée de tous les utilisateurs.
         *
         * Paramètres de pagination :
         * - page : numéro de page (commence à 0)
         * - size : éléments par page (défaut : 20)
         * - sort : champ de tri (ex: createdAt,desc)
         *
         * Exemple : GET /api/admin/users?page=0&size=20&sort=createdAt,desc
         *
         * @param page numéro de page
         * @param size taille de la page
         * @return 200 OK avec la page d'utilisateurs
         */
        @GetMapping("/users")
        @PreAuthorize("hasRole('ADMIN')")
        // getAllUsers()
        @Operation(summary = "Liste des utilisateurs", description = "Retourne la liste paginée de tous les utilisateurs avec "
                        +
                        "leurs statistiques (nombre de transactions, volume envoyé).")
        public ResponseEntity<ApiResponse<Page<UserResponse>>> getAllUsers(
                        @RequestParam(defaultValue = "0") int page,
                        @RequestParam(defaultValue = "20") int size) {

                Pageable pageable = PageRequest.of(page, size,
                                Sort.by("createdAt").descending());

                Page<UserResponse> users = adminService.getAllUsers(pageable);
                return ResponseEntity.ok(
                                ApiResponse.success("Liste des utilisateurs", users));
        }

        /**
         * Récupère le détail d'un utilisateur par son identifiant.
         * Inclut ses statistiques (nombre de transactions, volume envoyé).
         *
         * @param id identifiant de l'utilisateur
         * @return 200 OK avec UserResponse ou 404 si non trouvé
         */
        @GetMapping("/users/{id}")
        @PreAuthorize("hasRole('ADMIN')")
        public ResponseEntity<ApiResponse<UserResponse>> getUserById(
                        @PathVariable Long id) {

                UserResponse user = adminService.getUserById(id);
                return ResponseEntity.ok(
                                ApiResponse.success("Detail de l'utilisateur", user));
        }

        /**
         * Active ou désactive un compte utilisateur.
         *
         * Si le compte est actif → il est désactivé (l'utilisateur ne peut plus se
         * connecter).
         * Si le compte est désactivé → il est réactivé.
         *
         * Cette action est irréversible côté utilisateur —
         * seul l'admin peut réactiver un compte.
         *
         * @param id identifiant de l'utilisateur à modifier
         * @return 200 OK avec l'utilisateur mis à jour
         */
        @PutMapping("/users/{id}/toggle")
        @PreAuthorize("hasRole('ADMIN')")
        // toggleUserStatus()
        @Operation(summary = "Activer / Désactiver un compte", description = "Inverse le statut isActive d'un utilisateur. "
                        +
                        "Un compte désactivé ne peut plus se connecter.")
        public ResponseEntity<ApiResponse<UserResponse>> toggleUserStatus(
                        @PathVariable Long id) {

                UserResponse user = adminService.toggleUserStatus(id);
                String message = user.getIsActive()
                                ? "Compte utilisateur active"
                                : "Compte utilisateur desactive";

                return ResponseEntity.ok(ApiResponse.success(message, user));
        }

        /**
         * Modifie le rôle d'un utilisateur (ROLE_USER / ROLE_ADMIN).
         *
         * Permet à l'admin de promouvoir un utilisateur en administrateur
         * ou de retirer le rôle admin à un compte.
         *
         * @param id      identifiant de l'utilisateur à modifier
         * @param request nouveau rôle à attribuer
         * @return 200 OK avec l'utilisateur mis à jour
         */
        @PutMapping("/users/{id}/role")
        @PreAuthorize("hasRole('ADMIN')")
        @Operation(summary = "Modifier le rôle d'un utilisateur",
                        description = "Change le rôle d'un utilisateur (ROLE_USER ou ROLE_ADMIN). "
                                        +
                                        "Impossible de retirer le rôle admin au dernier administrateur de la plateforme.")
        public ResponseEntity<ApiResponse<UserResponse>> updateUserRole(
                        @PathVariable Long id,
                        @Valid @RequestBody RoleUpdateRequest request) {

                UserResponse user = adminService.updateUserRole(id, request.getRole());
                String message = request.getRole() == Role.ROLE_ADMIN
                                ? "Utilisateur promu administrateur"
                                : "Rôle administrateur retiré";

                return ResponseEntity.ok(ApiResponse.success(message, user));
        }

        /**
         * Supprime définitivement un utilisateur et toutes ses données liées
         * (bénéficiaires, canaux, transactions, notifications, coupons de
         * parrainage, historique de connexion).
         *
         * Sécurités :
         * - un administrateur ne peut pas supprimer son propre compte ;
         * - impossible de supprimer le dernier administrateur de la plateforme.
         *
         * DELETE /api/admin/users/{id}
         *
         * @param id             identifiant de l'utilisateur à supprimer
         * @param authentication administrateur connecté (pour l'audit)
         * @return 200 OK si la suppression a réussi
         */
        @DeleteMapping("/users/{id}")
        @PreAuthorize("hasRole('ADMIN')")
        @Operation(summary = "Supprimer un utilisateur",
                        description = "Supprime définitivement un compte et toutes ses données liées. "
                                        + "Impossible de supprimer son propre compte ou le dernier administrateur.")
        public ResponseEntity<ApiResponse<Void>> deleteUser(
                        @PathVariable Long id,
                        Authentication authentication) {

                String adminEmail = authentication != null ? authentication.getName() : null;
                adminService.deleteUser(id, adminEmail);

                return ResponseEntity.ok(ApiResponse.success("Utilisateur supprimé", null));
        }

        /**
         * Récupère toutes les transactions de la plateforme avec pagination.
         * L'admin voit les transactions de TOUS les utilisateurs.
         *
         * @param page   numéro de page
         * @param size   taille de la page
         * @param status filtre optionnel par statut
         * @return 200 OK avec la page de transactions
         */
        @GetMapping("/transactions")
        @PreAuthorize("hasRole('ADMIN')")
        // getAllTransactions()
        @Operation(summary = "Toutes les transactions", description = "Retourne toutes les transactions de la plateforme avec "
                        +
                        "filtrage optionnel par statut.")
        public ResponseEntity<ApiResponse<Page<TransactionResponse>>> getAllTransactions(
                        @RequestParam(defaultValue = "0") int page,
                        @RequestParam(defaultValue = "20") int size,
                        @RequestParam(required = false) TransactionStatus status) {

                Pageable pageable = PageRequest.of(page, size,
                                Sort.by("createdAt").descending());

                Page<TransactionResponse> transactions;

                if (status != null) {
                        // Filtrer par statut si fourni
                        transactions = adminService.getTransactionsByStatus(status, pageable);
                } else {
                        // Toutes les transactions sans filtre
                        transactions = adminService.getAllTransactions(pageable);
                }

                return ResponseEntity.ok(
                                ApiResponse.success("Liste des transactions", transactions));
        }

        /**
         * Met à jour le taux de commission de la plateforme.
         *
         * Le nouveau taux est appliqué IMMÉDIATEMENT à tous les
         * nouveaux transferts sans redémarrage de l'application.
         * Les transactions en cours ne sont pas affectées.
         *
         * @param request le nouveau taux (entre 0% et 10%) et la raison
         * @return 200 OK avec message de confirmation
         */
        @PutMapping("/config/fees")
        @PreAuthorize("hasRole('ADMIN')")
        // updateFeeRate()
        @Operation(summary = "Modifier le taux de commission", description = "Met à jour le taux de commission appliqué à tous les "
                        +
                        "nouveaux transferts. Appliqué immédiatement sans redémarrage.")
        public ResponseEntity<ApiResponse<Void>> updateFeeRate(
                        @Valid @RequestBody FeeConfigRequest request) {

                adminService.updateFeeRate(request);
                return ResponseEntity.ok(ApiResponse.success(
                                "Taux de commission mis a jour : " + request.getFeeRate() + "%",
                                null));
        }

        /**
         * Met à jour la configuration des taux de change (cache et/ou marge).
         *
         * Permet à l'admin de modifier :
         * - La durée de vie du cache (en minutes)
         * - La marge interne (en pourcentage)
         *
         * Les modifications sont appliquées IMMÉDIATEMENT sans redémarrage.
         * Le cache est invalidé si la durée change.
         * Les changements sont journalisés dans les logs d'audit.
         *
         * @param request les nouveaux paramètres (au moins un des deux) et la raison
         * @return 200 OK avec message de confirmation
         */
        @PutMapping("/config/exchange-rate")
        @PreAuthorize("hasRole('ADMIN')")
        @Operation(summary = "Modifier la configuration des taux de change", description = """
                        Met à jour la durée du cache et/ou la marge interne appliquée
                        aux taux de change. Appliqué immédiatement sans redémarrage.
                        Le cache est invalidé si la durée change.
                        """)
        public ResponseEntity<ApiResponse<Map<String, Object>>> updateExchangeRateConfig(
                        @Valid @RequestBody ExchangeRateConfigRequest request) {

                Map<String, Object> changes = new HashMap<>();

                if (request.getCacheDurationMinutes() != null) {
                        int oldDuration = exchangeRateService.getCacheDurationMinutes();
                        exchangeRateService.updateCacheDuration(request.getCacheDurationMinutes());
                        changes.put("cacheDurationMinutes", Map.of(
                                        "old", oldDuration,
                                        "new", request.getCacheDurationMinutes()));
                        log.info("[ADMIN] Duree du cache changee : {} min -> {} min — Raison : {}",
                                        oldDuration, request.getCacheDurationMinutes(), request.getReason());
                }

                if (request.getMarginPercent() != null) {
                        BigDecimal oldMargin = exchangeRateService.getMarginPercentage();
                        exchangeRateService.updateMargin(request.getMarginPercent());
                        changes.put("marginPercent", Map.of(
                                        "old", oldMargin,
                                        "new", request.getMarginPercent()));
                        log.info("[ADMIN] Marge changee : {}% -> {}% — Raison : {}",
                                        oldMargin, request.getMarginPercent(), request.getReason());
                }

                if (changes.isEmpty()) {
                        return ResponseEntity.badRequest().body(
                                        ApiResponse.error("Aucun paramètre à modifier fourni"));
                }

                return ResponseEntity.ok(
                                ApiResponse.success("Configuration des taux de change mise à jour", changes));
        }

        /**
         * Envoie une notification de maintenance programmée
         * à tous les utilisateurs ayant un compte actif.
         *
         * Utilisé par l'administrateur pour prévenir les utilisateurs
         * avant une intervention technique sur la plateforme.
         *
         * Exemple :
         * POST /api/admin/notifications/maintenance
         * ?date=15 juin 2025 à 02:00
         * &duration=2 heures
         *
         * @param date     date et heure de la maintenance
         * @param duration durée estimée de la maintenance
         * @return 200 OK avec message de confirmation
         */
        @PostMapping("/notifications/maintenance")
        @PreAuthorize("hasRole('ADMIN')")
        @Operation(summary = "Notifier une maintenance programmée", description = """
                        Envoie un email d'annonce de maintenance à TOUS
                        les utilisateurs ayant un compte actif.

                        Les emails sont envoyés de manière asynchrone
                        et n'impactent pas le temps de réponse de cet endpoint.
                        """)
        public ResponseEntity<ApiResponse<Void>> sendMaintenanceNotification(
                        @NotBlank(message = "La date de maintenance est obligatoire") @Parameter(description = "Date et heure de la maintenance", example = "15 juin 2025 à 02:00") @RequestParam String date,

                        @NotBlank(message = "La duree de maintenance est obligatoire") @Parameter(description = "Durée estimée de la maintenance", example = "2 heures") @RequestParam String duration) {

                adminService.sendMaintenanceNotification(date, duration);

                return ResponseEntity.ok(
                                ApiResponse.success(
                                                "Notification de maintenance envoyée à tous les utilisateurs actifs",
                                                null));
        }

        // NOUVEAUX ENDPOINTS : Filtres, Batch, Volume, Success Rate, Logs

        /**
         * Récupère les utilisateurs avec filtres avancés.
         * Supporte la recherche textuelle, le filtre par statut/rôle,
         * la période d'inscription, et le tri.
         */
        @GetMapping("/users/filter")
        @PreAuthorize("hasRole('ADMIN')")
        @Operation(summary = "Utilisateurs filtrés", description = "Retourne la liste paginée des utilisateurs avec filtres avancés : "
                        +
                        "recherche textuelle, statut, rôle, période d'inscription.")
        public ResponseEntity<ApiResponse<Page<UserResponse>>> getFilteredUsers(
                        @RequestParam(required = false) String search,
                        @RequestParam(required = false) Boolean isActive,
                        @RequestParam(required = false) Role role,
                        @RequestParam(required = false) LocalDate dateFrom,
                        @RequestParam(required = false) LocalDate dateTo,
                        @RequestParam(defaultValue = "0") int page,
                        @RequestParam(defaultValue = "20") int size,
                        @RequestParam(defaultValue = "createdAt,desc") String sort) {

                String[] sortParams = sort.split(",");
                Sort sortObj = Sort.by(
                                sortParams.length > 1 && sortParams[1].equalsIgnoreCase("asc")
                                                ? Sort.Direction.ASC
                                                : Sort.Direction.DESC,
                                sortParams[0]);
                Pageable pageable = PageRequest.of(page, size, sortObj);

                Page<UserResponse> users = adminService.getFilteredUsers(
                                search, isActive, role, dateFrom, dateTo, pageable);
                return ResponseEntity.ok(
                                ApiResponse.success("Liste filtrée des utilisateurs", users));
        }

        /**
         * Active ou désactive plusieurs comptes en une seule opération.
         * Reçoit une liste d'IDs et une action (suspend/activate).
         */
        @PostMapping("/users/batch-toggle")
        @PreAuthorize("hasRole('ADMIN')")
        @Operation(summary = "Actions en masse", description = "Active ou désactive plusieurs comptes utilisateurs en une seule requête.")
        public ResponseEntity<ApiResponse<Map<String, Object>>> batchToggleUsers(
                        @RequestBody Map<String, Object> request) {

                @SuppressWarnings("unchecked")
                List<Integer> userIdsRaw = (List<Integer>) request.get("userIds");
                boolean suspend = (boolean) request.getOrDefault("suspend", true);

                List<Long> userIds = userIdsRaw.stream()
                                .map(Integer::longValue)
                                .collect(java.util.stream.Collectors.toList());

                int count = adminService.batchToggleUsers(userIds, suspend);

                Map<String, Object> result = new HashMap<>();
                result.put("affected", count);
                result.put("action", suspend ? "suspended" : "activated");

                return ResponseEntity.ok(
                                ApiResponse.success(
                                                count + " compte(s) " + (suspend ? "suspendu(s)" : "activé(s)"),
                                                result));
        }

        /**
         * Volume total par jour pour les X derniers jours.
         * Utilisé pour le graphique en barres du dashboard.
         */
        @GetMapping("/analytics/volume")
        @PreAuthorize("hasRole('ADMIN')")
        @Operation(summary = "Volume par jour", description = "Retourne le volume total des transactions complétées par jour.")
        public ResponseEntity<ApiResponse<List<VolumeDataPoint>>> getVolumeByDay(
                        @RequestParam(defaultValue = "30") int days) {

                List<VolumeDataPoint> data = adminService.getVolumeByDay(days);
                return ResponseEntity.ok(
                                ApiResponse.success("Volume par jour", data));
        }

        /**
         * Taux de succès par jour pour les X derniers jours.
         * Utilisé pour le graphique en ligne du dashboard.
         */
        @GetMapping("/analytics/success-rate")
        @PreAuthorize("hasRole('ADMIN')")
        @Operation(summary = "Taux de succès par jour", description = "Retourne le taux de succès des transactions par jour.")
        public ResponseEntity<ApiResponse<List<SuccessRateDataPoint>>> getSuccessRateByDay(
                        @RequestParam(defaultValue = "30") int days) {

                List<SuccessRateDataPoint> data = adminService.getSuccessRateByDay(days);
                return ResponseEntity.ok(
                                ApiResponse.success("Taux de succès par jour", data));
        }

        // GESTION DES CANAUX DE PAIEMENT

        /**
         * Liste tous les canaux de paiement (actifs et inactifs).
         * Réservé à l'administration.
         *
         * GET /api/admin/payment-channels
         *
         * @return 200 OK avec la liste des canaux
         */
        @GetMapping("/payment-channels")
        @PreAuthorize("hasRole('ADMIN')")
        @Operation(summary = "Liste des canaux de paiement", description = "Retourne tous les canaux de paiement (actifs et inactifs) pour la gestion admin.")
        public ResponseEntity<ApiResponse<List<PaymentChannelResponse>>> getAllPaymentChannels() {
                List<PaymentChannelResponse> channels = paymentChannelService.getAllChannels();
                return ResponseEntity.ok(
                                ApiResponse.success("Liste des canaux de paiement", channels));
        }

        /**
         * Ajoute un nouveau canal de paiement.
         *
         * POST /api/admin/payment-channels
         *
         * @param request les informations du nouveau canal
         * @return 200 OK avec le canal créé
         */
        @PostMapping("/payment-channels")
        @PreAuthorize("hasRole('ADMIN')")
        @Operation(summary = "Ajouter un canal de paiement", description = "Ajoute un nouveau canal de paiement. Le type doit être unique.")
        public ResponseEntity<ApiResponse<PaymentChannelResponse>> addPaymentChannel(
                        @Valid @RequestBody PaymentChannelRequest request) {
                PaymentChannelResponse channel = paymentChannelService.addChannel(request);
                return ResponseEntity.ok(
                                ApiResponse.success("Canal de paiement ajouté : " + channel.getDisplayName(), channel));
        }

        /**
         * Active ou désactive un canal de paiement.
         *
         * PUT /api/admin/payment-channels/{id}/toggle
         *
         * @param id identifiant du canal
         * @return 200 OK avec le canal mis à jour
         */
        @PutMapping("/payment-channels/{id}/toggle")
        @PreAuthorize("hasRole('ADMIN')")
        @Operation(summary = "Activer / Désactiver un canal", description = "Inverse le statut isActive d'un canal de paiement. "
                        +
                        "Un canal désactivé n'est plus visible par les utilisateurs.")
        public ResponseEntity<ApiResponse<PaymentChannelResponse>> togglePaymentChannel(
                        @PathVariable Long id) {
                PaymentChannelResponse channel = paymentChannelService.toggleChannel(id);
                String message = channel.isActive()
                                ? "Canal de paiement activé"
                                : "Canal de paiement désactivé";
                return ResponseEntity.ok(ApiResponse.success(message, channel));
        }
}
