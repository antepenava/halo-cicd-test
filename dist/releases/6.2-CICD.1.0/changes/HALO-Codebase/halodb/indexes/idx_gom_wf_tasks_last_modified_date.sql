-- liquibase formatted sql
-- changeset HALODB:1764329148898 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\idx_gom_wf_tasks_last_modified_date.sql
-- sqlcl_snapshot src/database/halodb/indexes/idx_gom_wf_tasks_last_modified_date.sql:null:3980d6d7cbff9509a62589753afe93a94f7ed96b:create

create index halodb.idx_gom_wf_tasks_last_modified_date on
    halodb.gom_wf_tasks (
        last_modified_date
    );

