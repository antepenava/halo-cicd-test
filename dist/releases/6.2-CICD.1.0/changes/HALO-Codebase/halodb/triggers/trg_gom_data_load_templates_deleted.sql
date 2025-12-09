-- liquibase formatted sql
-- changeset HALODB:1764329743143 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_data_load_templates_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_data_load_templates_deleted.sql:null:2bc6135191793dd04275f105a692794cd3d96efe:create

create or replace editionable trigger halodb.trg_gom_data_load_templates_deleted before
    delete on halodb.gom_data_load_templates
    for each row
begin
    insert into gom_data_load_templates_delete_log (
        pk,
        gom_data_load_templates_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_data_load_templates_delete_log_pk.nextval,
               :old.gom_data_load_templates_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_data_load_templates_deleted enable;

