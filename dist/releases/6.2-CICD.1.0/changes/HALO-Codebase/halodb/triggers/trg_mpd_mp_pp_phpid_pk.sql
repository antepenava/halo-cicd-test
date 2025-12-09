-- liquibase formatted sql
-- changeset HALODB:1764329872159 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_pp_phpid_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_pp_phpid_pk.sql:null:244efc43e3653aaa406b0ca21a7cbb3f83f296ea:create

create or replace editionable trigger halodb.trg_mpd_mp_pp_phpid_pk before
    insert on halodb.mpd_mp_pp_phpid
    for each row
begin
    if :new.mpd_mp_pp_phpid_id is null then
        :new.mpd_mp_pp_phpid_id := halo.seq_mpd_mp_pp_phpid_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_pp_phpid_pk enable;

