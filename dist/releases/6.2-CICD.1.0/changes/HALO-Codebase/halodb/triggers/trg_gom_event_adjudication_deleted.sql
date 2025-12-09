-- liquibase formatted sql
-- changeset HALODB:1764329801492 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_event_adjudication_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_event_adjudication_deleted.sql:null:a2d85a020765382a730f0f1bdb3398886fd333c7:create

create or replace editionable trigger halodb.trg_gom_event_adjudication_deleted before
    delete on halodb.gom_event_adjudication
    for each row
begin
    insert into gom_event_adjudication_delete_log (
        pk,
        gom_event_adjudication_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_event_adjudication_delete_log_pk.nextval,
               :old.gom_event_adjudication_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_event_adjudication_deleted enable;

