create or replace editionable trigger halodb.trg_mpd_pi_last_modified before
    insert or update on halodb.mpd_pi
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_pi_last_modified enable;


-- sqlcl_snapshot {"hash":"6dfe9097b3b3cdee46cfd5578243d418955aad12","type":"TRIGGER","name":"TRG_MPD_PI_LAST_MODIFIED","schemaName":"HALODB","sxml":""}