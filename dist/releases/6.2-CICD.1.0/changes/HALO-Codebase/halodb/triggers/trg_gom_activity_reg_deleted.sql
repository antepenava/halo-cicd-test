-- liquibase formatted sql
-- changeset HALODB:1764329737226 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_activity_reg_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_activity_reg_deleted.sql:null:0e648c7331d3237ce5830b3421ccf0715b116d20:create

create or replace editionable trigger halodb.trg_gom_activity_reg_deleted before
    delete on halodb.gom_activity_reg
    for each row
begin
    insert into gom_activity_reg_delete_log (
        pk,
        gom_activity_reg_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_activity_reg_delete_log_pk.nextval,
               :old.activity_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_activity_reg_deleted enable;

