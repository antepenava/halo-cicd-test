-- liquibase formatted sql
-- changeset HALODB:1764329815658 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rms_x_product_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rms_x_product_deleted.sql:null:c036b61214d69464b4af9d865a65ad49a6293a86:create

create or replace editionable trigger halodb.trg_gom_rms_x_product_deleted before
    delete on halodb.gom_rms_x_product
    for each row
begin
    insert into gom_rms_x_product_delete_log (
        pk,
        gom_rms_x_product_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_rms_x_product_delete_log_pk.nextval,
               :old.rxp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_rms_x_product_deleted enable;

