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


-- sqlcl_snapshot {"hash":"e89e5ccf277bb10b8da69b3278b570054edab9f8","type":"TRIGGER","name":"TRG_GOM_MASTER_ACTION_IU","schemaName":"HALODB","sxml":""}