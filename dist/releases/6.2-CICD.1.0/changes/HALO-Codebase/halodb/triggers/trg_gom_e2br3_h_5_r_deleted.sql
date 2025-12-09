-- liquibase formatted sql
-- changeset HALODB:1764329800323 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_h_5_r_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_h_5_r_deleted.sql:null:dc4b2fa3e1a35bff0a858534cf54c9c2676334fc:create

create or replace editionable trigger halodb.trg_gom_e2br3_h_5_r_deleted before
    delete on halodb.gom_e2br3_h_5_r
    for each row
begin
    insert into gom_e2br3_h_5_r_delete_log (
        pk,
        gom_e2br3_h_5_r_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_h_5_r_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_h_5_r_deleted enable;

