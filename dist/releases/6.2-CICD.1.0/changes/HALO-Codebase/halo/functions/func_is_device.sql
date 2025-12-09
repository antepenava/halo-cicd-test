-- liquibase formatted sql
-- changeset HALO:1764243445551 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\func_is_device.sql
-- sqlcl_snapshot src/database/halo/functions/func_is_device.sql:null:0f5c3c25942f320aceab3bb593100dbb0c9902b5:create

create or replace function halo.func_is_device (
    p_master_id  in number,
    p_revision   in number,
    p_product_id in number default 0
) return number 
 /****************************************************************
*  Purpose:  :  Function determines if an ICSR case is a ComboProduct case.
*               A case is considered if it at lease one product is a DEVICE or a ComboProduct.
*               If no product_id is pasted to the fuction, the function evalutes if the case
*               is a ComboProduct case.   
*               If the product_id is passed to the function, it evaluates if the product is
*               a comboProduct (i.e.  DEVICE or ComboProduct).
*     Input:    p_master_id,   p_revision,  p_product_id
*     Return    0  if the case / product is not a ComboProduct case or product.
*               > 0, number of ComboProduct in case, or 1 to test on Product.
******************************************************************/ is
    l_is_device number default 0;
begin
    if p_product_id = 0 then
        select
            count(*)
        into l_is_device
        from
            gom_e2br3_g_k prd
        where
                prd.master_id = p_master_id
            and prd.revision = p_revision
            and prd.product_type in ( 3, 4 );

    else
        select
            count(*)
        into l_is_device
        from
            gom_e2br3_g_k prd
        where
                prd.id = p_product_id
            and prd.product_type in ( 3, 4 );

    end if;

    return l_is_device;
end;
/

