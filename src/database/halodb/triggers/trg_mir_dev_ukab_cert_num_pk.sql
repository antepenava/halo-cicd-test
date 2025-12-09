create or replace editionable trigger halodb.trg_mir_dev_ukab_cert_num_pk before
    insert on halodb.mir_dev_ukab_cert_num
    for each row
begin
    if :new.mir_dev_ukab_cert_num_id is null then
        :new.mir_dev_ukab_cert_num_id := halo.seq_mir_dev_ukab_cert_num_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_mir_dev_ukab_cert_num_pk enable;


-- sqlcl_snapshot {"hash":"5e2ac689129c7e25cf8013a9a2acfd8bc22403c4","type":"TRIGGER","name":"TRG_MIR_DEV_UKAB_CERT_NUM_PK","schemaName":"HALODB","sxml":""}