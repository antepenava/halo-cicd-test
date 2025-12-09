alter table halodb.gom_multi_tenant_data_sharing
    add constraint gom_multi_tenant_data_sharing_target_tenant_fk
        foreign key ( target_tenant_id )
            references halodb.gom_tenants ( id )
        enable;


-- sqlcl_snapshot {"hash":"c6cb3a3aed4d278771fff9e21b30509e2b857fc4","type":"REF_CONSTRAINT","name":"GOM_MULTI_TENANT_DATA_SHARING_TARGET_TENANT_FK","schemaName":"HALODB","sxml":""}