-- liquibase formatted sql
-- changeset HALO:1764243468907 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_local_language_code.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_local_language_code.sql:null:06611721dd8737633776abc6e7068ec2e09b1581:create

create or replace function halo.gom_get_local_language_code (
    p_master_id number
) return varchar2 as 
------------------------------------------------ 
-- Purpose:            Return the Local language code of the record 
-- Input/Output:       p_master_id: ID of the master record. Returns: Local language code of the record (null if not found) 
-- Version:            1.0 
-- Changes:            1.0 2024-10-03, Created (AJ) 
------------------------------------------------ 
    v_local_language_code varchar2(10);
begin
    begin
        select
            local_language_code
        into v_local_language_code
        from
            gom_process_master
        where
                master_id = p_master_id
            and current_revision = 1;

    exception
        when no_data_found then
            null;
    end;

    return v_local_language_code;
end;
/

