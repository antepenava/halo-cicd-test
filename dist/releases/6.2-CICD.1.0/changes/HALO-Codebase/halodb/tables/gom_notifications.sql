-- liquibase formatted sql
-- changeset HALODB:1764329664878 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_notifications.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_notifications.sql:null:7f322901063cb0f4e3eda0d138a93df55a52ddb1:create

create table halodb.gom_notifications (
    notif_id             number,
    master_id            number,
    master_revision      number,
    recipient            varchar2(255 char),
    sent_timestamp       timestamp(6),
    group_id             number,
    last_modified_date   timestamp(6) default current_timestamp,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_notifications_id number default ( halo.gom_notifications_seq.nextval ) not null enable
)
    parallel;

alter table halodb.gom_notifications
    add constraint gom_notifications_master_id_nn check ( master_id is not null ) enable;

