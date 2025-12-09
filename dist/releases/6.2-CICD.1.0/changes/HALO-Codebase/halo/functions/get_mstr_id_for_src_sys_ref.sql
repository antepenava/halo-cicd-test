-- liquibase formatted sql
-- changeset HALO:1764243450142 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_mstr_id_for_src_sys_ref.sql
-- sqlcl_snapshot src/database/halo/functions/get_mstr_id_for_src_sys_ref.sql:null:60c7ac982bcd49128a478d50e20c6d7625756671:create

create or replace function halo.get_mstr_id_for_src_sys_ref (
    p_source_system_ref varchar2
) return number is 
/******************************************************************************************************************
File Name     : GET_MSTR_ID_FOR_SRC_SYS_REF
Purpose       : To get master id for given source system ref
Input         : P_SOURCE_SYSTEM_REF
Change Log    : Sudarshan Hegde, 21-JUL-2022 Created Jira ID: HLP-1722
******************************************************************************************************************/
    l_master_id number := 0;
    l_id_exists number := 0;
begin
    select
        count(*)
    into l_id_exists
    from
        gom_process_master
    where
        source_system_ref = p_source_system_ref;

    if l_id_exists > 0 then
        select
            master_id
        into l_master_id
        from
            gom_process_master
        where
                source_system_ref = p_source_system_ref
            and current_revision = 1;

    else
        l_master_id := 0;
    end if;

    return l_master_id;
end;
/

