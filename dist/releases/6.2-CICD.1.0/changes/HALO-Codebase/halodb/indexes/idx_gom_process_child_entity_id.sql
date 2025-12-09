-- liquibase formatted sql
-- changeset HALODB:1764329135716 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_process_child_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_process_child_entity_id.sql:null:c2ecbb0ae23048ba7f34a5e616fb464d7399887c:create

create index halodb.idx_gom_process_child_entity_id on
    halodb.gom_process_child (
        entity_id
    );

