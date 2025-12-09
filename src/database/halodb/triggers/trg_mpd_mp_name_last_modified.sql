create or replace editionable trigger halodb.trg_mpd_mp_name_last_modified before
    insert or update on halodb.mpd_mp_name
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_name_last_modified disable;


-- sqlcl_snapshot {"hash":"534440b031ae5f5ea97850214216b50924997b56","type":"TRIGGER","name":"TRG_MPD_MP_NAME_LAST_MODIFIED","schemaName":"HALODB","sxml":""}