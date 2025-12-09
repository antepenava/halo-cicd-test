-- liquibase formatted sql
-- changeset HALODB:1764329675246 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_wf_task_actions.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_wf_task_actions.sql:null:535fb3262a10186c13773b5b86fed2f7009ce58b:create

create table halodb.gom_wf_task_actions (
    id                       number default halo.gom_wf_task_actions_seq.nextval,
    wf_task_action_id        number,
    wf_task_id               number,
    wf_task_action_sortorder number,
    wf_task_action_type      number,
    wf_task_action_repeat    number,
    last_modified_date       timestamp(6) default current_timestamp,
    entity_id                number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    nullified_date           timestamp(6),
    block_distribution       number default 0 not null enable,
    wf_id                    number not null enable
)
    parallel;

alter table halodb.gom_wf_task_actions
    add constraint gom_wf_task_actions_id_nn check ( id is not null ) enable;

