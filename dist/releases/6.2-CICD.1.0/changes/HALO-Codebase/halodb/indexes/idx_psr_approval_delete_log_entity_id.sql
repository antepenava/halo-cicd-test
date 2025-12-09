-- liquibase formatted sql
-- changeset HALODB:1764329249243 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_psr_approval_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_psr_approval_delete_log_entity_id.sql:null:918b336411cb4ed26717acb6b6aa15b89a9d3356:create

create index halodb.idx_psr_approval_delete_log_entity_id on
    halodb.psr_approval_delete_log (
        entity_id
    );

