-- liquibase formatted sql
-- changeset HALODB:1764329734137 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\gom_custom_report_analysis_update_defaults.sql
-- sqlcl_snapshot src/database/halodb/triggers/gom_custom_report_analysis_update_defaults.sql:null:fa1e74d9a2c9565fc31a1359d3cb4ad0d2444e97:create

create or replace editionable trigger halodb.gom_custom_report_analysis_update_defaults before
    update on halodb.gom_custom_report_analysis
    for each row
begin
    if :new.last_modified_date is null then
        :new.last_modified_date := current_timestamp;
    end if;

    if :new.last_modified_by is null then
        :new.last_modified_by := v('APP_USER');
    end if;

end;
/

alter trigger halodb.gom_custom_report_analysis_update_defaults enable;

