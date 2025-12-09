create or replace editionable trigger halodb.trg_gom_rca_capa_last_modified before
    insert or update on halodb.gom_rca_capa
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_gom_rca_capa_last_modified enable;


-- sqlcl_snapshot {"hash":"073e9b56b7ae7f5d365c987a9b6b492820b21d42","type":"TRIGGER","name":"TRG_GOM_RCA_CAPA_LAST_MODIFIED","schemaName":"HALODB","sxml":""}