-- liquibase formatted sql
-- changeset HALO:1764246513354 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_process_master_x_territory_del.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_process_master_x_territory_del.sql:null:8a1b363744fb25c099d5710d693163ca3336762f:create

create or replace procedure halo.gom_process_master_x_territory_del (
    p_territory_id in number,
    p_master_id    in number
) is 
 ------------------------------------------------ 
-- Purpose:           Deletes a link between a master record and a territory. 
-- Input/Output:      p_territory_id: ID of the product to link 
--                    p_master_id: ID of the master record 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
--                     2.0 2020-03-28 PSP: Changed to link on master table instead of orgentity record (HALO 2.2) 
------------------------------------------------  
    p_revision number;
begin
    delete from gom_process_master_x_territory
    where
            gxt_revision = gom_current_prec_revision(p_master_id)
        and gxt_master_id = p_master_id
        and gxt_territory_id <> p_territory_id;

exception
    when others then
        raise_application_error(-20001, ' --- Unable to delete territory - please check that it is not already deleted ---- ');
end;
/

