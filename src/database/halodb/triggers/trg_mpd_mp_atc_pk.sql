create or replace editionable trigger halodb.trg_mpd_mp_atc_pk before
    insert on halodb.mpd_mp_atc
    for each row
begin
    if :new.mpd_mp_atc_id is null then
        :new.mpd_mp_atc_id := halo.seq_mpd_mp_atc_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_atc_pk disable;


-- sqlcl_snapshot {"hash":"7405dc9ac6ce16d3b363c41c083748a1137e1be5","type":"TRIGGER","name":"TRG_MPD_MP_ATC_PK","schemaName":"HALODB","sxml":""}