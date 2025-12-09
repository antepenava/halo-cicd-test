alter table halodb.mir_mfr_inv_code_choice
    add constraint ref_mir_mfr_inv_code_choice_mfr_inv
        foreign key ( mir_mfr_investigation_id )
            references halodb.mir_mfr_investigation ( mir_mfr_investigation_id )
        enable;


-- sqlcl_snapshot {"hash":"ce114483808d42a5b3830c83691249e14194653b","type":"REF_CONSTRAINT","name":"REF_MIR_MFR_INV_CODE_CHOICE_MFR_INV","schemaName":"HALODB","sxml":""}