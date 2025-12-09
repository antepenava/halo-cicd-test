-- liquibase formatted sql
-- changeset HALODB:1764329814405 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rmd_x_risk_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rmd_x_risk_deleted.sql:null:5cd7300b4c429877130ea04fda5da5b3ceeb6fae:create

create or replace editionable trigger halodb.trg_gom_rmd_x_risk_deleted before
    delete on halodb.gom_rmd_x_risk
    for each row
begin
    insert into gom_rmd_x_risk_delete_log (
        pk,
        gom_rmd_x_risk_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_rmd_x_risk_delete_log_pk.nextval,
               :old.rxr_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_rmd_x_risk_deleted enable;

