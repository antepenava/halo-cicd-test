-- liquibase formatted sql
-- changeset HALODB:1764329119141 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_x_references_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_x_references_delete_log_session_id.sql:null:4c1f8b9d6cdc3248c0f0c4bdb8d9a675f7e7a241:create

create index halodb.idx_gom_e2br3_c_x_references_delete_log_session_id on
    halodb.gom_e2br3_c_x_references_delete_log (
        session_id
    );

