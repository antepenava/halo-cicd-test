-- liquibase formatted sql
-- changeset HALODB:1764329748142 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_dev_similar_incidents_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_dev_similar_incidents_deleted.sql:null:e78315cb0a0a0743f3d2c84d4eb4b61573898430:create

create or replace editionable trigger halodb.trg_gom_dev_similar_incidents_deleted before
    delete on halodb.gom_dev_similar_incidents
    for each row
begin
    insert into gom_dev_similar_incidents_delete_log (
        pk,
        gom_dev_similar_incidents_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_dev_similar_incidents_delete_log_pk.nextval,
               :old.gom_dev_similar_incidents_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_dev_similar_incidents_deleted enable;

