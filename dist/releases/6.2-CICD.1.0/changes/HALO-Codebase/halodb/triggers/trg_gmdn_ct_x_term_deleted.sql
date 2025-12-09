-- liquibase formatted sql
-- changeset HALODB:1764329736735 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gmdn_ct_x_term_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gmdn_ct_x_term_deleted.sql:null:c2afe42d29218634194cbf190e3b5cd0b52ba3bb:create

create or replace editionable trigger halodb.trg_gmdn_ct_x_term_deleted before
    delete on halodb.gmdn_ct_x_term
    for each row
begin
    insert into gmdn_ct_x_term_delete_log (
        pk,
        gmdn_ct_x_term_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gmdn_ct_x_term_delete_log_pk.nextval,
               :old.gmdn_ct_x_term_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gmdn_ct_x_term_deleted enable;

