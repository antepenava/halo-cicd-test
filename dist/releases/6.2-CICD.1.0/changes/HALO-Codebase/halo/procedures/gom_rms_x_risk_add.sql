-- liquibase formatted sql
-- changeset HALO:1764246515691 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_rms_x_risk_add.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_rms_x_risk_add.sql:null:3dd12359bcba1a873ae27e7fd89f2130b2088288:create

create or replace procedure halo.gom_rms_x_risk_add (
    p_risk_id in number,
    p_rms_id  in number
) is 
------------------------------------------------ 
-- Purpose:           Creates a link between a Risk Management Strategy and a risk 
-- Input/Output:      p_risk_id: Risk to create the link for 
--                    p_rms_id: RSM to create the link for 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    p_rms_revision  number;
    p_risk_revision number;
begin
    p_rms_revision := gom_current_prec_revision(p_rms_id);
    p_risk_revision := gom_current_prec_revision(p_risk_id);
    insert into gom_rms_x_risk (
        rxr_rmsid,
        rxr_riskid,
        risk_revision,
        rms_revision
    ) values ( p_rms_id,
               p_risk_id,
               p_risk_revision,
               p_rms_revision );

exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The list entry has already been added ---- ');
end;
/

