alter table halodb.gom_multi_tenant_data_sharing
    add constraint gom_multi_tenant_data_sharing_source_tenant_fk
        foreign key ( source_tenant_id )
            references halodb.gom_tenants ( id )
        enable;


-- sqlcl_snapshot {"hash":"a32481251af8072563822ca336c3d28b31b91396","type":"REF_CONSTRAINT","name":"GOM_MULTI_TENANT_DATA_SHARING_SOURCE_TENANT_FK","schemaName":"HALODB","sxml":""}