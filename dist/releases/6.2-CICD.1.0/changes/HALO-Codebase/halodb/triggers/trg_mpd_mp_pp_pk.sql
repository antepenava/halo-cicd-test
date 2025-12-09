-- liquibase formatted sql
-- changeset HALODB:1764329872247 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_pp_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_pp_pk.sql:null:06edbf80aeb776fe0aa15673a01a18dd210dab19:create

create or replace editionable trigger halodb.trg_mpd_mp_pp_pk before
    insert on halodb.mpd_mp_pp
    for each row
begin
    if :new.mpd_mp_pp_id is null then
        :new.mpd_mp_pp_id := halo.seq_mpd_mp_pp_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_pp_pk disable;

