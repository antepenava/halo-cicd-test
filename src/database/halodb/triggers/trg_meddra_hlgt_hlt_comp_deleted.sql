create or replace editionable trigger halodb.trg_meddra_hlgt_hlt_comp_deleted before
    delete on halodb.meddra_hlgt_hlt_comp
    for each row
begin
    insert into meddra_hlgt_hlt_comp_delete_log (
        pk,
        meddra_hlgt_hlt_comp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_hlgt_hlt_comp_delete_log_pk.nextval,
               :old.meddra_hlgt_hlt_comp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_hlgt_hlt_comp_deleted enable;


-- sqlcl_snapshot {"hash":"40deba7fbf685f95a647955757a191b5ab8dc7ed","type":"TRIGGER","name":"TRG_MEDDRA_HLGT_HLT_COMP_DELETED","schemaName":"HALODB","sxml":""}