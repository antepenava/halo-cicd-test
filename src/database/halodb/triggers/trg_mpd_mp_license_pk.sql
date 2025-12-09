create or replace editionable trigger halodb.trg_mpd_mp_license_pk before
    insert on halodb.mpd_mp_license
    for each row
begin
    if :new.mpd_mp_license_id is null then
        :new.mpd_mp_license_id := halo.seq_mpd_mp_license_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_license_pk disable;


-- sqlcl_snapshot {"hash":"e2a82da4a2c755a1e0b01cbd654c7dfe04ec22da","type":"TRIGGER","name":"TRG_MPD_MP_LICENSE_PK","schemaName":"HALODB","sxml":""}