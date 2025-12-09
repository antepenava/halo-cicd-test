-- liquibase formatted sql
-- changeset HALODB:1764329832193 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_soc_hlgt_comp_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_soc_hlgt_comp_deleted.sql:null:4cc7040e114545582579ea9643c1aa4c1d0287e3:create

create or replace editionable trigger halodb.trg_meddra_soc_hlgt_comp_deleted before
    delete on halodb.meddra_soc_hlgt_comp
    for each row
begin
    insert into meddra_soc_hlgt_comp_delete_log (
        pk,
        meddra_soc_hlgt_comp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_soc_hlgt_comp_delete_log_pk.nextval,
               :old.meddra_soc_hlgt_comp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_soc_hlgt_comp_deleted enable;

