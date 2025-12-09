-- liquibase formatted sql
-- changeset HALODB:1764329830586 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_low_level_term_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_low_level_term_deleted.sql:null:dac1ac293ce6243e406f0c6516e4154d7644978f:create

create or replace editionable trigger halodb.trg_meddra_low_level_term_deleted before
    delete on halodb.meddra_low_level_term
    for each row
begin
    insert into meddra_low_level_term_delete_log (
        pk,
        meddra_low_level_term_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_low_level_term_delete_log_pk.nextval,
               :old.meddra_low_level_term_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_low_level_term_deleted enable;

