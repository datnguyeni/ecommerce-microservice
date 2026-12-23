package micro.vn.auth_service.repository;

import micro.vn.auth_service.entity.AccountRole;

import java.util.List;
import java.util.Optional;

public interface AccountRoleRepository extends BaseRepository<AccountRole> {

    List<AccountRole> findAllByAccount_IdAndDeletedFalse(String accountId);

    Optional<AccountRole> findByAccount_IdAndRole_IdAndDeletedFalse(String accountId, String roleId);
}
