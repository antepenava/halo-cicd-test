-- liquibase formatted sql
-- changeset HALODB:1764329846980 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_incident_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_incident_deleted.sql:null:534a5b1b945bf55fabab0b82f7c9d5c3035b4a0e:create

create or replace editionable trigger halodb.trg_mir_incident_deleted before
    delete on halodb.mir_incident
    for each row
begin
    insert into mir_incident_delete_log (
        pk,
        mir_incident_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_incident_delete_log_pk.nextval,
               :old.mir_incident_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_incident_deleted enable;

