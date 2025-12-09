-- liquibase formatted sql
-- changeset HALODB:1764329805003 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_master_action_iu.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_master_action_iu.sql:null:b285072a6ad19ee6192cc4811c8affd5e2931138:create

create or replace editionable trigger halodb.trg_gom_master_action_iu before
    insert or update on halodb.gom_master_action
    for each row
begin
    if inserting then
        if :new.id is null then
            :new.id := halo.gom_master_action_seq.nextval;
        end if;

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

alter trigger halodb.trg_gom_master_action_iu enable;

