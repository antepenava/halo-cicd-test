-- liquibase formatted sql
-- changeset HALODB:1764329675696 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_wf_task_notifications.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_wf_task_notifications.sql:null:245396779c5e78bd1d198c89db7cb50eae87a0c3:create

create table halodb.gom_wf_task_notifications (
    id                      number default halo.gom_wf_task_notifications_seq.nextval not null enable,
    wf_id                   number,
    wf_task_id              number,
    usergroup_id            number,
    notify_creator          number,
    notify_assignee         number,
    where_clause            varchar2(4000 char),
    in_app_notification     number,
    notify_assign_group     number,
    type                    number,
    notification_message    varchar2(4000 char),
    mail_subject            varchar2(255 char),
    rerouted                number,
    routeback               number,
    last_modified_date      timestamp(6) default current_timestamp,
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    notify_master_org_only  number,
    ignore_task_role_access number,
    block_distribution      number default 0 not null enable
)
    parallel;

create unique index halodb.gom_wf_task_notifications_pk on
    halodb.gom_wf_task_notifications (
        id,
        entity_id
    );

alter table halodb.gom_wf_task_notifications
    add constraint gom_wf_task_notifications_pk
        primary key ( id,
                      entity_id )
            using index halodb.gom_wf_task_notifications_pk enable;

