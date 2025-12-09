-- liquibase formatted sql
-- changeset HALO:1764246515528 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_rmd_x_risk_add.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_rmd_x_risk_add.sql:null:cccad0d87982a8d8c73a0f24238a1f72a3467e4c:create

create or replace procedure halo.gom_rmd_x_risk_add (
    p_risk_id in number,
    p_rmd_id  in number
) is  
------------------------------------------------ 
-- Purpose:           Creates a link between a risk and a Risk Management Document record 
-- Input/Output:      p_risk_id: Risk to create the link for 
--                    p_rmd_id: RMD to create the link for 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    p_risk_revision number;
    p_rmd_revision  number;
begin
    p_rmd_revision := gom_current_prec_revision(p_rmd_id);
    p_risk_revision := gom_current_prec_revision(p_risk_id);
    insert into gom_rmd_x_risk (
        rxr_rmdid,
        rxr_riskid,
        rmd_revision,
        risk_revision
    ) values ( p_rmd_id,
               p_risk_id,
               p_rmd_revision,
               p_risk_revision );

exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The list entry has already been added ---- ');
end;
/

