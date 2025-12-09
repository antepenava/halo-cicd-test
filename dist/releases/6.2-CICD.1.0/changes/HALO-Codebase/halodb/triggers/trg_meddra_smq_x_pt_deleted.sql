-- liquibase formatted sql
-- changeset HALODB:1764329832001 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_smq_x_pt_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_smq_x_pt_deleted.sql:null:294a7e0854f976f04a055cd047f5c11703239f84:create

create or replace editionable trigger halodb.trg_meddra_smq_x_pt_deleted before
    delete on halodb.meddra_smq_x_pt
    for each row
begin
    insert into meddra_smq_x_pt_delete_log (
        pk,
        meddra_smq_x_pt_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_smq_x_pt_delete_log_pk.nextval,
               :old.meddra_smq_x_pt_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_smq_x_pt_deleted enable;

