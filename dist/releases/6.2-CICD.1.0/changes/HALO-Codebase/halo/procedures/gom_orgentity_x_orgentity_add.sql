-- liquibase formatted sql
-- changeset HALO:1764246503213 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_orgentity_x_orgentity_add.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_orgentity_x_orgentity_add.sql:null:82ec3a91e81754c4f1302cb0fa42ae7e485d8d5d:create

create or replace procedure halo.gom_orgentity_x_orgentity_add (
    p_oxo_orgentity_linked_id in number,
    p_orgentity_id            in number
) is 
------------------------------------------------ 
-- Purpose:           Creates a link between two orgentities. 
-- Input/Output:      p_orgentity_id: ID of the master (parent organization) to link 
--                    p_orgentity_id: ID of the master record (organization) 
-- Version:            1.0, 2020-04-01 PSP Created (HALO 2.2) 
------------------------------------------------  
    p_revision number;
begin
    p_revision := gom_current_prec_revision(p_orgentity_id);
    insert into gom_orgentity_x_orgentity (
        oxo_orgentity_id,
        oxo_orgentity_linked_id,
        oxo_orgentity_revision
    ) values ( p_orgentity_id,
               p_oxo_orgentity_linked_id,
               p_revision );

exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The organization has already been added ---- ');
end;
/

