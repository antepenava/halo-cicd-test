-- liquibase formatted sql
-- changeset HALODB:1764329821938 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_tenants_iu.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_tenants_iu.sql:null:29b88a3a1798e2a45f393f8008b96478d2b434ea:create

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

