create or replace editionable trigger halodb.trg_gom_e2br3_c_1_6_1_r_deleted before
    delete on halodb.gom_e2br3_c_1_6_1_r
    for each row
begin
    insert into gom_e2br3_c_1_6_1_r_delete_log (
        pk,
        gom_e2br3_c_1_6_1_r_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_c_1_6_1_r_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_c_1_6_1_r_deleted enable;


-- sqlcl_snapshot {"hash":"45e3e5d1461f1e56233a24a15d86a5cc498bd0cb","type":"TRIGGER","name":"TRG_GOM_E2BR3_C_1_6_1_R_DELETED","schemaName":"HALODB","sxml":""}