-- liquibase formatted sql
-- changeset HALODB:1764329851732 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_pmcfpmpf_id_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_pmcfpmpf_id_deleted.sql:null:cc4feda635d85f44a9fc5ab89b3511067a0e4747:create

create or replace editionable trigger halodb.trg_mir_pmcfpmpf_id_deleted before
    delete on halodb.mir_pmcfpmpf_id
    for each row
begin
    insert into mir_pmcfpmpf_id_delete_log (
        pk,
        mir_pmcfpmpf_id_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_pmcfpmpf_id_delete_log_pk.nextval,
               :old.mir_pmcfpmpf_id_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_pmcfpmpf_id_deleted enable;

