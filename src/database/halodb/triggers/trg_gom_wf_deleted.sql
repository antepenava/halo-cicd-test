create or replace editionable trigger halodb.trg_gom_wf_deleted before
    delete on halodb.gom_wf
    for each row
begin
    insert into gom_wf_delete_log (
        pk,
        gom_wf_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_wf_delete_log_pk.nextval,
               :old.gom_wf_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_wf_deleted enable;


-- sqlcl_snapshot {"hash":"d5a7701314e84ec0a5512ad49db4de2a114d0860","type":"TRIGGER","name":"TRG_GOM_WF_DELETED","schemaName":"HALODB","sxml":""}