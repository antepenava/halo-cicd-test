create or replace editionable trigger halodb.trg_mpd_sp_ing_last_modified before
    insert or update on halodb.mpd_sp_ing
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_sp_ing_last_modified enable;


-- sqlcl_snapshot {"hash":"5e39e0f68d5698503b0c353d838fc304dce6513c","type":"TRIGGER","name":"TRG_MPD_SP_ING_LAST_MODIFIED","schemaName":"HALODB","sxml":""}