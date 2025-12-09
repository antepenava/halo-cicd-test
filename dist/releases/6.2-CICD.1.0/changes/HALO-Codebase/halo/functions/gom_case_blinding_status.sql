-- liquibase formatted sql
-- changeset HALO:1764243451982 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_case_blinding_status.sql
-- sqlcl_snapshot src/database/halo/functions/gom_case_blinding_status.sql:null:24390f376485e83b1d064cce47123e4305b0c0cd:create

create or replace function halo.gom_case_blinding_status (
    p_master_id number,
    p_revision  number default null
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Determines the blinding status of a case 
-- Input/Output:        
-- Version:            1.0, 2020-09-03 PSP 
--                     2.0, 2021-04-05 PSP: Removed the user of truex
------------------------------------------------ 

    l_status    varchar2(15);
    l_blinded   number;
    l_unblinded number;
begin
    select
        count(1)
    into l_blinded
    from
        gom_e2br3_g_k
    where
            g_k_2_5 = 'true'
        and master_id = p_master_id
        and revision = nvl(p_revision,
                           gom_current_prec_revision(p_master_id));

    select
        count(1)
    into l_unblinded
    from
        gom_e2br3_g_k
    where
            g_k_2_5 = 'false'
        and master_id = p_master_id
        and revision = nvl(p_revision,
                           gom_current_prec_revision(p_master_id));

    if l_blinded > 0 then
        return 'BLINDED';
    elsif l_unblinded > 0 then
        return 'UNBLINDED';
    else
        return 'N/A';
    end if;

end;
/

