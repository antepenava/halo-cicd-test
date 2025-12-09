create or replace editionable trigger halodb.trg_gmdn_term_deleted before
    delete on halodb.gmdn_term
    for each row
begin
    insert into gmdn_term_delete_log (
        pk,
        gmdn_term_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gmdn_term_delete_log_pk.nextval,
               :old.gmdn_term_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gmdn_term_deleted enable;


-- sqlcl_snapshot {"hash":"d94c51152fb448caf4a75e107a4a47f3af536c8a","type":"TRIGGER","name":"TRG_GMDN_TERM_DELETED","schemaName":"HALODB","sxml":""}