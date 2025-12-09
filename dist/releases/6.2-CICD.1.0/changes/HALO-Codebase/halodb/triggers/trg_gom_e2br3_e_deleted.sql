-- liquibase formatted sql
-- changeset HALODB:1764329779336 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_e2br3_e_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_e2br3_e_deleted.sql:null:673e0c709c1e67909f4da47c67826e3efc04a937:create

create or replace editionable trigger halodb.trg_gom_e2br3_e_deleted before
    delete on halodb.gom_e2br3_e
    for each row
begin
    insert into gom_e2br3_e_delete_log (
        pk,
        gom_e2br3_e_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_e2br3_e_delete_log_pk.nextval,
               :old.id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_e2br3_e_deleted enable;

