-- liquibase formatted sql
-- changeset HALODB:1764329837172 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_dev_ukab_cert_num_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_dev_ukab_cert_num_deleted.sql:null:db73fec9b68c1350df0e0f758069392595843cb1:create

create or replace editionable trigger halodb.trg_mir_dev_ukab_cert_num_deleted before
    delete on halodb.mir_dev_ukab_cert_num
    for each row
begin
    insert into mir_dev_ukab_cert_num_delete_log (
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp,
        mir_dev_ukab_cert_num_id
    ) values ( :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp,
               :old.mir_dev_ukab_cert_num_id );

end;
/

alter trigger halodb.trg_mir_dev_ukab_cert_num_deleted enable;

