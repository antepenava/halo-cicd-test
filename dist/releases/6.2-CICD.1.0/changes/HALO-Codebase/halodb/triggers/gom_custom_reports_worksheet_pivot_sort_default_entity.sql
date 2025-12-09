-- liquibase formatted sql
-- changeset HALODB:1764329734611 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\gom_custom_reports_worksheet_pivot_sort_default_entity.sql
-- sqlcl_snapshot src/database/halodb/triggers/gom_custom_reports_worksheet_pivot_sort_default_entity.sql:null:9fb038ead06bdb425046d87382e27fe6e586682b:create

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

