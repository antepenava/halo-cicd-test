-- liquibase formatted sql
-- changeset HALODB:1764329739499 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_agreements_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_agreements_deleted.sql:null:5b816a98ef23c2267fe6afdc3b231cfdffae7fa4:create

create or replace editionable trigger halodb.trg_gom_agreements_deleted before
    delete on halodb.gom_agreements
    for each row
begin
    insert into gom_agreements_delete_log (
        pk,
        gom_agreements_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_agreements_delete_log_pk.nextval,
               :old.gom_agreements_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_agreements_deleted enable;

