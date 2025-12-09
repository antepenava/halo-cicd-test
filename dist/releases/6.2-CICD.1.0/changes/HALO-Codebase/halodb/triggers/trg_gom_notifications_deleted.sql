-- liquibase formatted sql
-- changeset HALODB:1764329805597 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_notifications_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_notifications_deleted.sql:null:454706bb5738b87f17db3ee7e530781f0a4a2daa:create

create or replace editionable trigger halodb.trg_gom_notifications_deleted before
    delete on halodb.gom_notifications
    for each row
begin
    insert into gom_notifications_delete_log (
        pk,
        gom_notifications_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_notifications_delete_log_pk.nextval,
               :old.gom_notifications_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_notifications_deleted enable;

