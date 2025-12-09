-- liquibase formatted sql
-- changeset HALODB:1764329147445 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_delete_log_entity_id.sql:null:b1db16324e9fa925813b0a2816478d9ad9bc32c8:create

create index halodb.idx_gom_wf_delete_log_entity_id on
    halodb.gom_wf_delete_log (
        entity_id
    );

