-- liquibase formatted sql
-- changeset HALODB:1764329745111 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_dev_mfr_inv_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_dev_mfr_inv_deleted.sql:null:b0d1363fc6f7f58d9d64630f430d1b996db2a637:create

create or replace editionable trigger halodb.trg_gom_dev_mfr_inv_deleted before
    delete on halodb.gom_dev_mfr_inv
    for each row
begin
    insert into gom_dev_mfr_inv_delete_log (
        pk,
        gom_dev_mfr_inv_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_dev_mfr_inv_delete_log_pk.nextval,
               :old.gom_dev_mfr_inv_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_dev_mfr_inv_deleted enable;

