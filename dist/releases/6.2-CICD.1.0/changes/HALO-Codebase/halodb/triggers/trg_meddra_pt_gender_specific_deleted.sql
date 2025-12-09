-- liquibase formatted sql
-- changeset HALODB:1764329830928 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_pt_gender_specific_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_pt_gender_specific_deleted.sql:null:e6a0d276f3b83bff1064c5c42c01a7edc02472bc:create

create or replace editionable trigger halodb.trg_meddra_pt_gender_specific_deleted before
    delete on halodb.meddra_pt_gender_specific
    for each row
begin
    insert into meddra_pt_gender_specific_delete_log (
        pk,
        meddra_pt_gender_specific_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_pt_gender_specific_delete_log_pk.nextval,
               :old.meddra_pt_gender_specific_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_pt_gender_specific_deleted enable;

