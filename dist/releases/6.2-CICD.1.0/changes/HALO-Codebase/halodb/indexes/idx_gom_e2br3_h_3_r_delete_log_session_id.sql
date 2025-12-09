-- liquibase formatted sql
-- changeset HALODB:1764329127475 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_3_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_3_r_delete_log_session_id.sql:null:bad3a1b4591b9bc8102502e9df32e1515395fa8a:create

create index halodb.idx_gom_e2br3_h_3_r_delete_log_session_id on
    halodb.gom_e2br3_h_3_r_delete_log (
        session_id
    );

