create or replace editionable trigger halodb.trg_mir_dev_nb_cert_num_deleted before
    delete on halodb.mir_dev_nb_cert_num
    for each row
begin
    insert into mir_dev_nb_cert_num_delete_log (
        pk,
        mir_dev_nb_cert_num_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_dev_nb_cert_num_delete_log_pk.nextval,
               :old.mir_dev_nb_cert_num_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_dev_nb_cert_num_deleted enable;


-- sqlcl_snapshot {"hash":"3068232c0ffdafd419a4f9b49480c5e810e2c39a","type":"TRIGGER","name":"TRG_MIR_DEV_NB_CERT_NUM_DELETED","schemaName":"HALODB","sxml":""}