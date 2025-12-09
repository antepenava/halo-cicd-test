create or replace editionable trigger halodb.trg_gom_lv_metadata_deleted before
    delete on halodb.gom_lv_metadata
    for each row
begin
    insert into gom_lv_metadata_delete_log (
        pk,
        gom_lv_metadata_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_lv_metadata_delete_log_pk.nextval,
               :old.gom_lv_metadata_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_lv_metadata_deleted enable;


-- sqlcl_snapshot {"hash":"bd71df81636bd82a542047967d5e7c431bd70a6d","type":"TRIGGER","name":"TRG_GOM_LV_METADATA_DELETED","schemaName":"HALODB","sxml":""}