-- liquibase formatted sql
-- changeset HALODB:1764329825286 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_users_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_users_deleted.sql:null:9faecd207b8615672f9d05f2b0a9fd12406b47d2:create

create or replace editionable trigger halodb.trg_gom_users_deleted before
    delete on halodb.gom_users
    for each row
begin
    insert into gom_users_delete_log (
        pk,
        gom_users_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_users_delete_log_pk.nextval,
               :old.user_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_users_deleted enable;

