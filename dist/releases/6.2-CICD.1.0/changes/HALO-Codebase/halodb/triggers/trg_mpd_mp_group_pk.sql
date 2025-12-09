-- liquibase formatted sql
-- changeset HALODB:1764329865629 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_group_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_group_pk.sql:null:550028d5ac8f2c7794f64263c2f1be41daad0759:create

create or replace editionable trigger halodb.trg_mpd_mp_group_pk before
    insert on halodb.mpd_mp_group
    for each row
begin
    if :new.mpd_mp_group_id is null then
        :new.mpd_mp_group_id := halo.seq_mpd_mp_group_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_group_pk disable;

