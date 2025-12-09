-- liquibase formatted sql
-- changeset HALODB:1764329823388 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_user_widgets_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_user_widgets_deleted.sql:null:5159d6d9d46ddbd304be37dd2f5f597d1d4fe352:create

create or replace editionable trigger halodb.trg_gom_user_widgets_deleted before
    delete on halodb.gom_user_widgets
    for each row
begin
    insert into gom_user_widgets_delete_log (
        pk,
        gom_user_widgets_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_user_widgets_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_user_widgets_deleted enable;

