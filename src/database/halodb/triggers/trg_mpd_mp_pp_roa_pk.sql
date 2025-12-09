create or replace editionable trigger halodb.trg_mpd_mp_pp_roa_pk before
    insert on halodb.mpd_mp_pp_roa
    for each row
begin
    if :new.mpd_mp_pp_roa_id is null then
        :new.mpd_mp_pp_roa_id := halo.seq_mpd_mp_pp_roa_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_pp_roa_pk enable;


-- sqlcl_snapshot {"hash":"86bb70e7d7a1d76fe9f98ebbfed528e1543a8aa9","type":"TRIGGER","name":"TRG_MPD_MP_PP_ROA_PK","schemaName":"HALODB","sxml":""}