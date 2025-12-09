create or replace editionable trigger halodb.trg_gom_e2br3_d_9_4_r_deleted before
    delete on halodb.gom_e2br3_d_9_4_r
    for each row
begin
    insert into gom_e2br3_d_9_4_r_delete_log (
        pk,
        gom_e2br3_d_9_4_r_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_d_9_4_r_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_d_9_4_r_deleted enable;


-- sqlcl_snapshot {"hash":"2c107c0332def845fa5214adcc0a2ae52b05dcb2","type":"TRIGGER","name":"TRG_GOM_E2BR3_D_9_4_R_DELETED","schemaName":"HALODB","sxml":""}