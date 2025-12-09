-- liquibase formatted sql
-- changeset HALODB:1764329807213 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentity_x_study_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentity_x_study_deleted.sql:null:9824cdd31f00858424c9e9a9d1a26e36efc86caf:create

create or replace editionable trigger halodb.trg_gom_orgentity_x_study_deleted before
    delete on halodb.gom_orgentity_x_study
    for each row
begin
    insert into gom_orgentity_x_study_delete_log (
        pk,
        gom_orgentity_x_study_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_orgentity_x_study_delete_log_pk.nextval,
               :old.oxs_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_orgentity_x_study_deleted enable;

