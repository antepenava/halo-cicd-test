-- liquibase formatted sql
-- changeset HALODB:1764329671212 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_schedule.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_schedule.sql:null:f25f28e6c0e34a7ccb7dbfc753f3b030db284ab1:create

create table halodb.gom_schedule (
    schedule_id                number default halo.gom_schedule_seq.nextval,
    schedule_start_date        date,
    schedule_end_date          date,
    schedule_repeat            number,
    schedule_daily             varchar2(255 char),
    schedule_monthly           varchar2(255 char),
    schedule_core_process      number,
    schedule_wf_id             number,
    schedule_territory         varchar2(4000 char),
    gom_schedule_user          varchar2(255 char),
    gom_schedule_updated       timestamp(6),
    gom_schedule_created       timestamp(6),
    schedule_yearly            varchar2(255 char),
    schedule_product           number,
    schedule_study             number,
    schedule_orgentity         number,
    schedule_monthly_select    varchar2(500 char),
    schedule_new_records       number,
    schedule_name              varchar2(255 char),
    schedule_parent_id         number,
    schedule_periodicity       number,
    schedule_final_days        number,
    schedule_process_record_id number,
    schedule_child_records     number,
    schedule_wf_task_id        number,
    last_modified_date         timestamp(6) default current_timestamp,
    record_content_clear       number(1, 0),
    record_update_period       number(1, 0),
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_schedule_pk on
    halodb.gom_schedule (
        schedule_id
    );

alter table halodb.gom_schedule
    add constraint gom_schedule_pk
        primary key ( schedule_id )
            using index halodb.gom_schedule_pk enable;

