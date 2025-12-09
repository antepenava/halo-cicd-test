create or replace editionable trigger halodb.gom_custom_reports_worksheet_pivot_agg_default_entity before
    insert on halodb.gom_custom_reports_worksheet_pivot_agg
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

alter trigger halodb.gom_custom_reports_worksheet_pivot_agg_default_entity enable;


-- sqlcl_snapshot {"hash":"c40f080a49e662cca6815e09b1de2a94fffd46aa","type":"TRIGGER","name":"GOM_CUSTOM_REPORTS_WORKSHEET_PIVOT_AGG_DEFAULT_ENTITY","schemaName":"HALODB","sxml":""}