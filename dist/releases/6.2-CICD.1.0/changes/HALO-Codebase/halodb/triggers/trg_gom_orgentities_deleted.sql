-- liquibase formatted sql
-- changeset HALODB:1764329806262 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentities_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentities_deleted.sql:null:02ef4344d8c9970e7560a6788d626bc30b3faacb:create

create or replace editionable trigger halodb.trg_gom_orgentities_deleted before
    delete on halodb.gom_orgentities
    for each row
begin
    insert into gom_orgentities_delete_log (
        pk,
        gom_orgentities_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_orgentities_delete_log_pk.nextval,
               :old.gom_orgentities_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_orgentities_deleted enable;

