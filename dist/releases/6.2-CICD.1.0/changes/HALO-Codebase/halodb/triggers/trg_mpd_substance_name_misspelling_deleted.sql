-- liquibase formatted sql
-- changeset HALODB:1764329877483 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_substance_name_misspelling_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_substance_name_misspelling_deleted.sql:null:651995cc6ebd1b967a220c0f71c108885b3370ca:create

create or replace editionable trigger halodb.trg_mpd_substance_name_misspelling_deleted before
    delete on halodb.mpd_substance_name_misspelling
    for each row
begin
    insert into mpd_substance_name_misspelling_delete_log (
        pk,
        mpd_substance_name_misspelling_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_substance_name_misspelling_delete_log_pk.nextval,
               :old.mpd_substance_name_misspelling_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_substance_name_misspelling_deleted enable;

