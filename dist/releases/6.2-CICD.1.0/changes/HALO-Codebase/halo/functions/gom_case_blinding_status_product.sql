-- liquibase formatted sql
-- changeset HALO:1764243452050 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_case_blinding_status_product.sql
-- sqlcl_snapshot src/database/halo/functions/gom_case_blinding_status_product.sql:null:31cbd7496effbdfb16e6e3ef6ffabc2ab40c1be2:create

create or replace function halo.gom_case_blinding_status_product (
    p_product_id number
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            Determines the blinding status of a case 
-- Input/Output:        
-- Version:            1.0, 2023-07-17 Stjepan Belcic --> Fucntion to decode blinding on product level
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
        and id = p_product_id;

    select
        count(1)
    into l_unblinded
    from
        gom_e2br3_g_k
    where
            g_k_2_5 = 'false'
        and id = p_product_id;

    if l_unblinded > 0 then
        return 'UNBLINDED';
    elsif l_blinded > 0 then
        return 'BLINDED';
    else
        return 'N/A';
    end if;

end;
/

