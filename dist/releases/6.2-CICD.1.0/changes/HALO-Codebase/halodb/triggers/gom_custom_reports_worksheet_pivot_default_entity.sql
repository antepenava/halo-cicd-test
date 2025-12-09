-- liquibase formatted sql
-- changeset HALODB:1764329734533 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\gom_custom_reports_worksheet_pivot_default_entity.sql
-- sqlcl_snapshot src/database/halodb/triggers/gom_custom_reports_worksheet_pivot_default_entity.sql:null:f051253b26792b66d4899c03ee28bca2f16f5ca8:create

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

