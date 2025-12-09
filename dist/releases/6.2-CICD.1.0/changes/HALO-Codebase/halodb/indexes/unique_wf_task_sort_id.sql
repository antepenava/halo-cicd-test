-- liquibase formatted sql
-- changeset HALODB:1764329288040 stripComments:false  logicalFilePath:HALO-Codebase\halodb\indexes\unique_wf_task_sort_id.sql
-- sqlcl_snapshot src/database/halodb/indexes/unique_wf_task_sort_id.sql:null:fcda235f8530f13d588c6e24240b98dda6432869:create

create unique index halodb.unique_wf_task_sort_id on
    halodb.gom_wf_tasks (
        wf_id,
        wf_task_sortorder,
        entity_id
    );

