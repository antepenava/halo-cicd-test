create or replace editionable trigger halodb.trg_gom_es_special before
    insert on halodb.gom_es
    for each row
begin
    :new.es_completed_time := current_date;
end;
/

alter trigger halodb.trg_gom_es_special enable;


-- sqlcl_snapshot {"hash":"d96d129432d1f7a7900c70b3b6e7a105dbba1e5e","type":"TRIGGER","name":"TRG_GOM_ES_SPECIAL","schemaName":"HALODB","sxml":""}