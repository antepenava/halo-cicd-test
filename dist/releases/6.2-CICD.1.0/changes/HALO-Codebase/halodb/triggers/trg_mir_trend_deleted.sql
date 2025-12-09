-- liquibase formatted sql
-- changeset HALODB:1764329860596 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_trend_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_trend_deleted.sql:null:8c44608878af5a1a08376e464465072997d42337:create

create or replace editionable trigger halodb.trg_mir_trend_deleted before
    delete on halodb.mir_trend
    for each row
begin
    insert into mir_trend_delete_log (
        pk,
        mir_trend_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_trend_delete_log_pk.nextval,
               :old.mir_trend_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_trend_deleted enable;

