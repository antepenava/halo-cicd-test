-- liquibase formatted sql
-- changeset HALO:1764246515488 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_risk_x_rmm_add.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_risk_x_rmm_add.sql:null:2b6202053eb8c1f17bce60b00e03765efe728ee1:create

create or replace procedure halo.gom_risk_x_rmm_add (
    p_risk_id in number,
    p_rmm_id  in number
) is 
 ------------------------------------------------ 
-- Purpose:            Populates the risk / rmm cross table with a new record 
-- Input/Output:       p_risk_id: Id of the risk record, p_rmm_id: Id of the rmm record 
-- Version:            1.0, 2019-06-10 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    p_rmm_revision  number;
    p_risk_revision number;
begin
    p_rmm_revision := gom_current_prec_revision(p_rmm_id);
    p_risk_revision := gom_current_prec_revision(p_risk_id);
    insert into gom_risk_x_rmm (
        rxr_riskid,
        rxr_rmmid,
        risk_revision,
        rmm_revision
    ) values ( p_risk_id,
               p_rmm_id,
               p_risk_revision,
               p_rmm_revision );

exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The list entry has already been added ---- ');
end;
/

