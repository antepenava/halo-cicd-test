-- liquibase formatted sql
-- changeset HALODB:1764329104906 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_delete_log_deleted_by.sql:null:d275490e2956fcae62022f29f2ca4419cb544fce:create

create index halodb.idx_gmdn_ct_delete_log_deleted_by on
    halodb.gmdn_ct_delete_log (
        deleted_by
    );

