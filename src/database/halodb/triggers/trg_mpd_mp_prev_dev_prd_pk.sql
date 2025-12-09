create or replace editionable trigger halodb.trg_mpd_mp_prev_dev_prd_pk before
    insert on halodb.mpd_mp_prev_dev_prd
    for each row
begin
    if :new.mpd_mp_prev_dev_prd_id is null then
        :new.mpd_mp_prev_dev_prd_id := halo.seq_mpd_mp_prev_dev_prd_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_prev_dev_prd_pk enable;


-- sqlcl_snapshot {"hash":"59a0b6f59ded353f90890d0a8f9234aaeaffc7e8","type":"TRIGGER","name":"TRG_MPD_MP_PREV_DEV_PRD_PK","schemaName":"HALODB","sxml":""}