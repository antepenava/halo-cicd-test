create or replace editionable trigger halodb.trg_gom_e2br3_d_10_7_1_r_deleted before
    delete on halodb.gom_e2br3_d_10_7_1_r
    for each row
begin
    insert into gom_e2br3_d_10_7_1_r_delete_log (
        pk,
        gom_e2br3_d_10_7_1_r_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_d_10_7_1_r_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_d_10_7_1_r_deleted enable;


-- sqlcl_snapshot {"hash":"ec38c2c14a9d312bbf5d74a191a4de62ab92bb6e","type":"TRIGGER","name":"TRG_GOM_E2BR3_D_10_7_1_R_DELETED","schemaName":"HALODB","sxml":""}