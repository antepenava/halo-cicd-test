-- liquibase formatted sql
-- changeset HALODB:1764329830415 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_intl_ord_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_intl_ord_deleted.sql:null:afc95042db96fd0969e0c6751ce4296e7592fc34:create

create or replace editionable trigger halodb.trg_meddra_intl_ord_deleted before
    delete on halodb.meddra_intl_ord
    for each row
begin
    insert into meddra_intl_ord_delete_log (
        pk,
        meddra_intl_ord_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_intl_ord_delete_log_pk.nextval,
               :old.meddra_intl_ord_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_intl_ord_deleted enable;

