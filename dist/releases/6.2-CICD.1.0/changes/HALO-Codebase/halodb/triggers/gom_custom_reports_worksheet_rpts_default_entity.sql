-- liquibase formatted sql
-- changeset HALODB:1764329734685 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\gom_custom_reports_worksheet_rpts_default_entity.sql
-- sqlcl_snapshot src/database/halodb/triggers/gom_custom_reports_worksheet_rpts_default_entity.sql:null:d71274547f6556575ca7ca6a6f5d48ca7e51c567:create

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

