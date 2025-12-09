-- liquibase formatted sql
-- changeset HALODB:1764329734386 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\gom_custom_reports_worksheet_group_by_default_entity.sql
-- sqlcl_snapshot src/database/halodb/triggers/gom_custom_reports_worksheet_group_by_default_entity.sql:null:6bf9759bb2c59045e8e5cc649078ef87f925b299:create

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

