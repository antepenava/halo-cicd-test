create or replace editionable trigger halodb.trg_mir_dev_ukab_id_num_pk before
    insert on halodb.mir_dev_ukab_id_num
    for each row
begin
    if :new.mir_dev_ukab_id_num_id is null then
        :new.mir_dev_ukab_id_num_id := halo.seq_mir_dev_ukab_id_num_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mir_dev_ukab_id_num_pk enable;


-- sqlcl_snapshot {"hash":"a1b0f6b255c212c9ba0f707ac0416d5a0731461e","type":"TRIGGER","name":"TRG_MIR_DEV_UKAB_ID_NUM_PK","schemaName":"HALODB","sxml":""}