create or replace editionable trigger halodb.trg_meddra_synonym_pk before
    insert on halodb.meddra_synonym
    for each row
begin
    if :new.meddra_synonym_id is null then
        :new.meddra_synonym_id := halo.seq_meddra_synonym_pk.nextval;
    end if;

    if :new.created_date is null then
        :new.created_date := current_timestamp;
    end if;

end;
/

alter trigger halodb.trg_meddra_synonym_pk enable;


-- sqlcl_snapshot {"hash":"f497744df81a9562ee6a565d94c735b3e4f82474","type":"TRIGGER","name":"TRG_MEDDRA_SYNONYM_PK","schemaName":"HALODB","sxml":""}