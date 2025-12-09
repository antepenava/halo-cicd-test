create or replace editionable trigger halodb.trg_mpd_pi_inspecific_term_last_modified before
    insert or update on halodb.mpd_pi_inspecific_term
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_pi_inspecific_term_last_modified enable;


-- sqlcl_snapshot {"hash":"430a94a2d0a14e527d82ea7884b3951e78edceef","type":"TRIGGER","name":"TRG_MPD_PI_INSPECIFIC_TERM_LAST_MODIFIED","schemaName":"HALODB","sxml":""}