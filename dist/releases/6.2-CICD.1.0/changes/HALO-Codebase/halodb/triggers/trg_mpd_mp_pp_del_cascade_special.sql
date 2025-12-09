-- liquibase formatted sql
-- changeset HALODB:1764329870276 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_pp_del_cascade_special.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_pp_del_cascade_special.sql:null:0f6cf378c4385b8e1753e6aeb6b040f36d99fb52:create

create or replace editionable trigger halodb.trg_mpd_mp_pp_del_cascade_special before
    delete on halodb.mpd_mp_pp
    for each row
declare
    pragma autonomous_transaction;
begin
    delete from mpd_sp_link_mp_pp
    where
        mpd_mp_pp_id = :old.mpd_mp_pp_id;

    delete from mpd_mp_pp_ing
    where
        mpd_mp_pp_id = :old.mpd_mp_pp_id;

    delete from mpd_mp_pp_roa
    where
        mpd_mp_pp_id = :old.mpd_mp_pp_id;

    commit;
end;
/

alter trigger halodb.trg_mpd_mp_pp_del_cascade_special disable;

