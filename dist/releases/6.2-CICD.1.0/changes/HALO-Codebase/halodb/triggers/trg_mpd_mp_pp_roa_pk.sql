-- liquibase formatted sql
-- changeset HALODB:1764329872503 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_pp_roa_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_pp_roa_pk.sql:null:a95fa3c91a85f969a08b4626023321c384de2fd8:create

create or replace editionable trigger halodb.trg_mpd_mp_pp_roa_pk before
    insert on halodb.mpd_mp_pp_roa
    for each row
begin
    if :new.mpd_mp_pp_roa_id is null then
        :new.mpd_mp_pp_roa_id := halo.seq_mpd_mp_pp_roa_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_pp_roa_pk enable;

