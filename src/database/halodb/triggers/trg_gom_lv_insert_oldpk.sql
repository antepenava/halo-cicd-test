create or replace editionable trigger halodb.trg_gom_lv_insert_oldpk before
    insert on halodb.gom_lv
    for each row
begin
    if :new.lv_id is null then
        :new.lv_id := halo.gom_lv_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_lv_insert_oldpk enable;


-- sqlcl_snapshot {"hash":"43d0af2776847d2616bab1dfbc8555aaf4f9817f","type":"TRIGGER","name":"TRG_GOM_LV_INSERT_OLDPK","schemaName":"HALODB","sxml":""}