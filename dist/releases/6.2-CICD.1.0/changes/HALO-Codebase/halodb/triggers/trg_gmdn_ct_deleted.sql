-- liquibase formatted sql
-- changeset HALODB:1764329736379 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gmdn_ct_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gmdn_ct_deleted.sql:null:eb2daa5322be19c2493bcafba13dd980acf15b0d:create

create or replace editionable trigger halodb.trg_gmdn_ct_deleted before
    delete on halodb.gmdn_ct
    for each row
begin
    insert into gmdn_ct_delete_log (
        pk,
        gmdn_ct_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gmdn_ct_delete_log_pk.nextval,
               :old.gmdn_ct_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gmdn_ct_deleted enable;

