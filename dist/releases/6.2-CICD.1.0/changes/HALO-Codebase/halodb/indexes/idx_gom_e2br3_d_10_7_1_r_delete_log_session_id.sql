-- liquibase formatted sql
-- changeset HALODB:1764329119399 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_7_1_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_7_1_r_delete_log_session_id.sql:null:9747c3b7089ce0cec738107bf16f880a1f3d3804:create

create index halodb.idx_gom_e2br3_d_10_7_1_r_delete_log_session_id on
    halodb.gom_e2br3_d_10_7_1_r_delete_log (
        session_id
    );

