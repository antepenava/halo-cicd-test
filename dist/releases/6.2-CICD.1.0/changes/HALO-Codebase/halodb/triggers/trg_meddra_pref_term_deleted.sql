-- liquibase formatted sql
-- changeset HALODB:1764329830759 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_pref_term_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_pref_term_deleted.sql:null:4d845d84df669861c534d7c4f620869fee72ba36:create

create or replace editionable trigger halodb.trg_meddra_pref_term_deleted before
    delete on halodb.meddra_pref_term
    for each row
begin
    insert into meddra_pref_term_delete_log (
        pk,
        meddra_pref_term_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_pref_term_delete_log_pk.nextval,
               :old.meddra_pref_term_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_pref_term_deleted enable;

