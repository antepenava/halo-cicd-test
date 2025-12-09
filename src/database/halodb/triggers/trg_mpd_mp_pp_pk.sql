create or replace editionable trigger halodb.trg_mpd_mp_pp_pk before
    insert on halodb.mpd_mp_pp
    for each row
begin
    if :new.mpd_mp_pp_id is null then
        :new.mpd_mp_pp_id := halo.seq_mpd_mp_pp_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_pp_pk disable;


-- sqlcl_snapshot {"hash":"5dcb04f3c3c6a976e4db63a833dd15cdfb7cb009","type":"TRIGGER","name":"TRG_MPD_MP_PP_PK","schemaName":"HALODB","sxml":""}