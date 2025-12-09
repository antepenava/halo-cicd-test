-- liquibase formatted sql
-- changeset HALODB:1764329741017 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_capa_x_group_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_capa_x_group_deleted.sql:null:2c49badc0de0cdf02027f704af26e88dbf5f7f31:create

create or replace editionable trigger halodb.trg_gom_capa_x_group_deleted before
    delete on halodb.gom_capa_x_group
    for each row
begin
    insert into gom_capa_x_group_delete_log (
        pk,
        gom_capa_x_group_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_capa_x_group_delete_log_pk.nextval,
               :old.cxg_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_capa_x_group_deleted enable;

