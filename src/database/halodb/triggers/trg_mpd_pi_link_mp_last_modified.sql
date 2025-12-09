create or replace editionable trigger halodb.trg_mpd_pi_link_mp_last_modified before
    insert or update on halodb.mpd_pi_link_mp
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_pi_link_mp_last_modified enable;


-- sqlcl_snapshot {"hash":"8fbc34a5dad34d8df558e71c8b90eec71b226f65","type":"TRIGGER","name":"TRG_MPD_PI_LINK_MP_LAST_MODIFIED","schemaName":"HALODB","sxml":""}