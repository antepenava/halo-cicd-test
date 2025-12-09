-- liquibase formatted sql
-- changeset HALODB:1764329734226 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\gom_custom_reports_worksheet_computation_default_entity.sql
-- sqlcl_snapshot src/database/halodb/triggers/gom_custom_reports_worksheet_computation_default_entity.sql:null:1afa6c8c33d99a96c7a40bb293670320d2d8ba10:create

create or replace editionable trigger halodb.gom_custom_reports_worksheet_computation_default_entity before
    insert on halodb.gom_custom_reports_worksheet_computation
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

alter trigger halodb.gom_custom_reports_worksheet_computation_default_entity enable;

