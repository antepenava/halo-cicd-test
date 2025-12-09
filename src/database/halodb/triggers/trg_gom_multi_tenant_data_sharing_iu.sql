create or replace editionable trigger halodb.trg_gom_multi_tenant_data_sharing_iu before
    insert or update on halodb.gom_multi_tenant_data_sharing
    for each row
begin
    if inserting then
        if :new.id is null then
            :new.id := halo.gom_multi_tenant_data_sharing_seq.nextval;
        end if;

        :new.created_date := current_timestamp;
        :new.last_modified_date := current_timestamp;
        :new.entity_id := nvl(
            sys_context('halo_ctx', 'HALO_ENTITY_ID'),
            0
        );
    else
        :new.last_modified_date := current_timestamp;
    end if;
end;
/

alter trigger halodb.trg_gom_multi_tenant_data_sharing_iu enable;


-- sqlcl_snapshot {"hash":"a409237d5d8715c8d50d4e1f14fa66700c88a2d7","type":"TRIGGER","name":"TRG_GOM_MULTI_TENANT_DATA_SHARING_IU","schemaName":"HALODB","sxml":""}