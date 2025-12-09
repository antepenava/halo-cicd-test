create or replace editionable trigger halodb.trg_mir_pmcfpmpf_id_last_modified before
    insert or update on halodb.mir_pmcfpmpf_id
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_pmcfpmpf_id_last_modified enable;


-- sqlcl_snapshot {"hash":"6f90f327ec2db0a4477fd5c0b4bb54fb596e3e97","type":"TRIGGER","name":"TRG_MIR_PMCFPMPF_ID_LAST_MODIFIED","schemaName":"HALODB","sxml":""}