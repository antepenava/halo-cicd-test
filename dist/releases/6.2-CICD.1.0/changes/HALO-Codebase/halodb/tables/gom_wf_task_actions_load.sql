-- liquibase formatted sql
-- changeset HALODB:1764329675426 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_wf_task_actions_load.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_wf_task_actions_load.sql:null:2875f632d2ae7bb3d2e5c10af387f5c5d4cc8073:create

create table halodb.gom_wf_task_actions_load (
    id                       number,
    wf_task_action_id        number,
    wf_task_id               number,
    wf_task_action_sortorder number,
    wf_task_action_type      number,
    wf_task_action_repeat    number,
    last_modified_date       timestamp(6),
    entity_id                number not null enable,
    nullified_date           timestamp(6),
    block_distribution       number not null enable,
    wf_id                    number
);

