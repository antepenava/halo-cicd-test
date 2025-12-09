create or replace editionable trigger halodb.trg_gom_activity_reg_deleted before
    delete on halodb.gom_activity_reg
    for each row
begin
    insert into gom_activity_reg_delete_log (
        pk,
        gom_activity_reg_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_activity_reg_delete_log_pk.nextval,
               :old.activity_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_activity_reg_deleted enable;


-- sqlcl_snapshot {"hash":"079f5804c14476ec55e48b2066f7b69bf98dab5a","type":"TRIGGER","name":"TRG_GOM_ACTIVITY_REG_DELETED","schemaName":"HALODB","sxml":""}