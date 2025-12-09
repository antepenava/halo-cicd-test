-- liquibase formatted sql
-- changeset HALODB:1764329120190 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_10_8_r_substance_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_10_8_r_substance_delete_log_session_id.sql:null:7bad6403618fbab8a77d0efff4db0d1d1ee27a5a:create

create index halodb.idx_gom_e2br3_d_10_8_r_substance_delete_log_session_id on
    halodb.gom_e2br3_d_10_8_r_substance_delete_log (
        session_id
    );

