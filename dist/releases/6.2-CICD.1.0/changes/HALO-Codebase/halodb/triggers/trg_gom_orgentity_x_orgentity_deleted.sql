-- liquibase formatted sql
-- changeset HALODB:1764329806840 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentity_x_orgentity_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentity_x_orgentity_deleted.sql:null:c8881022c8f825c2a36dbeab13a233114db6ba9c:create

create or replace editionable trigger halodb.trg_gom_orgentity_x_orgentity_deleted before
    delete on halodb.gom_orgentity_x_orgentity
    for each row
begin
    insert into gom_orgentity_x_orgentity_delete_log (
        pk,
        gom_orgentity_x_orgentity_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_orgentity_x_orgentity_delete_log_pk.nextval,
               :old.oxo_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_orgentity_x_orgentity_deleted enable;

