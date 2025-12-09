-- liquibase formatted sql
-- changeset HALODB:1764329122532 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_d_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_d_delete_log_session_id.sql:null:006b0fa9de176dbbc4de0ea3fd07b71e3cd33d41:create

create index halodb.idx_gom_e2br3_d_delete_log_session_id on
    halodb.gom_e2br3_d_delete_log (
        session_id
    );

