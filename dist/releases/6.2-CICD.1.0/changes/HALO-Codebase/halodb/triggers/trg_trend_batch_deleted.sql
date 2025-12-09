-- liquibase formatted sql
-- changeset HALODB:1764329882792 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_trend_batch_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_trend_batch_deleted.sql:null:279336e88ecbcd4b3e2b7a619e3535898ab4f3e0:create

create or replace editionable trigger halodb.trg_trend_batch_deleted before
    delete on halodb.trend_batch
    for each row
begin
    insert into trend_batch_delete_log (
        pk,
        trend_batch_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_trend_batch_delete_log_pk.nextval,
               :old.trend_batch_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_trend_batch_deleted enable;

