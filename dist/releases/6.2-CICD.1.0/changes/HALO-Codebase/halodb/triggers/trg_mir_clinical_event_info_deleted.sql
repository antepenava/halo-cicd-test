-- liquibase formatted sql
-- changeset HALODB:1764329835380 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_clinical_event_info_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_clinical_event_info_deleted.sql:null:d167cfbaba9b4881750a3163d8f276c48956f537:create

create or replace editionable trigger halodb.trg_mir_clinical_event_info_deleted before
    delete on halodb.mir_clinical_event_info
    for each row
begin
    insert into mir_clinical_event_info_delete_log (
        pk,
        mir_clinical_event_info_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_clinical_event_info_delete_log_pk.nextval,
               :old.mir_clinical_event_info_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_clinical_event_info_deleted enable;

