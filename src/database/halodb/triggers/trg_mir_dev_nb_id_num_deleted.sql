create or replace editionable trigger halodb.trg_mir_dev_nb_id_num_deleted before
    delete on halodb.mir_dev_nb_id_num
    for each row
begin
    insert into mir_dev_nb_id_num_delete_log (
        pk,
        mir_dev_nb_id_num_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_dev_nb_id_num_delete_log_pk.nextval,
               :old.mir_dev_nb_id_num_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_dev_nb_id_num_deleted enable;


-- sqlcl_snapshot {"hash":"fa4e3bf7e4a721992bbe88df6b1caac06b242db6","type":"TRIGGER","name":"TRG_MIR_DEV_NB_ID_NUM_DELETED","schemaName":"HALODB","sxml":""}