create or replace editionable trigger halodb.trg_mpd_sp_link_pi_last_modified before
    insert or update on halodb.mpd_sp_link_pi
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_sp_link_pi_last_modified enable;


-- sqlcl_snapshot {"hash":"c94fae47307f0505cad0661b1cbfcc132a497874","type":"TRIGGER","name":"TRG_MPD_SP_LINK_PI_LAST_MODIFIED","schemaName":"HALODB","sxml":""}