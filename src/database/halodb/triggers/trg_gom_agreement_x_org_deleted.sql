create or replace editionable trigger halodb.trg_gom_agreement_x_org_deleted before
    delete on halodb.gom_agreement_x_org
    for each row
begin
    insert into gom_agreement_x_org_delete_log (
        pk,
        gom_agreement_x_org_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_agreement_x_org_delete_log_pk.nextval,
               :old.axo_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_agreement_x_org_deleted enable;


-- sqlcl_snapshot {"hash":"357388fe216c93e7136fb44f84f7c225aa8fd591","type":"TRIGGER","name":"TRG_GOM_AGREEMENT_X_ORG_DELETED","schemaName":"HALODB","sxml":""}