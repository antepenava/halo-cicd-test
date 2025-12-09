create or replace editionable trigger halodb.trg_gmdn_ct_deleted before
    delete on halodb.gmdn_ct
    for each row
begin
    insert into gmdn_ct_delete_log (
        pk,
        gmdn_ct_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gmdn_ct_delete_log_pk.nextval,
               :old.gmdn_ct_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gmdn_ct_deleted enable;


-- sqlcl_snapshot {"hash":"3012c1dcdbe61f22be17f37e5100edd5fe32f965","type":"TRIGGER","name":"TRG_GMDN_CT_DELETED","schemaName":"HALODB","sxml":""}