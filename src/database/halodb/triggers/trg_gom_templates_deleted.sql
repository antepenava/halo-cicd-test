create or replace editionable trigger halodb.trg_gom_templates_deleted before
    delete on halodb.gom_templates
    for each row
begin
    insert into gom_templates_delete_log (
        pk,
        gom_templates_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_templates_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_templates_deleted enable;


-- sqlcl_snapshot {"hash":"343a269a85f1ff025355c114d718ce0ad92ccaf4","type":"TRIGGER","name":"TRG_GOM_TEMPLATES_DELETED","schemaName":"HALODB","sxml":""}