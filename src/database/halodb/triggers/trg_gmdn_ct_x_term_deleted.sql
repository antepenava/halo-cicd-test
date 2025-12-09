create or replace editionable trigger halodb.trg_gmdn_ct_x_term_deleted before
    delete on halodb.gmdn_ct_x_term
    for each row
begin
    insert into gmdn_ct_x_term_delete_log (
        pk,
        gmdn_ct_x_term_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gmdn_ct_x_term_delete_log_pk.nextval,
               :old.gmdn_ct_x_term_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gmdn_ct_x_term_deleted enable;


-- sqlcl_snapshot {"hash":"f87df0883836fd3f6c9fee996ea659b0aec95668","type":"TRIGGER","name":"TRG_GMDN_CT_X_TERM_DELETED","schemaName":"HALODB","sxml":""}