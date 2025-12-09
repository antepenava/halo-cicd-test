-- liquibase formatted sql
-- changeset HALODB:1764329105474 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_hierarchy_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_hierarchy_entity_id.sql:null:c9cd7ea6bf724208eded20b0fc22715a4a39d60b:create

create index halodb.idx_gmdn_ct_hierarchy_entity_id on
    halodb.gmdn_ct_hierarchy (
        entity_id
    );

