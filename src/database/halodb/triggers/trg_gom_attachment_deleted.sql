create or replace editionable trigger halodb.trg_gom_attachment_deleted before
    delete on halodb.gom_attachment
    for each row
begin
    insert into gom_attachment_delete_log (
        pk,
        gom_attachment_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_attachment_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_attachment_deleted enable;


-- sqlcl_snapshot {"hash":"62a7fd4b2a5f598d903176100894664504330918","type":"TRIGGER","name":"TRG_GOM_ATTACHMENT_DELETED","schemaName":"HALODB","sxml":""}