-- liquibase formatted sql
-- changeset HALODB:1764329803286 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_lv_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_lv_deleted.sql:null:55df40b7f8612a963deb1ab6fee7c1c4220435d1:create

create or replace editionable trigger halodb.trg_gom_lv_deleted before
    delete on halodb.gom_lv
    for each row
begin
    insert into gom_lv_delete_log (
        pk,
        lv_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_lv_delete_log_pk.nextval,
               :old.lv_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_lv_deleted enable;

