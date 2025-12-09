create or replace editionable trigger halodb.trg_mir_nca_ref_fsca_last_modified before
    insert or update on halodb.mir_nca_ref_fsca
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_nca_ref_fsca_last_modified enable;


-- sqlcl_snapshot {"hash":"d4829ce78cb6aea70638d6fa1e04b1891a6028fb","type":"TRIGGER","name":"TRG_MIR_NCA_REF_FSCA_LAST_MODIFIED","schemaName":"HALODB","sxml":""}