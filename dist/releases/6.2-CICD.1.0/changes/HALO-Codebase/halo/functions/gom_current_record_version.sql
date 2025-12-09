-- liquibase formatted sql
-- changeset HALO:1764243457040 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_current_record_version.sql
-- sqlcl_snapshot src/database/halo/functions/gom_current_record_version.sql:null:6dfd96d3e9a6171d8533472ff3be25ac5ccf23e0:create

create or replace function halo.gom_current_record_version (
    p_process_record_id in number
) return number is 
------------------------------------------------ 
-- Purpose:            Return the current (latest) version of a process record from the audit log 
-- Input/Output:       p_process_record_id: Process record ID (from GOM_PROCESS_MASTER) 
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
--                     2.0, 27-06-2021 PSP, Updated to support the same char table (instead of multiple tables). NVL scenario updated to default to 1 instead of 0. JIRA HAL-27.                     
------------------------------------------------ 
    record_version number;
begin
    begin
        select
            nvl(
                max(record_version),
                1
            )
        into record_version
        from
            (
                select
                    record_version
                from
                    gom_audit_chars
                where
                    process_record_id = p_process_record_id
            );

    exception
        when no_data_found then
            record_version := 1;
    end;

    return record_version;
end;
/

