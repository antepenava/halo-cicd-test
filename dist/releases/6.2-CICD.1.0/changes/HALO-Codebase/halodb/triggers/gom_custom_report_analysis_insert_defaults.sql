-- liquibase formatted sql
-- changeset HALODB:1764329734059 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\gom_custom_report_analysis_insert_defaults.sql
-- sqlcl_snapshot src/database/halodb/triggers/gom_custom_report_analysis_insert_defaults.sql:null:5f7addd2a21f7a5a19ca7f202cb04ba9183bd431:create

create or replace editionable trigger halodb.gom_custom_report_analysis_insert_defaults before
    insert on halodb.gom_custom_report_analysis
    for each row
begin
    if :new.id is null then
        :new.id := halo.gom_custom_report_analysis_seq.nextval;
    end if;

    if :new.entity_id is null then
        :new.entity_id := nvl(
            sys_context('halo_ctx', 'HALO_ENTITY_ID'),
            0
        );
    end if;

    if :new.created_date is null then
        :new.created_date := current_timestamp;
    end if;

    if :new.created_by is null then
        :new.created_by := v('APP_USER');
    end if;

    if :new.last_modified_date is null then
        :new.last_modified_date := current_timestamp;
    end if;

    if :new.last_modified_by is null then
        :new.last_modified_by := v('APP_USER');
    end if;

end;
/

alter trigger halodb.gom_custom_report_analysis_insert_defaults enable;

