-- liquibase formatted sql
-- changeset HALODB:1764329766152 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_d_10_8_r_substance_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_d_10_8_r_substance_deleted.sql:null:f14cfe6f6de2176abb9cd7d149a9f6ba69f669e1:create

create or replace editionable trigger halodb.trg_gom_e2br3_d_10_8_r_substance_deleted before
    delete on halodb.gom_e2br3_d_10_8_r_substance
    for each row
begin
    insert into gom_e2br3_d_10_8_r_substance_delete_log (
        pk,
        gom_e2br3_d_10_8_r_substance_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_d_10_8_r_substance_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_d_10_8_r_substance_deleted enable;

