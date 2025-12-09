create or replace editionable trigger halodb.gom_custom_reports_worksheet_group_by_default_entity before
    insert on halodb.gom_custom_reports_worksheet_group_by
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

alter trigger halodb.gom_custom_reports_worksheet_group_by_default_entity enable;


-- sqlcl_snapshot {"hash":"043ef28dfb99428e151de0428507338d12a87228","type":"TRIGGER","name":"GOM_CUSTOM_REPORTS_WORKSHEET_GROUP_BY_DEFAULT_ENTITY","schemaName":"HALODB","sxml":""}