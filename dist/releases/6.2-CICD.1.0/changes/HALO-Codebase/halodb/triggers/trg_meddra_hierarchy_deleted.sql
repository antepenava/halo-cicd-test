-- liquibase formatted sql
-- changeset HALODB:1764329829245 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_meddra_hierarchy_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_meddra_hierarchy_deleted.sql:null:f9d0163327c2393282f3f28d6edf9347c633d583:create

create or replace editionable trigger halodb.trg_meddra_hierarchy_deleted before
    delete on halodb.meddra_hierarchy
    for each row
begin
    insert into meddra_hierarchy_delete_log (
        pk,
        meddra_hierarchy_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_meddra_hierarchy_delete_log_pk.nextval,
               :old.meddra_hierarchy_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_meddra_hierarchy_deleted enable;

