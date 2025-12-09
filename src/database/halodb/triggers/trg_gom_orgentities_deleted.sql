create or replace editionable trigger halodb.trg_gom_orgentities_deleted before
    delete on halodb.gom_orgentities
    for each row
begin
    insert into gom_orgentities_delete_log (
        pk,
        gom_orgentities_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_orgentities_delete_log_pk.nextval,
               :old.gom_orgentities_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_orgentities_deleted enable;


-- sqlcl_snapshot {"hash":"a03ebd774535f54b15930c645c7a29a12b87eb68","type":"TRIGGER","name":"TRG_GOM_ORGENTITIES_DELETED","schemaName":"HALODB","sxml":""}