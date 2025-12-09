-- liquibase formatted sql
-- changeset HALO:1764246512854 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_process_master_x_entity_add.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_process_master_x_entity_add.sql:null:959fe9ac2cfd5648cbff959907c11770b10f5ca9:create

create or replace procedure halo.gom_process_master_x_entity_add (
    p_entity_id in number,
    p_master_id in number
) is 
 ------------------------------------------------ 
-- Purpose:           Creates a link between an Agreement (current revision) and an organization that is part of the agreement . 
-- Input/Output:      p_entity_id: ID of the org. entity to link 
--                    p_agreement_id: ID of the agreement to link 
-- Version:            1.0, 2022-07-22 (MHP)
 
------------------------------------------------  
    p_revision number;
begin
    if
        p_entity_id is not null
        and p_master_id is not null
    then
        p_revision := gom_current_prec_revision(p_master_id);
        insert into gom_agreement_x_org (
            agreement_master_id,
            orgentity_id,
            agreement_revision
        ) values ( p_master_id,
                   p_entity_id,
                   p_revision );

    end if;
exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The list entry has already been added ---- ');
end;
/

