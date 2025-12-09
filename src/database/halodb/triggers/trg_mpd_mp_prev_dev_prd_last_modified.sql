create or replace editionable trigger halodb.trg_mpd_mp_prev_dev_prd_last_modified before
    insert or update on halodb.mpd_mp_prev_dev_prd
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_prev_dev_prd_last_modified enable;


-- sqlcl_snapshot {"hash":"1257cb0a5bd07eb263f29c28b0dcd2fffa04ce4f","type":"TRIGGER","name":"TRG_MPD_MP_PREV_DEV_PRD_LAST_MODIFIED","schemaName":"HALODB","sxml":""}