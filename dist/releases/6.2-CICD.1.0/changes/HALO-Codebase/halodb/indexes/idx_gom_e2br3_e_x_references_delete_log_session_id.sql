-- liquibase formatted sql
-- changeset HALODB:1764329123435 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_e_x_references_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_e_x_references_delete_log_session_id.sql:null:b4cf08ee4e14b47ddf4031a1fe812271d5e91aa2:create

create index halodb.idx_gom_e2br3_e_x_references_delete_log_session_id on
    halodb.gom_e2br3_e_x_references_delete_log (
        session_id
    );

