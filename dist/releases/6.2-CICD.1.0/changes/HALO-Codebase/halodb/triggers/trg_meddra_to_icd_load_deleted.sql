-- liquibase formatted sql
-- changeset HALODB:1764329832833 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_to_icd_load_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_to_icd_load_deleted.sql:null:7bbd490c050bc3746fbd537d8ef247a94d2bb47e:create

create or replace editionable trigger halodb.trg_meddra_to_icd_load_deleted before
    delete on halodb.meddra_to_icd_load
    for each row
begin
    insert into meddra_to_icd_load_delete_log (
        pk,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_to_icd_load_delete_log_pk.nextval,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_to_icd_load_deleted enable;

