-- liquibase formatted sql
-- changeset HALODB:1764329101948 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_adr_reaction_field_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_adr_reaction_field_delete_log_session_id.sql:null:93d833cbaee1c37fc77f96b8ec5d43fe1e1ac1f1:create

create index halodb.idx_adr_reaction_field_delete_log_session_id on
    halodb.adr_reaction_field_delete_log (
        session_id
    );

