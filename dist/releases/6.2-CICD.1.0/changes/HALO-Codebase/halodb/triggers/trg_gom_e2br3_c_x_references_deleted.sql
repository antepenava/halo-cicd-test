-- liquibase formatted sql
-- changeset HALODB:1764329762598 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_c_x_references_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_c_x_references_deleted.sql:null:03fdde8780531cba9a5091fee6d625747426baaa:create

create or replace editionable trigger halodb.trg_gom_e2br3_c_x_references_deleted before
    delete on halodb.gom_e2br3_c_x_references
    for each row
begin
    insert into gom_e2br3_c_x_references_delete_log (
        pk,
        gom_e2br3_c_x_references_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_c_x_references_delete_log_pk.nextval,
               :old.gom_e2br3_c_x_references_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_c_x_references_deleted enable;

