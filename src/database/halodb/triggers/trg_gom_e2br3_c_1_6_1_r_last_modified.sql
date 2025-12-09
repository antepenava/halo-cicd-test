create or replace editionable trigger halodb.trg_gom_e2br3_c_1_6_1_r_last_modified before
    insert or update on halodb.gom_e2br3_c_1_6_1_r
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_1_6_1_r_last_modified enable;


-- sqlcl_snapshot {"hash":"4f6c1b601598cc03b32d940eeba176ccde63af46","type":"TRIGGER","name":"TRG_GOM_E2BR3_C_1_6_1_R_LAST_MODIFIED","schemaName":"HALODB","sxml":""}