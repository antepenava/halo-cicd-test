-- liquibase formatted sql
-- changeset HALODB:1764329125011 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_4_r_delete_log_deleted_timestamp.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_4_r_delete_log_deleted_timestamp.sql:null:b10ee55442155fd6b3a62d17724c439157bad905:create

create index halodb.idx_gom_e2br3_g_k_4_r_delete_log_deleted_timestamp on
    halodb.gom_e2br3_g_k_4_r_delete_log (
        deleted_timestamp
    );

