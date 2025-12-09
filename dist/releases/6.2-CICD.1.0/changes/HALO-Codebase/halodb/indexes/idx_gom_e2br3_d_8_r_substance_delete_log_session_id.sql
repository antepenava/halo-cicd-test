-- liquibase formatted sql
-- changeset HALODB:1764329121400 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_8_r_substance_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_8_r_substance_delete_log_session_id.sql:null:c6e097a711005410b28b666819829168be6033e1:create

create index halodb.idx_gom_e2br3_d_8_r_substance_delete_log_session_id on
    halodb.gom_e2br3_d_8_r_substance_delete_log (
        session_id
    );

