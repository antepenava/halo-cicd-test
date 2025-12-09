create or replace editionable trigger halodb.trg_mpd_mp_ind_pk before
    insert on halodb.mpd_mp_ind
    for each row
begin
    if :new.mpd_mp_ind_id is null then
        :new.mpd_mp_ind_id := halo.seq_mpd_mp_ind_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_ind_pk enable;


-- sqlcl_snapshot {"hash":"1638ab8c99a7cba72618118a2283c2fb2008771e","type":"TRIGGER","name":"TRG_MPD_MP_IND_PK","schemaName":"HALODB","sxml":""}