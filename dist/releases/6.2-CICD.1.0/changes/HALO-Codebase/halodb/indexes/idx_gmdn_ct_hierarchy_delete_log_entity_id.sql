-- liquibase formatted sql
-- changeset HALODB:1764329105375 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gmdn_ct_hierarchy_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gmdn_ct_hierarchy_delete_log_entity_id.sql:null:fcc2626a92d324b0f5a6ef2ed0dc3d532f105aad:create

create index halodb.idx_gmdn_ct_hierarchy_delete_log_entity_id on
    halodb.gmdn_ct_hierarchy_delete_log (
        entity_id
    );

