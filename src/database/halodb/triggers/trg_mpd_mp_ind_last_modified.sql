create or replace editionable trigger halodb.trg_mpd_mp_ind_last_modified before
    insert or update on halodb.mpd_mp_ind
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_ind_last_modified enable;


-- sqlcl_snapshot {"hash":"4472bdc8aa9ba4613ad99770afe3f856cb0b4922","type":"TRIGGER","name":"TRG_MPD_MP_IND_LAST_MODIFIED","schemaName":"HALODB","sxml":""}