create or replace editionable trigger halodb.trg_gom_process_master_x_territory_deleted before
    delete on halodb.gom_process_master_x_territory
    for each row
begin
    insert into gom_process_master_x_territory_delete_log (
        pk,
        gom_process_master_x_territory_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_process_master_x_territory_delete_log_pk.nextval,
               :old.gxt_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_process_master_x_territory_deleted enable;


-- sqlcl_snapshot {"hash":"c37e75eb5c90c94a189670eea4f57c578579abe6","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_X_TERRITORY_DELETED","schemaName":"HALODB","sxml":""}