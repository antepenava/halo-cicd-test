-- liquibase formatted sql
-- changeset HALODB:1764329740591 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_attachment_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_attachment_deleted.sql:null:336f972016934e2df4db23f50df32e137f95d9b4:create

create or replace editionable trigger halodb.trg_gom_attachment_deleted before
    delete on halodb.gom_attachment
    for each row
begin
    insert into gom_attachment_delete_log (
        pk,
        gom_attachment_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_attachment_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_attachment_deleted enable;

