-- liquibase formatted sql
-- changeset HALODB:1764329876156 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_st_pharm_form_pk.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_st_pharm_form_pk.sql:null:511a8fafb7f443587c8a3aba579c016263ccbba6:create

create or replace editionable trigger halodb.trg_mpd_st_pharm_form_pk before
    insert on halodb.mpd_st_pharm_form
    for each row
begin
    if :new.mpd_st_pharm_form_id is null then
        :new.mpd_st_pharm_form_id := halo.seq_mpd_st_pharm_form_pk.nextval;
    end if;

    if :new.created_date is null then
        :new.created_date := current_timestamp;
    end if;

end;
/

alter trigger halodb.trg_mpd_st_pharm_form_pk disable;

