create or replace editionable trigger halodb.trg_gom_orgentity_x_orgentity_deleted before
    delete on halodb.gom_orgentity_x_orgentity
    for each row
begin
    insert into gom_orgentity_x_orgentity_delete_log (
        pk,
        gom_orgentity_x_orgentity_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_orgentity_x_orgentity_delete_log_pk.nextval,
               :old.oxo_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_orgentity_x_orgentity_deleted enable;


-- sqlcl_snapshot {"hash":"3ea9d9648f9e1f46f144179bc23409b923c7f6be","type":"TRIGGER","name":"TRG_GOM_ORGENTITY_X_ORGENTITY_DELETED","schemaName":"HALODB","sxml":""}