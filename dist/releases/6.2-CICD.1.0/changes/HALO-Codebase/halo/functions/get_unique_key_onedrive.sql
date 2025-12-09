-- liquibase formatted sql
-- changeset HALO:1764243451602 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_unique_key_onedrive.sql
-- sqlcl_snapshot src/database/halo/functions/get_unique_key_onedrive.sql:null:fd3cea3a1a9cff226e11ff8e7b976ed7765197c0:create

create or replace function halo.get_unique_key_onedrive (
    p_master_id in number,
    p_revision  in number default null
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Return the unique process record identifier based on prefix and process record id (used as ONEDRIVE folder names).  
-- Input/Output:       p_master_id: Process record ID (from GOM_PROCESS_MASTER) 
--                     p_Revision: record revision - OBS: Currently not used (all revisions for a specific record, use the same folder) 
-- Version:            1.0, 2020-07-24 
-- Changes:            1.0, Created (PSP) 
--                     2.0, HLP-8304 - Updated to support new folder structure for SharePoint (add l_envName, lsubFolder)
------------------------------------------------ 
    l_unique_key varchar(500);
    l_rev_string varchar2(10) := '';
    l_envname    varchar2(100);
    l_subfolder  varchar2(500);
begin

   -- HLP-8304 - Get subfolder from config.
    begin
        select
            lv_charval5 || '/'
        into l_subfolder
        from
            gom_lv
        where
                lv_refid = 14
            and lv_numval1 = (
                select
                    master_coreprocess
                from
                    gom_process_master
                where
                        master_id = p_master_id
                    and current_revision = 1
            )
            and lv_charval5 is not null;

    exception
        when others then
            l_subfolder := '';
    end;

    l_envname := gom_get_common_profile_value('Environment', 'Unique name');
    if l_envname is not null then
        l_envname := l_envname || '/';
    end if;
    begin
        select
            l_envname
            || l_subfolder
            || gw.wf_recordprefix
            || '-'
            || gm.master_id
            || l_rev_string
        into l_unique_key
        from
            gom_process_master gm
            left join gom_wf             gw on gw.wf_id = gm.master_wf_id
        where
                gm.master_id = p_master_id
            and gw.wf_recordprefix is not null
            and gm.current_revision = 1;

    exception
        when others then
            l_unique_key := 'MISC-UNKNOWN' || p_master_id;
    end;

    return l_unique_key;
end;
/

