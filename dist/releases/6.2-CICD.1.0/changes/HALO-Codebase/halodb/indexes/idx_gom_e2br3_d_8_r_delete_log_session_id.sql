-- liquibase formatted sql
-- changeset HALODB:1764329121020 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_8_r_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_8_r_delete_log_session_id.sql:null:62a19c09a4f0cb581c93ff46ddc0c2feee436d3e:create

create index halodb.idx_gom_e2br3_d_8_r_delete_log_session_id on
    halodb.gom_e2br3_d_8_r_delete_log (
        session_id
    );

