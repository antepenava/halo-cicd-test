-- liquibase formatted sql
-- changeset HALODB:1764329832557 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_synonym_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_synonym_deleted.sql:null:3b35696fbb8ae08f862cc7a20ae0b2fc77ac2dbb:create

create or replace editionable trigger halodb.trg_meddra_synonym_deleted before
    delete on halodb.meddra_synonym
    for each row
begin
    insert into meddra_synonym_delete_log (
        pk,
        meddra_synonym_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_synonym_delete_log_pk.nextval,
               :old.meddra_synonym_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_synonym_deleted enable;

