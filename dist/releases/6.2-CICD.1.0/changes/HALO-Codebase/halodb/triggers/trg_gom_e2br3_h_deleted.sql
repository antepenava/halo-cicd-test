-- liquibase formatted sql
-- changeset HALODB:1764329800739 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_h_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_h_deleted.sql:null:eed0c95f3fb0e8636801d66c52f5bdcefd744268:create

create or replace editionable trigger halodb.trg_gom_e2br3_h_deleted before
    delete on halodb.gom_e2br3_h
    for each row
begin
    insert into gom_e2br3_h_delete_log (
        pk,
        gom_e2br3_h_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_h_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_h_deleted enable;

