-- liquibase formatted sql
-- changeset HALO:1764324119363 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_generate_general_search_sql.sql
-- sqlcl_snapshot src/database/halo/functions/gom_generate_general_search_sql.sql:null:da93368f133fe8e80bba44dd1c104edb18309d5f:create

create or replace function halo.gom_generate_general_search_sql return varchar2 is  
------------------------------------------------  
-- Purpose:            Generates the general search SQL SQL used by case search 
-- Input/Output:        
-- Changes:            1.0, Created, PSP (JIRA HLP-402)
--                     2.0, Added MIR ref. numbers to "quick search" - JIRA HLP-1476 
--					   3.0	HLP-3095 Changed ligagg funtion to be truncated over 4000 char. 
--                     4.0, PSP, 03-06-2023 General performance update (removed use of V() style parameters)
--                     5.0, VK,  29-01-2024 HLP-7119 performance changes
------------------------------------------------  
    l_sql                    clob;
    l_dynamicfilter          varchar2(32000);
    l_maxkeywordscharstoshow number := 4000;
    l_filter                 varchar2(4000);
begin  
    -- Dynamic functions used for interactive reports do not support parameters, so we have to get the APEX session values directly from the function 
    l_dynamicfilter := v('P80_SQL');
    l_filter := nvl(
        v('P80_SEARCH_TYPE'),
        '1=1'
    );
    if l_dynamicfilter is null then
        l_dynamicfilter := '1=1';
        l_filter := v('P80_SEARCH_TYPE');
    else
        l_filter := '1=1';
    end if;

    l_sql := 'select  
            main.master_id,   
            main.master_id COMPARE, 
            main.master_title MASTER_TITLE, 
            main.orgentity, 
            main.type, 
            case when length(keywords) > '
             || l_maxkeywordscharstoshow
             || ' then substr(keywords, 1, '
             || l_maxkeywordscharstoshow
             || ') || '' ... '' else keywords end keywords 
        from 
                ( 
                    select 
                    /* Fields */ 
                    compare.master_id,    
                    compare.master_title,  
                    compare.master_orgentity_id orgentity, 
                    (select type from view_master_types where type_id = compare.master_type) type,    
                    (select listagg(context || '': '' || keyword, '', '' ON OVERFLOW TRUNCATE ) from gom_process_master_x_keywords where master_id = compare.master_id and context != ''TAG'') keywords 
                        /* Tables */ 
                        from gom_process_master compare 
                        where '
             || l_filter
             || '
                        and '
             || l_dynamicfilter
             || '
                        and master_wf_id = nvl(:P80_WF_ID, master_wf_id)
                        and master_coreprocess = nvl(:P80_CORE_PROCESS_ID,master_coreprocess)
                        and compare.current_revision = 1
                        -- Access filter  
                        and (compare.master_orgentity_id is null or  
                            compare.master_orgentity_id in (select oxo_orgentity_linked_id from gom_orgentity_x_orgentity  
                                                                where oxo_orgentity_id = GOM_USER_ORGENTITY(:APP_USER) and GOM_CURRENT_PREC_REVISION(oxo_orgentity_id) = oxo_orgentity_revision  
                                                            ) 
                            )   
                    ) main 
            order by master_id desc
            ';

    return l_sql;
end;
/

