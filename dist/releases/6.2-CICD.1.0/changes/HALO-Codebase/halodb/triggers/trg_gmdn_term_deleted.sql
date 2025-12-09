-- liquibase formatted sql
-- changeset HALODB:1764329736910 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gmdn_term_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gmdn_term_deleted.sql:null:2aa570ba1d06521b531256cdcefd170929a9afb7:create

create or replace editionable trigger halodb.trg_gmdn_term_deleted before
    delete on halodb.gmdn_term
    for each row
begin
    insert into gmdn_term_delete_log (
        pk,
        gmdn_term_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gmdn_term_delete_log_pk.nextval,
               :old.gmdn_term_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gmdn_term_deleted enable;

