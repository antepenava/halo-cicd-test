alter table halodb.gom_dev_mfr_inv_code_choice
    add constraint cns_gom_dev_mfr_inv_code_choice_mfr_inv_fk
        foreign key ( gom_dev_mfr_inv_id )
            references halodb.gom_dev_mfr_inv ( gom_dev_mfr_inv_id )
                on delete cascade
        enable;


-- sqlcl_snapshot {"hash":"2d052473996aec1067c58bc5b300079ed56e6b8d","type":"REF_CONSTRAINT","name":"CNS_GOM_DEV_MFR_INV_CODE_CHOICE_MFR_INV_FK","schemaName":"HALODB","sxml":""}