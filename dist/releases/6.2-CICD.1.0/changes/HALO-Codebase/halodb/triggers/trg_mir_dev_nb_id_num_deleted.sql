-- liquibase formatted sql
-- changeset HALODB:1764329836837 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_dev_nb_id_num_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_dev_nb_id_num_deleted.sql:null:660697178511cbc97afdee080569d639294b77dc:create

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

