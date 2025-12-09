create or replace editionable trigger halodb.gom_custom_reports_worksheet_computation_default_entity before
    insert on halodb.gom_custom_reports_worksheet_computation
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

alter trigger halodb.gom_custom_reports_worksheet_computation_default_entity enable;


-- sqlcl_snapshot {"hash":"fd55da6053a16f1ebdfbab2257be7502d20a331c","type":"TRIGGER","name":"GOM_CUSTOM_REPORTS_WORKSHEET_COMPUTATION_DEFAULT_ENTITY","schemaName":"HALODB","sxml":""}