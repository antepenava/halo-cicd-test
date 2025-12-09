-- liquibase formatted sql
-- changeset HALODB:1764329854189 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_psr_participating_country_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_psr_participating_country_deleted.sql:null:4bdca33581e0830eacdee70725697877184f375b:create

create or replace editionable trigger halodb.trg_mir_psr_participating_country_deleted before
    delete on halodb.mir_psr_participating_country
    for each row
begin
    insert into mir_psr_participating_country_delete_log (
        pk,
        mir_psr_participating_country_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_psr_participating_country_delete_log_pk.nextval,
               :old.mir_psr_participating_country_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_psr_participating_country_deleted enable;

