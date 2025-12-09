create or replace editionable trigger halodb.trg_gom_data_load_templates_deleted before
    delete on halodb.gom_data_load_templates
    for each row
begin
    insert into gom_data_load_templates_delete_log (
        pk,
        gom_data_load_templates_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_data_load_templates_delete_log_pk.nextval,
               :old.gom_data_load_templates_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_data_load_templates_deleted enable;


-- sqlcl_snapshot {"hash":"37883a0669e73e992a3845ac3bc57fec396212fe","type":"TRIGGER","name":"TRG_GOM_DATA_LOAD_TEMPLATES_DELETED","schemaName":"HALODB","sxml":""}