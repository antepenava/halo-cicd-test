-- liquibase formatted sql
-- changeset HALODB:1764329791232 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_deleted.sql:null:b25c6e7101442c6c206e74fe7e98f606996395ad:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_deleted before
    delete on halodb.gom_e2br3_g_k
    for each row
begin
    insert into gom_e2br3_g_k_delete_log (
        pk,
        gom_e2br3_g_k_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_g_k_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_g_k_deleted enable;

