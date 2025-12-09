create or replace editionable trigger halodb.gom_custom_reports_worksheet_conditions_default_entity before
    insert on halodb.gom_custom_reports_worksheet_conditions
    for each row
begin
    if :new.entity_id is null then
        :new.entity_id := nvl(
            sys_context('halo_ctx', 'HALO_ENTITY_ID'),
            0
        );
    end if;
end;
/

alter trigger halodb.gom_custom_reports_worksheet_conditions_default_entity enable;


-- sqlcl_snapshot {"hash":"50612187fa69f571511393f0fcc880452a24e8fd","type":"TRIGGER","name":"GOM_CUSTOM_REPORTS_WORKSHEET_CONDITIONS_DEFAULT_ENTITY","schemaName":"HALODB","sxml":""}