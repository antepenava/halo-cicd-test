-- liquibase formatted sql
-- changeset HALODB:1764329116818 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_1_6_1_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_1_6_1_r_delete_log_session_id.sql:null:3475cb10adfaaba49963eb67e16359307ed87ce1:create

create index halodb.idx_gom_e2br3_c_1_6_1_r_delete_log_session_id on
    halodb.gom_e2br3_c_1_6_1_r_delete_log (
        session_id
    );

