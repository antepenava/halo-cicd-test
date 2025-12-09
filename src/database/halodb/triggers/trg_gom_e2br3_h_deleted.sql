create or replace editionable trigger halodb.trg_gom_e2br3_h_deleted before
    delete on halodb.gom_e2br3_h
    for each row
begin
    insert into gom_e2br3_h_delete_log (
        pk,
        gom_e2br3_h_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_h_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_h_deleted enable;


-- sqlcl_snapshot {"hash":"79955d4fa2205dc832f598b35d08e56c0cd7f931","type":"TRIGGER","name":"TRG_GOM_E2BR3_H_DELETED","schemaName":"HALODB","sxml":""}