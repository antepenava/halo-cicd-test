-- liquibase formatted sql
-- changeset HALO:1764246515323 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_remove_keywords.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_remove_keywords.sql:null:3ee860cc717af69e31c98056794a0935f92ee295:create

create or replace procedure halo.gom_remove_keywords (
    p_master_id   in number,
    p_keyword     in varchar2,
    p_context     in varchar2,
    p_modified_by varchar2 default null
) as ------------------------------------------------ 
-- Purpose:            Adds a keyword value (if already present it is updated if P_UPDATE = 1)
-- Input/Output:       
-- Changes:            1.0, 2021-11-24 Created (PSP) JIRA HAL-166 
--                     1.1, 2021-12-05 Added filter to avoid deletion of manually added keywords
--                     1.2, 2021-12-11 Added filter to avoid removal of non-auto-tag keywords
--                     1.3, 2022-10-09 Update to skip removal of keywords without an owner https://insife.atlassian.net/browse/HLP-2484 
--                     1.4, 2022-11-17 Updated substr. to handle +500 char keywords (truncate)  https://insife.atlassian.net/browse/HLP-2847
------------------------------------------------  
    l_exists  number;
    l_keyword varchar2(500 char) := substr(p_keyword, 1, 500);
begin
    delete from gom_process_master_x_keywords
    where
            context = p_context
        and master_id = p_master_id
        and keyword = l_keyword
        and ( p_modified_by = modified_by ); -- Only the backend keyword processing uses this procedure, so we do not want to remove keywords unless done by a user
end gom_remove_keywords;
/

