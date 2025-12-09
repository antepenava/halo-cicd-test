alter table halodb.gmdn_ct_hierarchy
    add constraint ref_gmdn_ct_hier_ct_code_fk
        foreign key ( gmdn_ct_code )
            references halodb.gmdn_ct ( gmdn_ct_code )
        enable;


-- sqlcl_snapshot {"hash":"e0ef85df28a29786b363e362544423da10353e03","type":"REF_CONSTRAINT","name":"REF_GMDN_CT_HIER_CT_CODE_FK","schemaName":"HALODB","sxml":""}