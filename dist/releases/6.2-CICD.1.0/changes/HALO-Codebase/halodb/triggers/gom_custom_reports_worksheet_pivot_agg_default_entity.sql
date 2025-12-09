-- liquibase formatted sql
-- changeset HALODB:1764329734466 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\gom_custom_reports_worksheet_pivot_agg_default_entity.sql
-- sqlcl_snapshot src/database/halodb/triggers/gom_custom_reports_worksheet_pivot_agg_default_entity.sql:null:6b4668dd7213384929de35a1ae00683d69d13e5c:create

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

