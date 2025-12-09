-- liquibase formatted sql
-- changeset HALODB:1764329116379 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_10_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_10_r_delete_log_session_id.sql:null:2e27fb31ebac27b9941b5a5f6a9873448cb602a3:create

create index halodb.idx_gom_e2br3_c_1_10_r_delete_log_session_id on
    halodb.gom_e2br3_c_1_10_r_delete_log (
        session_id
    );

