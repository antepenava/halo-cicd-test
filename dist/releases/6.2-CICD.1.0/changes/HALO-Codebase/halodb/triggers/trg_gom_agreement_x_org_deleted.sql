-- liquibase formatted sql
-- changeset HALODB:1764329737567 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_agreement_x_org_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_agreement_x_org_deleted.sql:null:d4c0187925d5dfedf2d20115824bdad941e2f568:create

create or replace editionable trigger halodb.trg_gom_agreement_x_org_deleted before
    delete on halodb.gom_agreement_x_org
    for each row
begin
    insert into gom_agreement_x_org_delete_log (
        pk,
        gom_agreement_x_org_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_agreement_x_org_delete_log_pk.nextval,
               :old.axo_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_agreement_x_org_deleted enable;

