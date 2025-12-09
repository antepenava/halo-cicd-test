-- liquibase formatted sql
-- changeset HALODB:1764329860008 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_similar_incidents_period_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_similar_incidents_period_deleted.sql:null:e67adc4c5da3da7caceef4ea886b8557c05f5b0c:create

create or replace editionable trigger halodb.trg_mir_similar_incidents_period_deleted before
    delete on halodb.mir_similar_incidents_period
    for each row
begin
    insert into mir_similar_incidents_period_delete_log (
        pk,
        mir_similar_incidents_period_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_similar_incidents_period_delete_log_pk.nextval,
               :old.mir_similar_incidents_period_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_similar_incidents_period_deleted enable;

