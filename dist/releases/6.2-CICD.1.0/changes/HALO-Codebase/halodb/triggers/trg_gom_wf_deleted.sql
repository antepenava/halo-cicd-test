-- liquibase formatted sql
-- changeset HALODB:1764329826455 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_wf_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_wf_deleted.sql:null:fa111d865cd30cfb5b48ce6d6bee7e61bfd41c04:create

create or replace editionable trigger halodb.trg_gom_wf_deleted before
    delete on halodb.gom_wf
    for each row
begin
    insert into gom_wf_delete_log (
        pk,
        gom_wf_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_wf_delete_log_pk.nextval,
               :old.gom_wf_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_wf_deleted enable;

