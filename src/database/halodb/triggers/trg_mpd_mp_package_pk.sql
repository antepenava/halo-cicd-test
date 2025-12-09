create or replace editionable trigger halodb.trg_mpd_mp_package_pk before
    insert on halodb.mpd_mp_package
    for each row
begin
    if :new.mpd_mp_package_id is null then
        :new.mpd_mp_package_id := halo.seq_mpd_mp_package_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_package_pk enable;


-- sqlcl_snapshot {"hash":"17b8cce6908c150b8d0ddf63f2b5d2daf6010f48","type":"TRIGGER","name":"TRG_MPD_MP_PACKAGE_PK","schemaName":"HALODB","sxml":""}