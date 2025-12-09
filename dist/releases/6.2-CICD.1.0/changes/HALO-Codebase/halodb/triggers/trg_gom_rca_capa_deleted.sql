-- liquibase formatted sql
-- changeset HALODB:1764329813578 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rca_capa_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rca_capa_deleted.sql:null:8c3b5dcbd8c6c5409b031b081338ff663f3c8032:create

create or replace editionable trigger halodb.trg_gom_rca_capa_deleted before
    delete on halodb.gom_rca_capa
    for each row
begin
    insert into gom_rca_capa_delete_log (
        pk,
        gom_rca_capa_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_rca_capa_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_rca_capa_deleted enable;

