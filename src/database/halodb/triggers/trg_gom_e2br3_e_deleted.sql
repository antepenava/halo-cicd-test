create or replace editionable trigger halodb.trg_gom_e2br3_e_deleted before
    delete on halodb.gom_e2br3_e
    for each row
begin
    insert into gom_e2br3_e_delete_log (
        pk,
        gom_e2br3_e_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_e_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_e_deleted enable;


-- sqlcl_snapshot {"hash":"3f350bb5dba3d1ebdc6b3ae3c161f24d5ea70127","type":"TRIGGER","name":"TRG_GOM_E2BR3_E_DELETED","schemaName":"HALODB","sxml":""}