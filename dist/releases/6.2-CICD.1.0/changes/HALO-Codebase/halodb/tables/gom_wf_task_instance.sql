-- liquibase formatted sql
-- changeset HALODB:1764329675534 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_wf_task_instance.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_wf_task_instance.sql:null:7bfca1c32b780df4aa31d52399f2f776680a91a3:create

create table halodb.gom_wf_task_instance (
    wf_task_instance_id                number default halo.gom_wf_task_instance_seq.nextval,
    wf_task_instance_taskid            number,
    wf_task_instance_createtime        timestamp(6),
    wf_task_instance_lastchanged       timestamp(6),
    wf_task_instance_dueby             timestamp(6),
    wf_task_instance_escalateby        timestamp(6),
    wf_id                              number,
    wf_task_instance_groupid           number,
    wf_task_instance_completed         number(1, 0),
    wf_task_instance_completedtime     timestamp(6),
    wf_task_processrecordid            number,
    wf_task_instance_completescore     number,
    wf_task_instance_completedif       number,
    wf_task_instance_escalateid        number,
    wf_task_instance_notes             varchar2(4000 char),
    wf_task_instance_ltireason         varchar2(2000 char),
    wf_task_instance_ltitime           timestamp(6),
    wf_task_instance_ltiimpact         number,
    wf_task_instance_ltifollowup       number,
    wf_task_instance_completedlate     number,
    wf_task_instance_routedback        number,
    wf_task_instance_rbreason          number,
    wf_task_instance_nullified         number,
    wf_task_instance_login_user_id     varchar2(255 char),
    wf_task_instance_escalated         number,
    wf_task_instance_wfcomplete        number(1, 0),
    process_record_revision            number default 1 not null enable,
    wf_task_instance_due_notif_sent    number,
    wf_flag_task_step                  number(1, 0),
    wf_task_instance_job_running       number,
    wf_task_instance_async_job_pending number,
    entity_id                          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

create unique index halodb.gom_wf_task_instance_pk on
    halodb.gom_wf_task_instance (
        wf_task_instance_id
    );

alter table halodb.gom_wf_task_instance
    add constraint gom_wf_task_instance_pk
        primary key ( wf_task_instance_id )
            using index halodb.gom_wf_task_instance_pk enable;

alter table halodb.gom_wf_task_instance
    add constraint gom_wf_task_instance_processrecordid_nn check ( wf_task_processrecordid is not null ) enable;

