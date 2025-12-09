-- liquibase formatted sql
-- changeset HALODB:1764329869803 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_package_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_package_pk.sql:null:657662f33db00be14b677955a8400a3c701a57e9:create

create or replace editionable trigger halodb.trg_mpd_mp_package_pk before
    insert on halodb.mpd_mp_package
    for each row
begin
    if :new.mpd_mp_package_id is null then
        :new.mpd_mp_package_id := halo.seq_mpd_mp_package_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_package_pk enable;

