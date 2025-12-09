-- liquibase formatted sql
-- changeset HALODB:1764329671410 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_schedule_instances.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_schedule_instances.sql:null:b84d8f93e63f528e6a3aa75c6dd5d404127c5157:create

create table halodb.gom_schedule_instances (
    schedule_instance_id           number default halo.gom_schedule_instances_seq.nextval,
    schedule_instance_date         timestamp(6),
    schedule_instance_wf_id        number,
    schedule_instance_task_inst_id number,
    schedule_instance_actual_date  timestamp(6),
    schedule_id                    number,
    schedule_instance_process_id   number,
    schedule_instance_territory    number,
    schedule_instance_product      number,
    schedule_instance_study        number,
    schedule_instance_orgentity    number,
    schedule_parent_id             number,
    schedule_process_record_fixed  number,
    schedule_instance_wf_task_id   number,
    record_content_end_date        date,
    record_content_start_date      date,
    entity_id                      number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_schedule_instances_pk on
    halodb.gom_schedule_instances (
        schedule_instance_id
    );

alter table halodb.gom_schedule_instances
    add constraint gom_schedule_instances_pk
        primary key ( schedule_instance_id )
            using index halodb.gom_schedule_instances_pk enable;

