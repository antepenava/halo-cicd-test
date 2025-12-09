-- liquibase formatted sql
-- changeset HALODB:1764329829882 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_hlgt_pref_term_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_hlgt_pref_term_deleted.sql:null:e6d80b6a41eee275bd60274e10c99ac037059299:create

create or replace editionable trigger halodb.trg_meddra_hlgt_pref_term_deleted before
    delete on halodb.meddra_hlgt_pref_term
    for each row
begin
    insert into meddra_hlgt_pref_term_delete_log (
        pk,
        meddra_hlgt_pref_term_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_hlgt_pref_term_delete_log_pk.nextval,
               :old.meddra_hlgt_pref_term_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_hlgt_pref_term_deleted enable;

