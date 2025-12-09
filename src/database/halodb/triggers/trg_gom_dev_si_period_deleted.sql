create or replace editionable trigger halodb.trg_gom_dev_si_period_deleted before
    delete on halodb.gom_dev_si_period
    for each row
begin
    insert into gom_dev_si_period_delete_log (
        pk,
        gom_dev_si_period_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_dev_si_period_delete_log_pk.nextval,
               :old.gom_dev_si_period_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_dev_si_period_deleted enable;


-- sqlcl_snapshot {"hash":"25422396ca07f268a7bd6bb6d8bd23eb7651e4be","type":"TRIGGER","name":"TRG_GOM_DEV_SI_PERIOD_DELETED","schemaName":"HALODB","sxml":""}