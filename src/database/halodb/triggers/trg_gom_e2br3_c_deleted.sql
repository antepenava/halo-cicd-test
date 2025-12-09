create or replace editionable trigger halodb.trg_gom_e2br3_c_deleted before
    delete on halodb.gom_e2br3_c
    for each row
begin
    insert into gom_e2br3_c_delete_log (
        pk,
        gom_e2br3_c_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_c_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_c_deleted enable;


-- sqlcl_snapshot {"hash":"2e37899d044bdceb394d1f619f5deea9df1a7f14","type":"TRIGGER","name":"TRG_GOM_E2BR3_C_DELETED","schemaName":"HALODB","sxml":""}