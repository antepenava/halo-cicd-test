-- liquibase formatted sql
-- changeset HALO:1764324960237 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_sync_master_territory.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_sync_master_territory.sql:null:a4bf5aca4638b224394dc12a77e344a7b0db6ded:create

create or replace procedure halo.gom_sync_master_territory (
    p_master_id    in number,
    p_territory_id in number
) as 
------------------------------------------------ 
-- Purpose:            This function sets the master territory to a specific value (existing territories are removed)  
-- Input/Output:       p_master_id: Record to sync territory in, p_territory_id: ID of the territory to sync into the master record 
-- Changes:            1.0, 2020-03-28 Created (PSP) HALO 2.2 
------------------------------------------------ 

begin
    if
        p_master_id is not null
        and p_territory_id is not null
    then
        begin
            gom_process_master_x_territory_add(p_territory_id, p_master_id);
        exception
            when others then
                null; -- Disregard expections (the only exception possible is that the country is already present) 
        end; 
 
    -- Delete all countries except the sync country in the current revision of the master record 
        delete from gom_process_master_x_territory
        where
                gxt_revision = gom_current_prec_revision(p_master_id)
            and gxt_master_id = p_master_id
            and gxt_territory_id <> p_territory_id;

    end if;
end;
/

