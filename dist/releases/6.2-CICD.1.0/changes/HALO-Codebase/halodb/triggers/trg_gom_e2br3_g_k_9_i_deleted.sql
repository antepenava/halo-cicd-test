-- liquibase formatted sql
-- changeset HALODB:1764329787526 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_g_k_9_i_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_g_k_9_i_deleted.sql:null:1f8b7a1e3e1a7ba21f520f7da1763d5194b7f572:create

create or replace editionable trigger halodb.trg_gom_e2br3_g_k_9_i_deleted before
    delete on halodb.gom_e2br3_g_k_9_i
    for each row
begin
    insert into gom_e2br3_g_k_9_i_delete_log (
        pk,
        gom_e2br3_g_k_9_i_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_g_k_9_i_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_g_k_9_i_deleted enable;

