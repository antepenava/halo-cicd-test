-- liquibase formatted sql
-- changeset HALODB:1764329828603 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_imdrf_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_imdrf_deleted.sql:null:aa83845088a0fd9f6bffc8cf85f41152494c2f21:create

create or replace editionable trigger halodb.trg_imdrf_deleted before
    delete on halodb.imdrf
    for each row
begin
    insert into imdrf_delete_log (
        pk,
        imdrf_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_imdrf_delete_log_pk.nextval,
               :old.imdrf_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_imdrf_deleted enable;

