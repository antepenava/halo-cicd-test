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


-- sqlcl_snapshot {"hash":"3123370351e674b03bfe9abadc457330cf71b575","type":"TRIGGER","name":"TRG_GOM_LV_DELETED","schemaName":"HALODB","sxml":""}