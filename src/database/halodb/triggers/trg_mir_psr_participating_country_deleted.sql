create or replace editionable trigger halodb.trg_mir_psr_participating_country_deleted before
    delete on halodb.mir_psr_participating_country
    for each row
begin
    insert into mir_psr_participating_country_delete_log (
        pk,
        mir_psr_participating_country_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_psr_participating_country_delete_log_pk.nextval,
               :old.mir_psr_participating_country_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_psr_participating_country_deleted enable;


-- sqlcl_snapshot {"hash":"d5e23e7a1f1cebe0aaad65103746a327169d1aee","type":"TRIGGER","name":"TRG_MIR_PSR_PARTICIPATING_COUNTRY_DELETED","schemaName":"HALODB","sxml":""}