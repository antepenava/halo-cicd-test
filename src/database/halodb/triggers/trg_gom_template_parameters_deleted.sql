create or replace editionable trigger halodb.trg_gom_template_parameters_deleted before
    delete on halodb.gom_template_parameters
    for each row
begin
    insert into gom_template_parameters_delete_log (
        pk,
        gom_template_parameters_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_template_parameters_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_template_parameters_deleted enable;


-- sqlcl_snapshot {"hash":"917b6de3cecb726b84fd0f80f68aa861a313f180","type":"TRIGGER","name":"TRG_GOM_TEMPLATE_PARAMETERS_DELETED","schemaName":"HALODB","sxml":""}