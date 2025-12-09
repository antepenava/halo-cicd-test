-- liquibase formatted sql
-- changeset HALO:1764246515653 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_rms_x_product_add.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_rms_x_product_add.sql:null:71566f085774afaf2f02d99ec69f15315f6b4224:create

create or replace procedure halo.gom_rms_x_product_add (
    p_product_id in number,
    p_rms_id     in number
) is 
------------------------------------------------ 
-- Purpose:           Creates a link between a Risk Management Strategy and a product 
-- Input/Output:      p_product_id: Product to create the link for 
--                    p_rms_id: RSM to create the link for 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    p_rms_revision number;
begin
    p_rms_revision := gom_current_prec_revision(p_rms_id);
    insert into gom_rms_x_product (
        rxp_rmsid,
        rxp_productid,
        rms_revision
    ) values ( p_rms_id,
               p_product_id,
               p_rms_revision );

exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The list entry has already been added ---- ');
end;
/

