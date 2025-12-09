-- liquibase formatted sql
-- changeset HALODB:1764329872760 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_prev_dev_prd_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_prev_dev_prd_pk.sql:null:a8e117cd35d8f7829bc9004cf19d765c3be7e75c:create

create or replace editionable trigger halodb.trg_mpd_mp_prev_dev_prd_pk before
    insert on halodb.mpd_mp_prev_dev_prd
    for each row
begin
    if :new.mpd_mp_prev_dev_prd_id is null then
        :new.mpd_mp_prev_dev_prd_id := halo.seq_mpd_mp_prev_dev_prd_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_prev_dev_prd_pk enable;

