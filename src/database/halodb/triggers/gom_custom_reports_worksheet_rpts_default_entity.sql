create or replace editionable trigger halodb.gom_custom_reports_worksheet_rpts_default_entity before
    insert on halodb.gom_custom_reports_worksheet_rpts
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

alter trigger halodb.gom_custom_reports_worksheet_rpts_default_entity enable;


-- sqlcl_snapshot {"hash":"9f4cfca91a9379c09f5227f832ff2f32d4852454","type":"TRIGGER","name":"GOM_CUSTOM_REPORTS_WORKSHEET_RPTS_DEFAULT_ENTITY","schemaName":"HALODB","sxml":""}