-- liquibase formatted sql
-- changeset HALODB:1764329819506 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_search_configuration_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_search_configuration_deleted.sql:null:578c232951b59508aefad37a3d9bbcb835cdb59f:create

create or replace editionable trigger halodb.trg_gom_search_configuration_deleted before
    delete on halodb.gom_search_configuration
    for each row
begin
    insert into gom_search_configuration_delete_log (
        pk,
        gom_search_configuration_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_search_configuration_delete_log_pk.nextval,
               :old.config_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_search_configuration_deleted enable;

