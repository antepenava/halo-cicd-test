-- liquibase formatted sql
-- changeset HALO:1764243470317 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_parent_record_id.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_parent_record_id.sql:null:bc1a34cd12ec7cbda507a835b63e5bec26633682:create

create or replace function halo.gom_get_parent_record_id (
    p_master_id number
) return number as 
------------------------------------------------ 
-- Purpose:            Return the ID of the parent record 
-- Input/Output:       p_master_id: ID of the master record. Returns: ID of parant record (null if not found) 
-- Version:            1.0 
-- Changes:            1.0 2019-08-07, Created (PSP) 
------------------------------------------------ 
    v_parent_master_id number;
begin
    begin
        select
            master_parent_id
        into v_parent_master_id
        from
            gom_process_master
        where
                master_id = p_master_id
            and current_revision = 1;

    exception
        when no_data_found then
            null;
    end;

    return v_parent_master_id;
end;
/

