create or replace editionable trigger halodb.trg_gom_tenants_iu before
    insert or update on halodb.gom_tenants
    for each row
begin
    if inserting then
        if :new.id is null then
            :new.id := halo.gom_tenants_seq.nextval;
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

alter trigger halodb.trg_gom_tenants_iu enable;


-- sqlcl_snapshot {"hash":"9edaa6a5ed459b35c9948a193293b950523b0cdd","type":"TRIGGER","name":"TRG_GOM_TENANTS_IU","schemaName":"HALODB","sxml":""}