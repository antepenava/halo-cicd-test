create or replace editionable trigger halodb.trg_meddra_release_deleted before
    delete on halodb.meddra_release
    for each row
begin
    insert into meddra_release_delete_log (
        pk,
        meddra_release_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_release_delete_log_pk.nextval,
               :old.meddra_release_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_release_deleted enable;


-- sqlcl_snapshot {"hash":"d4f900315c7d3e9d7a26ad4165ebee500b93dc28","type":"TRIGGER","name":"TRG_MEDDRA_RELEASE_DELETED","schemaName":"HALODB","sxml":""}