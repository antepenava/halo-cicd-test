-- liquibase formatted sql
-- changeset HALODB:1764329171141 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_import_qmsdocs_temp_audit_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_import_qmsdocs_temp_audit_entity_id.sql:null:e53283d88eadc7bb6efc7c4ae4237645787a6446:create

create index halodb.idx_import_qmsdocs_temp_audit_entity_id on
    halodb.import_qmsdocs_temp_audit (
        entity_id
    );

