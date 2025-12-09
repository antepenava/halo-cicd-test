-- liquibase formatted sql
-- changeset HALODB:1764329868063 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_license_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_license_pk.sql:null:f916e7869c651e1e5f93f70042498a73c07e4d9a:create

create or replace editionable trigger halodb.trg_mpd_mp_license_pk before
    insert on halodb.mpd_mp_license
    for each row
begin
    if :new.mpd_mp_license_id is null then
        :new.mpd_mp_license_id := halo.seq_mpd_mp_license_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_license_pk disable;

