create or replace editionable trigger halodb.trg_gom_e2bfda_b_4_k_20_pk before
    insert on halodb.gom_e2bfda_b_4_k_20
    for each row
begin
    if :new.id is null then
        :new.id := halo.gom_e2bfda_b_4_k_20_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_e2bfda_b_4_k_20_pk enable;


-- sqlcl_snapshot {"hash":"695956dcdc4df7d34d837e5a950c3b0c45f01a66","type":"TRIGGER","name":"TRG_GOM_E2BFDA_B_4_K_20_PK","schemaName":"HALODB","sxml":""}