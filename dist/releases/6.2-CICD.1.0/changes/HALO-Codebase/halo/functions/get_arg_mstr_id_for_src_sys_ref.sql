-- liquibase formatted sql
-- changeset HALO:1764243448470 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_arg_mstr_id_for_src_sys_ref.sql
-- sqlcl_snapshot src/database/halo/functions/get_arg_mstr_id_for_src_sys_ref.sql:null:dab5233ff093274f425098be9b93f16305f2e942:create

create or replace function halo.get_arg_mstr_id_for_src_sys_ref (
    p_source_system_ref varchar2
) return number is 
/******************************************************************************************************************
File Name     : GET_ARG_MSTR_ID_FOR_SRC_SYS_REF
Purpose       : To get master id for given source system ref for agreement only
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
            source_system_ref = p_source_system_ref
        and master_wf_id in ( 1221, 2127 )
        and current_revision = 1
        and rownum = 1;

    if l_id_exists > 0 then
        select
            master_id
        into l_master_id
        from
            gom_process_master
        where
                source_system_ref = p_source_system_ref
            and master_wf_id in ( 1221, 2127 )
            and current_revision = 1
            and rownum = 1;

    else
        l_master_id := 0;
    end if;

    return l_master_id;
end;
/

