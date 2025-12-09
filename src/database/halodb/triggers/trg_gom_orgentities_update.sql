create or replace editionable trigger halodb.trg_gom_orgentities_update before
    insert or update on halodb.gom_orgentities
    for each row
begin
    :new.orgentities_lastchanged := current_date;
end;
/

alter trigger halodb.trg_gom_orgentities_update enable;


-- sqlcl_snapshot {"hash":"e91e1c18c1f25b44eccebbe39e444b3a31981728","type":"TRIGGER","name":"TRG_GOM_ORGENTITIES_UPDATE","schemaName":"HALODB","sxml":""}