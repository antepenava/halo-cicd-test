-- liquibase formatted sql
-- changeset HALO:1764246512950 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_process_master_x_product_add.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_process_master_x_product_add.sql:null:cfdd3434a2b5ae93c7ee132ee11e3c3286aee74b:create

create or replace procedure halo.gom_process_master_x_product_add (
    p_product_id in number,
    p_master_id  in number
) is 
 ------------------------------------------------ 
-- Purpose:           Creates a link between an organizational entity (current revision) and a product. 
-- Input/Output:      p_product_id: ID of the product to link 
--                    p_orgentity_id: ID of the organizational entity to link 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
--                     2.0, 2020-08-23 (PSP) Renamed from GOM_ORGENTITY_X_PRODUCT TO GOM_PROCESS_MASTER_X_PRODUCT; 
------------------------------------------------  
    p_revision number;
begin
    if
        p_product_id is not null
        and p_master_id is not null
    then
        p_revision := gom_current_prec_revision(p_master_id);
        insert into gom_process_master_x_product (
            gxp_master_id,
            gxp_product_id,
            gxp_revision
        ) values ( p_master_id,
                   p_product_id,
                   p_revision );

    end if;
exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The list entry has already been added ---- ');
end;
/

