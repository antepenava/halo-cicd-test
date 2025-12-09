create or replace editionable trigger halodb.trg_meddra_smq_content_pk before
    insert on halodb.meddra_smq_content
    for each row
begin
    if :new.meddra_smq_content_id is null then
        :new.meddra_smq_content_id := halo.seq_meddra_smq_content_pk.nextval;
    end if;
end;
/

alter trigger halodb.trg_meddra_smq_content_pk enable;


-- sqlcl_snapshot {"hash":"fdfd2000ba8d9f28d4ab882b8c9c21566c93160b","type":"TRIGGER","name":"TRG_MEDDRA_SMQ_CONTENT_PK","schemaName":"HALODB","sxml":""}