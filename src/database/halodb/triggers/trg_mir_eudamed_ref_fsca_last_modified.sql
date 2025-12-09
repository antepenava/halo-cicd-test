create or replace editionable trigger halodb.trg_mir_eudamed_ref_fsca_last_modified before
    insert or update on halodb.mir_eudamed_ref_fsca
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mir_eudamed_ref_fsca_last_modified enable;


-- sqlcl_snapshot {"hash":"c1dcdccb1a50cb422d660d654f58af3a0675eb72","type":"TRIGGER","name":"TRG_MIR_EUDAMED_REF_FSCA_LAST_MODIFIED","schemaName":"HALODB","sxml":""}