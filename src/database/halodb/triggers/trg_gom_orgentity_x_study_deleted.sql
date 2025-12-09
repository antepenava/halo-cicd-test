create or replace editionable trigger halodb.trg_gom_orgentity_x_study_deleted before
    delete on halodb.gom_orgentity_x_study
    for each row
begin
    insert into gom_orgentity_x_study_delete_log (
        pk,
        gom_orgentity_x_study_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_orgentity_x_study_delete_log_pk.nextval,
               :old.oxs_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_orgentity_x_study_deleted enable;


-- sqlcl_snapshot {"hash":"443af0222556f30432d3b0424239771db239cc60","type":"TRIGGER","name":"TRG_GOM_ORGENTITY_X_STUDY_DELETED","schemaName":"HALODB","sxml":""}