create or replace editionable trigger halodb.trg_mpd_mp_license_last_modified before
    insert or update on halodb.mpd_mp_license
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_license_last_modified disable;


-- sqlcl_snapshot {"hash":"54eeb1d3991159a160c7d1ad728e00d30e0cd6d6","type":"TRIGGER","name":"TRG_MPD_MP_LICENSE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}