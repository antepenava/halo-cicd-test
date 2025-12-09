-- liquibase formatted sql
-- changeset HALODB:1764329805512 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_multi_tenant_data_sharing_iu.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_multi_tenant_data_sharing_iu.sql:null:aaab647a191f6f3c4fc151a93fe8fe9eec55e541:create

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

