-- liquibase formatted sql
-- changeset HALODB:1764329829699 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_hlgt_hlt_comp_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_hlgt_hlt_comp_deleted.sql:null:8cfe66e78e22596fdb971a7d0519ea895e05816e:create

create or replace editionable trigger halodb.trg_meddra_hlgt_hlt_comp_deleted before
    delete on halodb.meddra_hlgt_hlt_comp
    for each row
begin
    insert into meddra_hlgt_hlt_comp_delete_log (
        pk,
        meddra_hlgt_hlt_comp_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_hlgt_hlt_comp_delete_log_pk.nextval,
               :old.meddra_hlgt_hlt_comp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_hlgt_hlt_comp_deleted enable;

