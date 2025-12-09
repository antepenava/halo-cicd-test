create or replace editionable trigger halodb.trg_gom_search_configuration_deleted before
    delete on halodb.gom_search_configuration
    for each row
begin
    insert into gom_search_configuration_delete_log (
        pk,
        gom_search_configuration_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_search_configuration_delete_log_pk.nextval,
               :old.config_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_search_configuration_deleted enable;


-- sqlcl_snapshot {"hash":"cd3285e08d885aa14edacca81e9b65cb6f646895","type":"TRIGGER","name":"TRG_GOM_SEARCH_CONFIGURATION_DELETED","schemaName":"HALODB","sxml":""}