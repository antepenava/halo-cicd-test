-- liquibase formatted sql
-- changeset HALODB:1764329849355 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_mfr_ref_fsca_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_mfr_ref_fsca_deleted.sql:null:e72227f15429b5bceb8bc39978f2cc35ffad9689:create

create or replace editionable trigger halodb.trg_mir_mfr_ref_fsca_deleted before
    delete on halodb.mir_mfr_ref_fsca
    for each row
begin
    insert into mir_mfr_ref_fsca_delete_log (
        pk,
        mir_mfr_ref_fsca_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_mfr_ref_fsca_delete_log_pk.nextval,
               :old.mir_mfr_ref_fsca_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_mfr_ref_fsca_deleted enable;

