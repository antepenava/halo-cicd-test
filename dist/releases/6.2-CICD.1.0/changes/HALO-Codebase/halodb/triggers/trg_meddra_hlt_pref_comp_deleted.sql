-- liquibase formatted sql
-- changeset HALODB:1764329830053 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_hlt_pref_comp_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_hlt_pref_comp_deleted.sql:null:5530de381602ea1b0a0b098e6cfacddc74a7a776:create

create or replace editionable trigger halodb.trg_meddra_hlt_pref_comp_deleted before
    delete on halodb.meddra_hlt_pref_comp
    for each row
begin
    insert into meddra_hlt_pref_comp_delete_log (
        pk,
        meddra_hlt_pref_comp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_hlt_pref_comp_delete_log_pk.nextval,
               :old.meddra_hlt_pref_comp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_hlt_pref_comp_deleted enable;

