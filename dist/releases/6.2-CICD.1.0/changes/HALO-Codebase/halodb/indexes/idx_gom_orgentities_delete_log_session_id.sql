-- liquibase formatted sql
-- changeset HALODB:1764329133853 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_orgentities_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_orgentities_delete_log_session_id.sql:null:bbfa1595d9901ba3cb6e5ad07a1523c39860d6c6:create

create index halodb.idx_gom_orgentities_delete_log_session_id on
    halodb.gom_orgentities_delete_log (
        session_id
    );

