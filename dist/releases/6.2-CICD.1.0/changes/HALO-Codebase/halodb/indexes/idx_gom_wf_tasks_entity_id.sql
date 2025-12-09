-- liquibase formatted sql
-- changeset HALODB:1764329148847 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_tasks_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_tasks_entity_id.sql:null:f870f175a9537693066623a07badb8049ee99d93:create

create index halodb.idx_gom_wf_tasks_entity_id on
    halodb.gom_wf_tasks (
        entity_id
    );

