create or replace editionable trigger halodb.trg_gom_e2bfda_b_4_k_20_fda_19_r_last_modified before
    insert or update on halodb.gom_e2bfda_b_4_k_20_fda_19_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2bfda_b_4_k_20_fda_19_r_last_modified enable;


-- sqlcl_snapshot {"hash":"a4cebafbe56a7de9df387775862df2af74d1df95","type":"TRIGGER","name":"TRG_GOM_E2BFDA_B_4_K_20_FDA_19_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}