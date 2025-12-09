-- liquibase formatted sql
-- changeset HALODB:1764329832387 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_soc_term_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_soc_term_deleted.sql:null:8c755799f30b4c56784a470adf799149e801fcbe:create

create or replace editionable trigger halodb.trg_meddra_soc_term_deleted before
    delete on halodb.meddra_soc_term
    for each row
begin
    insert into meddra_soc_term_delete_log (
        pk,
        meddra_soc_term_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_soc_term_delete_log_pk.nextval,
               :old.meddra_soc_term_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_soc_term_deleted enable;

