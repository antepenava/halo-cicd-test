create or replace editionable trigger halodb.trg_gom_e2br3_d_10_7_1_r_last_modified before
    insert or update on halodb.gom_e2br3_d_10_7_1_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_d_10_7_1_r_last_modified enable;


-- sqlcl_snapshot {"hash":"955cf608520c13f47763755a68accec618b8cee1","type":"TRIGGER","name":"TRG_GOM_E2BR3_D_10_7_1_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}