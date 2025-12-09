-- liquibase formatted sql
-- changeset HALODB:1764329862832 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_atc_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_atc_pk.sql:null:889c2a96a0b1c062fb4fec40a808d95a0e97bc5e:create

create or replace editionable trigger halodb.trg_mpd_mp_atc_pk before
    insert on halodb.mpd_mp_atc
    for each row
begin
    if :new.mpd_mp_atc_id is null then
        :new.mpd_mp_atc_id := halo.seq_mpd_mp_atc_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_atc_pk disable;

