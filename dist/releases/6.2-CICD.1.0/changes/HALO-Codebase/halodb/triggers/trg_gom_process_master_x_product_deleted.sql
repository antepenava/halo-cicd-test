-- liquibase formatted sql
-- changeset HALODB:1764329812133 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_x_product_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_x_product_deleted.sql:null:bc5eba9db09d04acf5d8891b2676b38e2afb40df:create

create or replace editionable trigger halodb.trg_gom_process_master_x_product_deleted before
    delete on halodb.gom_process_master_x_product
    for each row
begin
    insert into gom_process_master_x_product_delete_log (
        pk,
        gom_process_master_x_product_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_process_master_x_product_delete_log_pk.nextval,
               :old.oxp_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_process_master_x_product_deleted enable;

