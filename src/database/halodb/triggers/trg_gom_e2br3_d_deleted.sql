create or replace editionable trigger halodb.trg_gom_e2br3_d_deleted before
    delete on halodb.gom_e2br3_d
    for each row
begin
    insert into gom_e2br3_d_delete_log (
        pk,
        gom_e2br3_d_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_d_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_d_deleted enable;


-- sqlcl_snapshot {"hash":"015efc7b3c6f0a30d114b93156e743304f9ed90d","type":"TRIGGER","name":"TRG_GOM_E2BR3_D_DELETED","schemaName":"HALODB","sxml":""}