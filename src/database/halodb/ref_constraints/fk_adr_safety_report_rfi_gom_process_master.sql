alter table halodb.adr_safety_report_rfi
    add constraint fk_adr_safety_report_rfi_gom_process_master
        foreign key ( master_id,
                      revision )
            references halodb.gom_process_master ( master_id,
                                                   revision )
        disable;


-- sqlcl_snapshot {"hash":"f43f52e4182cc3c9b8899a51d436256401b896b8","type":"REF_CONSTRAINT","name":"FK_ADR_SAFETY_REPORT_RFI_GOM_PROCESS_MASTER","schemaName":"HALODB","sxml":""}