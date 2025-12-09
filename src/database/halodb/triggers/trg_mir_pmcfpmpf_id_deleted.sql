create or replace editionable trigger halodb.trg_mir_pmcfpmpf_id_deleted before
    delete on halodb.mir_pmcfpmpf_id
    for each row
begin
    insert into mir_pmcfpmpf_id_delete_log (
        pk,
        mir_pmcfpmpf_id_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_pmcfpmpf_id_delete_log_pk.nextval,
               :old.mir_pmcfpmpf_id_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_pmcfpmpf_id_deleted enable;


-- sqlcl_snapshot {"hash":"69f2300dfe1fbde8e4b0dd131e1056fedcf47bd2","type":"TRIGGER","name":"TRG_MIR_PMCFPMPF_ID_DELETED","schemaName":"HALODB","sxml":""}