create or replace editionable trigger halodb.trg_mpd_st_pharm_form_last_modified before
    insert or update on halodb.mpd_st_pharm_form
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_st_pharm_form_last_modified disable;


-- sqlcl_snapshot {"hash":"f77210f5301d05136c89ad2a72b4ebf16c2d299a","type":"TRIGGER","name":"TRG_MPD_ST_PHARM_FORM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}