-- liquibase formatted sql
-- changeset HALODB:1764329118757 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_e2br3_c_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_e2br3_c_delete_log_session_id.sql:null:e704d9861b26fdba682883a93b0793b610525de6:create

create index halodb.idx_gom_e2br3_c_delete_log_session_id on
    halodb.gom_e2br3_c_delete_log (
        session_id
    );

