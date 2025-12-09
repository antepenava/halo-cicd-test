create or replace editionable trigger halodb.trg_gom_dev_similar_incidents_deleted before
    delete on halodb.gom_dev_similar_incidents
    for each row
begin
    insert into gom_dev_similar_incidents_delete_log (
        pk,
        gom_dev_similar_incidents_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_dev_similar_incidents_delete_log_pk.nextval,
               :old.gom_dev_similar_incidents_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_dev_similar_incidents_deleted enable;


-- sqlcl_snapshot {"hash":"9a0f41750465b6a4e8f9593c02453718af3bb2cc","type":"TRIGGER","name":"TRG_GOM_DEV_SIMILAR_INCIDENTS_DELETED","schemaName":"HALODB","sxml":""}