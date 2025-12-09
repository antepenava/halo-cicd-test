-- liquibase formatted sql
-- changeset HALODB:1764329865865 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_ind_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_ind_pk.sql:null:94bde9bb93bbd0d7c6a60bd5821ef81000cea350:create

create or replace editionable trigger halodb.trg_mpd_mp_ind_pk before
    insert on halodb.mpd_mp_ind
    for each row
begin
    if :new.mpd_mp_ind_id is null then
        :new.mpd_mp_ind_id := halo.seq_mpd_mp_ind_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_ind_pk enable;

