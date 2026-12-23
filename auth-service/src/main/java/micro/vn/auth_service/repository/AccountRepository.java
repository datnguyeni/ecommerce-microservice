package micro.vn.auth_service.repository;

import micro.vn.auth_service.entity.Account;

import java.util.Optional;

public interface AccountRepository extends BaseRepository<Account> {

    Optional<Account> findByEmailAndDeletedFalse(String email);

    boolean existsByEmailAndDeletedFalse(String email);
}
