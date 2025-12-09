-- liquibase formatted sql
-- changeset HALODB:1764329117195 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_9_1_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_9_1_r_delete_log_session_id.sql:null:16fcd99da030bb2fc7946ad2b1e8662ac9872295:create

create index halodb.idx_gom_e2br3_c_1_9_1_r_delete_log_session_id on
    halodb.gom_e2br3_c_1_9_1_r_delete_log (
        session_id
    );

