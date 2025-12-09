-- liquibase formatted sql
-- changeset HALODB:1764329871751 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_pp_ing_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_pp_ing_deleted.sql:null:829fbca9af1ca8b3382292a63013baf705904479:create

create or replace editionable trigger halodb.trg_mpd_mp_pp_ing_deleted before
    delete on halodb.mpd_mp_pp_ing
    for each row
begin
    insert into mpd_mp_pp_ing_delete_log (
        pk,
        mpd_mp_pp_ing_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_mp_pp_ing_delete_log_pk.nextval,
               :old.mpd_mp_pp_ing_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_mp_pp_ing_deleted enable;

