-- liquibase formatted sql
-- changeset HALODB:1764329148733 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_tasks_delete_log_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_tasks_delete_log_entity_id.sql:null:87d2b821fad3d82b24411f4e9d9d266a352e78f6:create

create index halodb.idx_gom_wf_tasks_delete_log_entity_id on
    halodb.gom_wf_tasks_delete_log (
        entity_id
    );

