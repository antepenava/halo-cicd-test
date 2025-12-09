create or replace editionable trigger halodb.trg_mpd_mp_group_pk before
    insert on halodb.mpd_mp_group
    for each row
begin
    if :new.mpd_mp_group_id is null then
        :new.mpd_mp_group_id := halo.seq_mpd_mp_group_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mpd_mp_group_pk disable;


-- sqlcl_snapshot {"hash":"3de9406e24023e758da8cf61df51e1dbf16e3f33","type":"TRIGGER","name":"TRG_MPD_MP_GROUP_PK","schemaName":"HALODB","sxml":""}