-- liquibase formatted sql
-- changeset HALODB:1764329813953 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_risk_x_rmm_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_risk_x_rmm_deleted.sql:null:ae4abe994eb12b50c5cbfae9998a8da7b57e6a46:create

create or replace editionable trigger halodb.trg_gom_risk_x_rmm_deleted before
    delete on halodb.gom_risk_x_rmm
    for each row
begin
    insert into gom_risk_x_rmm_delete_log (
        pk,
        gom_risk_x_rmm_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_risk_x_rmm_delete_log_pk.nextval,
               :old.rxr_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_risk_x_rmm_deleted enable;

