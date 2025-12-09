-- liquibase formatted sql
-- changeset HALODB:1764329128389 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_h_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_h_delete_log_session_id.sql:null:3d201be4e2d715922dbcbd384a189e770973cc32:create

create index halodb.idx_gom_e2br3_h_delete_log_session_id on
    halodb.gom_e2br3_h_delete_log (
        session_id
    );

