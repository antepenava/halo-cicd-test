-- liquibase formatted sql
-- changeset HALODB:1764329127923 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_5_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_5_r_delete_log_session_id.sql:null:a2a89f66e2bba0672df5595e73d89a9379f052f5:create

create index halodb.idx_gom_e2br3_h_5_r_delete_log_session_id on
    halodb.gom_e2br3_h_5_r_delete_log (
        session_id
    );

