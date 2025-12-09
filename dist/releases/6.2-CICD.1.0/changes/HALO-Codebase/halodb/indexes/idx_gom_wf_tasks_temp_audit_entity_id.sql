-- liquibase formatted sql
-- changeset HALODB:1764329148946 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_tasks_temp_audit_entity_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_tasks_temp_audit_entity_id.sql:null:7efc5089954a714e2d210fdff38b356efa790527:create

create index halodb.idx_gom_wf_tasks_temp_audit_entity_id on
    halodb.gom_wf_tasks_temp_audit (
        entity_id
    );

