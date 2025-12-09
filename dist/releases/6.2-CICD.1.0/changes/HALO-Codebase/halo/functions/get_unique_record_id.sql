-- liquibase formatted sql
-- changeset HALO:1764243451654 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_unique_record_id.sql
-- sqlcl_snapshot src/database/halo/functions/get_unique_record_id.sql:null:2a288f035091e74885b85a6f99ffdb0a7229564c:create

create or replace function halo.get_unique_record_id (
    p_process_record_id in number
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Returns the unique record ID including prefix 
-- Input/Output:       p_process_record_id: Process record ID (from GOM_PROCESS_MASTER) 
-- Version:            1.0, 2019-10-04 PSP 
------------------------------------------------ 
    prefix     varchar(255);
    unique_key varchar(500);
begin
    begin
        select
            gw.wf_recordprefix
            || '-'
            || gm.master_id
        into unique_key
        from
            gom_process_master gm
            left join gom_wf             gw on gw.wf_id = gm.master_wf_id
        where
                gm.master_id = p_process_record_id
            and gm.current_revision = 1;

    exception
        when others then
            unique_key := p_process_record_id;
    end;

    return unique_key;
end;
/

