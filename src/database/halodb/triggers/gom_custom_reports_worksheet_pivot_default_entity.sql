create or replace editionable trigger halodb.gom_custom_reports_worksheet_pivot_default_entity before
    insert on halodb.gom_custom_reports_worksheet_pivot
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

alter trigger halodb.gom_custom_reports_worksheet_pivot_default_entity enable;


-- sqlcl_snapshot {"hash":"3cea6932578ff04a94574aaf4309ae51b85e88df","type":"TRIGGER","name":"GOM_CUSTOM_REPORTS_WORKSHEET_PIVOT_DEFAULT_ENTITY","schemaName":"HALODB","sxml":""}