-- liquibase formatted sql
-- changeset HALODB:1764329117566 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_2_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_2_r_delete_log_session_id.sql:null:f4eebca8e7179e9a56ea6eb19405287f7d3a750f:create

create index halodb.idx_gom_e2br3_c_2_r_delete_log_session_id on
    halodb.gom_e2br3_c_2_r_delete_log (
        session_id
    );

