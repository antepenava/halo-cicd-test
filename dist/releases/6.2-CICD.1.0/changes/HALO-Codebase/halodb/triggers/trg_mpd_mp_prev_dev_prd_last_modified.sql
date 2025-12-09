-- liquibase formatted sql
-- changeset HALODB:1764329872676 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_mp_prev_dev_prd_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_mp_prev_dev_prd_last_modified.sql:null:b41ff758c3852f130006a828f8ea0e2dbbe7e3e2:create

create or replace editionable trigger halodb.trg_mpd_mp_prev_dev_prd_last_modified before
    insert or update on halodb.mpd_mp_prev_dev_prd
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_prev_dev_prd_last_modified enable;

