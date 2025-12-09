-- liquibase formatted sql
-- changeset HALODB:1764329818954 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_schedule_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_schedule_deleted.sql:null:3bafe81aadd38ea612ae5c66475c21cd56df83b0:create

create or replace editionable trigger halodb.trg_gom_schedule_deleted before
    delete on halodb.gom_schedule
    for each row
begin
    insert into gom_schedule_delete_log (
        pk,
        gom_schedule_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_schedule_delete_log_pk.nextval,
               :old.schedule_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_schedule_deleted enable;

