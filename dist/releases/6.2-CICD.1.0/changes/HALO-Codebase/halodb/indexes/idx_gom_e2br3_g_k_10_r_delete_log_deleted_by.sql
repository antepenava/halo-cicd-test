-- liquibase formatted sql
-- changeset HALODB:1764329123961 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_10_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_10_r_delete_log_deleted_by.sql:null:34b1a89533ff8e12a77358acdc2d30edf707e04e:create

create index halodb.idx_gom_e2br3_g_k_10_r_delete_log_deleted_by on
    halodb.gom_e2br3_g_k_10_r_delete_log (
        deleted_by
    );

