create or replace procedure halo.gom_rmd_x_rmm_add (
    p_rmd_id in number,
    p_rmm_id in number
) is 
------------------------------------------------ 
-- Purpose:           Creates a link between a Risk Management Document and a Risk Minimization Measure record 
-- Input/Output:      p_rmd_id: RMD to create the link for 
--                    p_rmm_id: RMM to create the link for 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    p_rmd_revision number;
    p_rmm_revision number;
begin
    p_rmm_revision := gom_current_prec_revision(p_rmm_id);
    p_rmd_revision := gom_current_prec_revision(p_rmd_id);
    insert into gom_rmd_x_rmm (
        rxr_rmdid,
        rxr_rmmid,
        rmd_revision,
        rmm_revision
    ) values ( p_rmd_id,
               p_rmm_id,
               p_rmd_revision,
               p_rmm_revision );

exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The list entry has already been added ---- ');
end;
/


-- sqlcl_snapshot {"hash":"ec188fc354834606cf95d5add1ff2667750b1d69","type":"PROCEDURE","name":"GOM_RMD_X_RMM_ADD","schemaName":"HALO","sxml":""}