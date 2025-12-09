create or replace editionable trigger halodb.trg_mir_dev_distrib_country_deleted before
    delete on halodb.mir_dev_distrib_country
    for each row
begin
    insert into mir_dev_distrib_country_delete_log (
        pk,
        mir_dev_distrib_country_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_dev_distrib_country_delete_log_pk.nextval,
               :old.mir_dev_distrib_country_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_dev_distrib_country_deleted enable;


-- sqlcl_snapshot {"hash":"549f8b66dc87ee8ba02936d2a95db11845aee2cd","type":"TRIGGER","name":"TRG_MIR_DEV_DISTRIB_COUNTRY_DELETED","schemaName":"HALODB","sxml":""}