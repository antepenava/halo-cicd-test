create or replace editionable trigger halodb.gom_custom_reports_worksheet_pivot_sort_default_entity before
    insert on halodb.gom_custom_reports_worksheet_pivot_sort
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

alter trigger halodb.gom_custom_reports_worksheet_pivot_sort_default_entity enable;


-- sqlcl_snapshot {"hash":"6e525bcfd627d6b84511ae6bb7b9c65a48775232","type":"TRIGGER","name":"GOM_CUSTOM_REPORTS_WORKSHEET_PIVOT_SORT_DEFAULT_ENTITY","schemaName":"HALODB","sxml":""}