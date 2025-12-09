create or replace editionable trigger halodb.trg_gom_rca_capa_deleted before
    delete on halodb.gom_rca_capa
    for each row
begin
    insert into gom_rca_capa_delete_log (
        pk,
        gom_rca_capa_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_rca_capa_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_rca_capa_deleted enable;


-- sqlcl_snapshot {"hash":"7722768c30ac17498420902e8ed97d55fe085cec","type":"TRIGGER","name":"TRG_GOM_RCA_CAPA_DELETED","schemaName":"HALODB","sxml":""}