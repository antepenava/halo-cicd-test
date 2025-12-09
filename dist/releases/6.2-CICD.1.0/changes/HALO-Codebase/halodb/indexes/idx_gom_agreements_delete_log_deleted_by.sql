-- liquibase formatted sql
-- changeset HALODB:1764329108211 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_agreements_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_agreements_delete_log_deleted_by.sql:null:6df407b6a7bc60797a8ce132a1bc4c9ec598dd38:create

create index halodb.idx_gom_agreements_delete_log_deleted_by on
    halodb.gom_agreements_delete_log (
        deleted_by
    );

