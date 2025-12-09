-- liquibase formatted sql
-- changeset HALO:1764243451411 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\get_unique_key.sql
-- sqlcl_snapshot src/database/halo/functions/get_unique_key.sql:null:d5d3f93d37eb5393ac7278e4916dff967e97907f:create

create or replace function halo.get_unique_key (
    p_process_record_id  in number,
    p_revision           in number default null,
    p_show_all_revisions number default 0
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Return the unique process record identifier based on prefix and process record id (used as S3 folder names).  
-- Input/Output:       p_process_record_id: Process record ID (from GOM_PROCESS_MASTER) 
--                     p_revision: record revision - if null, then use latest 
--                     p_show_all_revisions: Retrieve all keys accross all versions of the record if true - NO LONGER USED
-- Version:            1.0, 2018-02-03 
-- Changes:            1.0, Created (PSP) 
--                     2.0, 03-02-2021 (PSP) Added new parameter to controle whether or not to show all revisions
--                     3.0, 31-08-2021 (PSP) Updated to excluded prefix (JIRA HAL-37) 
------------------------------------------------ 
    unique_key varchar(500);
    rev        number;
    rev_string varchar2(10) := '';
begin 
   -- If no revision is passed, then use the latest record revision  
    if p_revision is null then
        select
            max(revision)
        into rev
        from
            gom_process_master
        where
            master_id = p_process_record_id;

    else
        rev := p_revision;
    end if;

    return p_process_record_id
           || '/REV'
           || rev;
end;
/

