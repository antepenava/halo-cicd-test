-- liquibase formatted sql
-- changeset HALODB:1764329144589 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_templates_delete_log_session_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_templates_delete_log_session_id.sql:null:b6b62fd4bd3de8ab31328dc79477e1cf5c585d95:create

create index halodb.idx_gom_templates_delete_log_session_id on
    halodb.gom_templates_delete_log (
        session_id
    );

