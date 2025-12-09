create or replace editionable trigger halodb.trg_gom_template_parameters_last_modified before
    insert or update on halodb.gom_template_parameters
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_template_parameters_last_modified enable;


-- sqlcl_snapshot {"hash":"61c1e4553069069bdc12052c800e528b2af16162","type":"TRIGGER","name":"TRG_GOM_TEMPLATE_PARAMETERS_LAST_MODIFIED","schemaName":"HALODB","sxml":""}