create or replace editionable trigger halodb.trg_gom_study_deleted before
    delete on halodb.gom_study
    for each row
begin
    insert into gom_study_delete_log (
        pk,
        gom_study_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_study_delete_log_pk.nextval,
               :old.gom_study_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_study_deleted enable;


-- sqlcl_snapshot {"hash":"a8461a512ec1581d7801c67496f293dae47a8334","type":"TRIGGER","name":"TRG_GOM_STUDY_DELETED","schemaName":"HALODB","sxml":""}