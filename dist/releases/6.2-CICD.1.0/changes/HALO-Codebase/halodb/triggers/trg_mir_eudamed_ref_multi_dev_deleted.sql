-- liquibase formatted sql
-- changeset HALODB:1764329845393 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_eudamed_ref_multi_dev_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_eudamed_ref_multi_dev_deleted.sql:null:92fc3f1624be1041687b513ebef5b71e35ae6072:create

create or replace editionable trigger halodb.trg_mir_eudamed_ref_multi_dev_deleted before
    delete on halodb.mir_eudamed_ref_multi_dev
    for each row
begin
    insert into mir_eudamed_ref_multi_dev_delete_log (
        pk,
        mir_eudamed_ref_multi_dev_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_eudamed_ref_multi_dev_delete_log_pk.nextval,
               :old.mir_eudamed_ref_multi_dev_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_eudamed_ref_multi_dev_deleted enable;

