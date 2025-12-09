-- liquibase formatted sql
-- changeset HALODB:1764329675921 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_wf_task_notifications_load.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_wf_task_notifications_load.sql:null:b231854e5d58f0136dd98717b6800f79a01b3f23:create

create table halodb.gom_wf_task_notifications_load (
    id                      number not null enable,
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
    last_modified_date      timestamp(6),
    entity_id               number not null enable,
    notify_master_org_only  number,
    ignore_task_role_access number,
    block_distribution      number not null enable
);

