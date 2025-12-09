-- liquibase formatted sql
-- changeset HALODB:1764329825654 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_users_in_groups_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_users_in_groups_deleted.sql:null:b41018ac0b6f9e502640dc801adc070c51adc2b9:create

create or replace editionable trigger halodb.trg_gom_users_in_groups_deleted before
    delete on halodb.gom_users_in_groups
    for each row
begin
    insert into gom_users_in_groups_delete_log (
        pk,
        gom_users_in_groups_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_users_in_groups_delete_log_pk.nextval,
               :old.users_in_groups_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_users_in_groups_deleted enable;

