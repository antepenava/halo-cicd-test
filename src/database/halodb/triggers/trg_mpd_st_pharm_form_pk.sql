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


-- sqlcl_snapshot {"hash":"bd2b1e83b5e5b1002848f97a27688326fe9c112b","type":"TRIGGER","name":"TRG_MPD_ST_PHARM_FORM_PK","schemaName":"HALODB","sxml":""}