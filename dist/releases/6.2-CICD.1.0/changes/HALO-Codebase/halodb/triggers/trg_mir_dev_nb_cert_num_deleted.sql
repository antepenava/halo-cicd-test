-- liquibase formatted sql
-- changeset HALODB:1764329836488 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_dev_nb_cert_num_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_dev_nb_cert_num_deleted.sql:null:436b34e93a23f57e718a3631ea97746010a84b7b:create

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

