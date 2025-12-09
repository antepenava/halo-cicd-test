-- liquibase formatted sql
-- changeset HALODB:1764329762074 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_deleted.sql:null:28f4e75b2f039ec7a96d6936dd7b4c9f361fa4f3:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_deleted before
    delete on halodb.gom_e2br3_c
    for each row
begin
    insert into gom_e2br3_c_delete_log (
        pk,
        gom_e2br3_c_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_c_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_c_deleted enable;

