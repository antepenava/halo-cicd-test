-- liquibase formatted sql
-- changeset HALODB:1764329821680 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_templates_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_templates_deleted.sql:null:ac4dd026f05c03ebd028b91ec43138f1db8c6164:create

create or replace editionable trigger halodb.trg_gom_templates_deleted before
    delete on halodb.gom_templates
    for each row
begin
    insert into gom_templates_delete_log (
        pk,
        gom_templates_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_templates_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_templates_deleted enable;

