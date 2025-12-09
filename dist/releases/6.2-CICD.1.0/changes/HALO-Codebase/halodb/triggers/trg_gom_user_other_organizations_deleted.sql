-- liquibase formatted sql
-- changeset HALODB:1764329823068 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_user_other_organizations_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_user_other_organizations_deleted.sql:null:aaa2f159dce9f6400a3905c488b552d5d3db6c58:create

create or replace editionable trigger halodb.trg_gom_user_other_organizations_deleted before
    delete on halodb.gom_user_other_organizations
    for each row
begin
    insert into gom_user_other_organizations_delete_log (
        pk,
        gom_user_other_organizations_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_user_other_organizations_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_user_other_organizations_deleted enable;

