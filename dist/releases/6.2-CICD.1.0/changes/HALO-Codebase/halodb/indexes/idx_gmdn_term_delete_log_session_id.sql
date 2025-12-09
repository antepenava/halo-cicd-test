-- liquibase formatted sql
-- changeset HALODB:1764329106361 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_term_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_term_delete_log_session_id.sql:null:c53cfbdbf51a829af8d19bf38b631e466487ad53:create

create index halodb.idx_gmdn_term_delete_log_session_id on
    halodb.gmdn_term_delete_log (
        session_id
    );

