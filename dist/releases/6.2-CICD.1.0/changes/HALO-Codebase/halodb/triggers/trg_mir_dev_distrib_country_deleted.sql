-- liquibase formatted sql
-- changeset HALODB:1764329836185 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_dev_distrib_country_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_dev_distrib_country_deleted.sql:null:674c5f5464943d6a700ee8786be1347581d749b8:create

create or replace editionable trigger halodb.trg_mir_dev_distrib_country_deleted before
    delete on halodb.mir_dev_distrib_country
    for each row
begin
    insert into mir_dev_distrib_country_delete_log (
        pk,
        mir_dev_distrib_country_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_dev_distrib_country_delete_log_pk.nextval,
               :old.mir_dev_distrib_country_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_dev_distrib_country_deleted enable;

