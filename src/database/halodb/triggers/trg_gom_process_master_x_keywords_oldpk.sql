create or replace editionable trigger halodb.trg_gom_process_master_x_keywords_oldpk before
    insert on halodb.gom_process_master_x_keywords
    for each row
begin
    :new.id := halo.gom_master_keywords_seq.nextval;
end;
/

alter trigger halodb.trg_gom_process_master_x_keywords_oldpk enable;


-- sqlcl_snapshot {"hash":"9851d739be647d43d4dc585f4cb39ee74e88e6f1","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_X_KEYWORDS_OLDPK","schemaName":"HALODB","sxml":""}