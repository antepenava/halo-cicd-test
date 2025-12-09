-- liquibase formatted sql
-- changeset HALO:1764246515613 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_rmd_x_territory_add.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_rmd_x_territory_add.sql:null:f4d250804c288a7347db512e004ed5d0ac60fc53:create

create or replace procedure halo.gom_rmd_x_territory_add (
    p_territory_id in number,
    p_rmd_id       in number
) is 
 ----------------------------------------------- 
-- Purpose:           Creates a link between a Risk Management Document and a Territory 
-- Input/Output:      p_rmd_id: RMD to create the link for 
--                    p_territory_id: Territory to create the link for 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    p_rmd_revision number;
begin
    p_rmd_revision := gom_current_prec_revision(p_rmd_id);
    insert into gom_rmd_x_territory (
        rxt_rmdid,
        rxt_territoryid,
        rmd_revision
    ) values ( p_rmd_id,
               p_territory_id,
               p_rmd_revision );

exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The list entry has already been added ---- ');
end;
/

