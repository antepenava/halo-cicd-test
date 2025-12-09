-- liquibase formatted sql
-- changeset HALODB:1764329799108 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_device_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_device_deleted.sql:null:4408bf430b2c2fdd8c0a2c8da11ac73e4aafa941:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_device_deleted before
    delete on halodb.gom_e2br3_g_k_device
    for each row
begin
    insert into gom_e2br3_g_k_device_delete_log (
        pk,
        gom_e2br3_g_k_device_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_g_k_device_delete_log_pk.nextval,
               :old.gom_e2br3_g_k_device_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_g_k_device_deleted enable;

