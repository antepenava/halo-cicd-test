-- liquibase formatted sql
-- changeset HALODB:1764329859197 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_similar_incidents_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_similar_incidents_deleted.sql:null:1c7d633ba39d9069b00dea83fdd7620db4bb29e5:create

create or replace editionable trigger halodb.trg_mir_similar_incidents_deleted before
    delete on halodb.mir_similar_incidents
    for each row
begin
    insert into mir_similar_incidents_delete_log (
        pk,
        mir_similar_incidents_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_similar_incidents_delete_log_pk.nextval,
               :old.mir_similar_incidents_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_similar_incidents_deleted enable;

