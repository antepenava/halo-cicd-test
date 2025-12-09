-- liquibase formatted sql
-- changeset HALODB:1764329837572 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_dev_ukab_id_num_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_dev_ukab_id_num_deleted.sql:null:6559b2b7ef24cefd9cc0cb89b1ad02490f7aa62e:create

create or replace editionable trigger halodb.trg_mir_dev_ukab_id_num_deleted before
    delete on halodb.mir_dev_ukab_id_num
    for each row
begin
    insert into mir_dev_ukab_id_num_delete_log (
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp,
        mir_dev_ukab_id_num_id
    ) values ( :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp,
               :old.mir_dev_ukab_id_num_id );

end;
/

alter trigger halodb.trg_mir_dev_ukab_id_num_deleted enable;

