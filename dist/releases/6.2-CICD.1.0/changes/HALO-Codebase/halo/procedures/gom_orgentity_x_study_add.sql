-- liquibase formatted sql
-- changeset HALO:1764246503294 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_orgentity_x_study_add.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_orgentity_x_study_add.sql:null:738438f05b3c33bb16c7d4ce835b60a7d0be46cc:create

create or replace procedure halo.gom_orgentity_x_study_add (
    p_study_id     in number,
    p_orgentity_id in number
) is 
------------------------------------------------ 
-- Purpose:           Creates a link between an organizational entity (current revision) and a study. 
-- Input/Output:      p_study_id: ID of the study to link 
--                    p_orgentity_id: ID of the organizational entity to link 
-- Version:            1.0, 2018-12-13 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    p_study_revision number;
    p_org_revision   number;
begin
    p_org_revision := gom_current_prec_revision(p_orgentity_id);
    if
        p_study_id is not null
        and p_orgentity_id is not null
        and p_org_revision is not null
    then
        insert into gom_orgentity_x_study (
            oxs_orgentityid,
            oxs_studyid,
            org_revision
        ) values ( p_orgentity_id,
                   p_study_id,
                   p_org_revision );

    end if;

exception
    when dup_val_on_index then
        raise_application_error(-20001, ' --- The list entry has already been added ---- ');
end;
/

