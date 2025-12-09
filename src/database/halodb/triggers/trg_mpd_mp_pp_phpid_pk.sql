create or replace editionable trigger halodb.trg_mpd_mp_pp_phpid_pk before
    insert on halodb.mpd_mp_pp_phpid
    for each row
begin
    if :new.mpd_mp_pp_phpid_id is null then
        :new.mpd_mp_pp_phpid_id := halo.seq_mpd_mp_pp_phpid_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_pp_phpid_pk enable;


-- sqlcl_snapshot {"hash":"bb01ffe8a450034f4e252205ff5076fa40fb165f","type":"TRIGGER","name":"TRG_MPD_MP_PP_PHPID_PK","schemaName":"HALODB","sxml":""}