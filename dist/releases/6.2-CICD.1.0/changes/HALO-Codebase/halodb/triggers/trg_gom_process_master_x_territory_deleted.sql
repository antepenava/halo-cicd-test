-- liquibase formatted sql
-- changeset HALODB:1764329812686 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_x_territory_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_x_territory_deleted.sql:null:72bd16cff807dea67d1f2547b0535cef8014b080:create

create or replace editionable trigger halodb.trg_gom_process_master_x_territory_deleted before
    delete on halodb.gom_process_master_x_territory
    for each row
begin
    insert into gom_process_master_x_territory_delete_log (
        pk,
        gom_process_master_x_territory_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_process_master_x_territory_delete_log_pk.nextval,
               :old.gxt_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_process_master_x_territory_deleted enable;

