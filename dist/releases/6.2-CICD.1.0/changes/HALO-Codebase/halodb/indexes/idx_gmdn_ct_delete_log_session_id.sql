-- liquibase formatted sql
-- changeset HALODB:1764329105134 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_delete_log_session_id.sql:null:df0352ccbae1e15172bd36e8e4dd58d4173bdd79:create

create index halodb.idx_gmdn_ct_delete_log_session_id on
    halodb.gmdn_ct_delete_log (
        session_id
    );

