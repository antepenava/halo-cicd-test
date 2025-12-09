-- liquibase formatted sql
-- changeset HALO:1764246455696 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_add_keywords.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_add_keywords.sql:null:9fd9b4913d08f4e3c4e7d951ec1a83902d0fdded:create

create or replace procedure halo.gom_add_keywords (
    p_master_id   in number,
    p_keyword     in varchar2,
    p_context     in varchar2,
    p_confidence  in varchar2 default null,
    p_update      in number default 0,
    p_score       number default 0,
    p_modified_by in varchar default null
) as  
------------------------------------------------ 
-- Purpose:            Adds a keyword value (if already present it is updated if P_UPDATE = 1)
-- Input/Output:       
-- Changes:            1.0, 2021-12-03 Created (PSP) JIRA HAL-166
--                     1.1, 2021-12-03 Added tags, JIRA HLP-140
--                     1.2, 2021-12-05 Added P_MODIFIED by to control whether keywords are system generated or not
--                     1.3, 2022-11-17 Updated substr. to handle +500 char keywords (truncate)  https://insife.atlassian.net/browse/HLP-2847
--                     1.4, 2023-01-01 PSP, Remove the update block (it is meaningless as the count now checks for boh the keyword and the context > There is nothing to update if they already match) https://insife.atlassian.net/browse/HLP-2869
--                     1.5, 2023-05-25 PSP, HLP-5112 Changed default score to 0
--                     1.6, 2023-10-01 PSP, (HLP-6280) Restored the p_update logic - now with an extra check to ensure that double entries cannot happen  
--                     1.7, 2023-10-16 VK, HLP-6532 Added WWUID to the update exclusion list
--                     1.8, 2023-11-03 PSP, HLP-6945 Added CLASSIFICATION to the update exclusion list 
--                     1.9, 2023-11-09 PSP,  HLP-7043 Added score to fields being refreshed in update mode.
--                      
------------------------------------------------  
    l_exists         number;
    l_keyword        varchar2(500 char) := substr(p_keyword, 1, 500);
    l_context_exists number;
begin
    select
        count(1)
    into l_exists
    from
        gom_process_master_x_keywords
    where
            context = p_context
        and keyword = l_keyword
        and master_id = p_master_id;

    select
        count(1)
    into l_context_exists
    from
        gom_process_master_x_keywords
    where
            context = p_context
        and master_id = p_master_id;

    -- Update existing context entry (p_update flag is set and the context already exists with a different value)
    if
        p_update = 1
        and l_context_exists > 0
        and p_context not in ( 'TAG', 'WWUID', 'CLASSIFICATION' )
    then
        update gom_process_master_x_keywords
        set
            score = p_score,
            modified_time = current_timestamp,
            keyword = l_keyword
        where
                master_id = p_master_id
            and context = p_context;

    -- Insert - keyword/context not already present
    elsif l_exists = 0 then
        insert into gom_process_master_x_keywords (
            master_id,
            keyword,
            context,
            confidence,
            create_time,
            modified_time,
            id,
            score,
            modified_by
        ) values ( p_master_id,
                   l_keyword,
                   p_context,
                   null,
                   current_timestamp,
                   current_timestamp,
                   gom_master_keywords_seq.nextval,
                   p_score,
                   p_modified_by );

    end if;

end;
/

