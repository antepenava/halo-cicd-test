create or replace editionable trigger halodb.trg_gom_e2br3_d_10_8_r_substance_deleted before
    delete on halodb.gom_e2br3_d_10_8_r_substance
    for each row
begin
    insert into gom_e2br3_d_10_8_r_substance_delete_log (
        pk,
        gom_e2br3_d_10_8_r_substance_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_d_10_8_r_substance_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_d_10_8_r_substance_deleted enable;


-- sqlcl_snapshot {"hash":"514fd65f9f585ef711b147a97f4ec0316c04c09a","type":"TRIGGER","name":"TRG_GOM_E2BR3_D_10_8_R_SUBSTANCE_DELETED","schemaName":"HALODB","sxml":""}