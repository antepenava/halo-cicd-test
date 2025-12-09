create or replace editionable trigger halodb.trg_mpd_mp_package_last_modified before
    insert or update on halodb.mpd_mp_package
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_mp_package_last_modified enable;


-- sqlcl_snapshot {"hash":"fb1b558845d55e081182dc746f808c87a452ffea","type":"TRIGGER","name":"TRG_MPD_MP_PACKAGE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}