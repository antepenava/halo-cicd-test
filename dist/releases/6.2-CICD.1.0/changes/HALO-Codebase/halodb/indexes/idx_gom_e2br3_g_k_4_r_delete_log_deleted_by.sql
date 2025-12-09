-- liquibase formatted sql
-- changeset HALODB:1764329124886 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_g_k_4_r_delete_log_deleted_by.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_g_k_4_r_delete_log_deleted_by.sql:null:cb04077f1b823eefcdc632dde7836bbff9981c3b:create

create index halodb.idx_gom_e2br3_g_k_4_r_delete_log_deleted_by on
    halodb.gom_e2br3_g_k_4_r_delete_log (
        deleted_by
    );

