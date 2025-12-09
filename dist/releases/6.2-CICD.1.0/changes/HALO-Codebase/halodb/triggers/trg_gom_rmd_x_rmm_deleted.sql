-- liquibase formatted sql
-- changeset HALODB:1764329814809 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rmd_x_rmm_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rmd_x_rmm_deleted.sql:null:7331f9e61cc4734b843e775b7b2ccb99eb722af7:create

create or replace editionable trigger halodb.trg_gom_rmd_x_rmm_deleted before
    delete on halodb.gom_rmd_x_rmm
    for each row
begin
    insert into gom_rmd_x_rmm_delete_log (
        pk,
        gom_rmd_x_rmm_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_rmd_x_rmm_delete_log_pk.nextval,
               :old.rxr_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_rmd_x_rmm_deleted enable;

