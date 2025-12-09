create or replace editionable trigger halodb.trg_mpd_pi_misspelling_last_modified before
    insert or update on halodb.mpd_pi_misspelling
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_pi_misspelling_last_modified enable;


-- sqlcl_snapshot {"hash":"c129e505eb37a5627236d26a1170999dc870e96d","type":"TRIGGER","name":"TRG_MPD_PI_MISSPELLING_LAST_MODIFIED","schemaName":"HALODB","sxml":""}