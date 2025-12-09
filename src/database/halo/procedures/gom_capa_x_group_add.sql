create or replace procedure halo.gom_capa_x_group_add (
    p_group_id in number,
    p_capa_id  in number
) is 
------------------------------------------------ 
-- Purpose:           Create a link between a user group and a Capa 
-- Input/Output:      p_group_id: User group ID 
--                    p_capa_id: Capa ID 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    p_capa_revision number;
begin
    p_capa_revision := gom_current_prec_revision(p_capa_id);
    insert into gom_capa_x_group (
        cxg_capaid,
        cxg_groupid,
        capa_revision
    ) values ( p_capa_id,
               p_group_id,
               p_capa_revision );

exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The list entry has already been added ---- ');
end;
/


-- sqlcl_snapshot {"hash":"24b77f92c838a67541f7eea399d145ac11815c05","type":"PROCEDURE","name":"GOM_CAPA_X_GROUP_ADD","schemaName":"HALO","sxml":""}