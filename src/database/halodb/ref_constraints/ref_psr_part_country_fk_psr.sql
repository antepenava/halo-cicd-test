alter table halodb.mir_psr_participating_country
    add constraint ref_psr_part_country_fk_psr
        foreign key ( mir_psr_id )
            references halodb.mir_psr ( mir_psr_id )
        enable;


-- sqlcl_snapshot {"hash":"4f0195be1c0111b21a1f6758ef28c15ad61d6ffc","type":"REF_CONSTRAINT","name":"REF_PSR_PART_COUNTRY_FK_PSR","schemaName":"HALODB","sxml":""}