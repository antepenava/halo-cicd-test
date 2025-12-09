-- liquibase formatted sql
-- changeset HALODB:1764329824068 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_usergroups_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_usergroups_deleted.sql:null:54af9f7919775ce3081ccc07cc51ad2f7c1d095b:create

create or replace editionable trigger halodb.trg_gom_usergroups_deleted before
    delete on halodb.gom_usergroups
    for each row
begin
    insert into gom_usergroups_delete_log (
        pk,
        gom_usergroups_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_usergroups_delete_log_pk.nextval,
               :old.usergroup_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_usergroups_deleted enable;

