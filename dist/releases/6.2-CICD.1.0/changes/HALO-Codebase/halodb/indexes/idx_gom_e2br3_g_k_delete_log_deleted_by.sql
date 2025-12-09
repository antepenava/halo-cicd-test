-- liquibase formatted sql
-- changeset HALODB:1764329126289 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_delete_log_deleted_by.sql:null:ea15e4ae40d8ff6468c2c08e038434ab71f30711:create

create index halodb.idx_gom_e2br3_g_k_delete_log_deleted_by on
    halodb.gom_e2br3_g_k_delete_log (
        deleted_by
    );

