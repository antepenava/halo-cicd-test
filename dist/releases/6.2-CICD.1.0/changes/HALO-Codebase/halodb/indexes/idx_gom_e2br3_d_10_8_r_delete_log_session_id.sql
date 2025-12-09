-- liquibase formatted sql
-- changeset HALODB:1764329119788 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_8_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_8_r_delete_log_session_id.sql:null:a0c51989831ff025525c84e17b132b16e83d3234:create

create index halodb.idx_gom_e2br3_d_10_8_r_delete_log_session_id on
    halodb.gom_e2br3_d_10_8_r_delete_log (
        session_id
    );

