create or replace editionable trigger halodb.trg_gom_e2bfda_b_4_k_20_fda_19_r_pk before
    insert on halodb.gom_e2bfda_b_4_k_20_fda_19_r
    for each row
begin
    if :new.id is null then
        :new.id := halo.gom_e2bfda_b_4_k_20_fda_19_r_seq.nextval;
    end if;
end;
/

alter trigger halodb.trg_gom_e2bfda_b_4_k_20_fda_19_r_pk enable;


-- sqlcl_snapshot {"hash":"5fcdff699f6fc655cd34a21acd261ff9c899b83f","type":"TRIGGER","name":"TRG_GOM_E2BFDA_B_4_K_20_FDA_19_R_PK","schemaName":"HALODB","sxml":""}