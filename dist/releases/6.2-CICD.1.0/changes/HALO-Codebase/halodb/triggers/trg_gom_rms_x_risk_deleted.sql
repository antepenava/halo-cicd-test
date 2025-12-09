-- liquibase formatted sql
-- changeset HALODB:1764329816060 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rms_x_risk_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rms_x_risk_deleted.sql:null:0ea046b011aead09c577d95307f7f0d3720eab31:create

create or replace editionable trigger halodb.trg_gom_rms_x_risk_deleted before
    delete on halodb.gom_rms_x_risk
    for each row
begin
    insert into gom_rms_x_risk_delete_log (
        pk,
        gom_rms_x_risk_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_rms_x_risk_delete_log_pk.nextval,
               :old.rxr_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_rms_x_risk_deleted enable;

