create or replace editionable trigger halodb.trg_gom_e2br3_c_x_references_last_modified before
    insert or update on halodb.gom_e2br3_c_x_references
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_e2br3_c_x_references_last_modified enable;


-- sqlcl_snapshot {"hash":"214c0a4e23332a0143950270570b579e8c1cb399","type":"TRIGGER","name":"TRG_GOM_E2BR3_C_X_REFERENCES_LAST_MODIFIED","schemaName":"HALODB","sxml":""}