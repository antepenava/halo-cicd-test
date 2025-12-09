-- liquibase formatted sql
-- changeset HALODB:1764329821481 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_template_parameters_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_template_parameters_deleted.sql:null:feb6a2e34dd9d0aa9b8ced64c196adf9b260763e:create

create or replace editionable trigger halodb.trg_gom_template_parameters_deleted before
    delete on halodb.gom_template_parameters
    for each row
begin
    insert into gom_template_parameters_delete_log (
        pk,
        gom_template_parameters_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_template_parameters_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_template_parameters_deleted enable;

