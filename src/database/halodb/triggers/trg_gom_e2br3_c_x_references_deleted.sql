create or replace editionable trigger halodb.trg_gom_e2br3_c_x_references_deleted before
    delete on halodb.gom_e2br3_c_x_references
    for each row
begin
    insert into gom_e2br3_c_x_references_delete_log (
        pk,
        gom_e2br3_c_x_references_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_c_x_references_delete_log_pk.nextval,
               :old.gom_e2br3_c_x_references_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_c_x_references_deleted enable;


-- sqlcl_snapshot {"hash":"c9dfbdb29d0646cd4a20badbb45d512f9768e7cf","type":"TRIGGER","name":"TRG_GOM_E2BR3_C_X_REFERENCES_DELETED","schemaName":"HALODB","sxml":""}