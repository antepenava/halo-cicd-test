create or replace editionable trigger halodb.trg_gom_agreements_deleted before
    delete on halodb.gom_agreements
    for each row
begin
    insert into gom_agreements_delete_log (
        pk,
        gom_agreements_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_agreements_delete_log_pk.nextval,
               :old.gom_agreements_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_agreements_deleted enable;


-- sqlcl_snapshot {"hash":"ab6b92c62cc482dee63df661e32f4194eac25e7f","type":"TRIGGER","name":"TRG_GOM_AGREEMENTS_DELETED","schemaName":"HALODB","sxml":""}