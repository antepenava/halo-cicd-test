-- liquibase formatted sql
-- changeset HALO:1764246101223 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_validate_elements_count.sql
-- sqlcl_snapshot src/database/halo/functions/gom_validate_elements_count.sql:null:334edfbfcd41be8b9beed6a4ccaa627ff2960d1d:create

create or replace function halo.gom_validate_elements_count (
    p_page_id             in number default null,
    p_master_id           in number,
    p_element_name        in varchar2 default null,
    p_score_type          in number default null,
    p_other_pages         in varchar2 default null,
    p_execute_validations number default 1,
    p_wf_task_id          number default 0
) return number is 
------------------------------------------------ 
-- Purpose:            This function shows validation error count from the quality score framework. The function assumes that the validation procedure GOM_VALIDATE_ELEMENTS is executed.
-- Input/Output:       
--                     p_page_id: Form / Page ID
--                     p_element_name: Name of element
--                     p_master_id: Record ID to validate
--                     p_score_type: Scores to validate (null for all)
--                     p_other_pages: Colon-separated list of pages to validate (in addition to p_page_id)
-- Changes:            1.0, PSP, 05-04-2021 HALO 3.0
--                     2.0, PSP, 23-09-2021 HALO 4.0, JIRA HAL-92
--                     2.1, PSP, 08-12-2021 The field gom_lv.lv_numval2 where lv_refid = 103 repuposed to hide fields (previously used for Confidence score). Added page 119
--                     2.2  DH,  23-07-2024 Added new paramater p_wf_task_id which is used to calculate count based on validations that are configured for specific workflows
------------------------------------------------ 
    l_count   number;
    l_currrev number := gom_current_prec_revision(p_master_id);
begin
    if
        p_master_id is not null
        and p_execute_validations = 1
    then
        select
            count(1)
        into l_count
        from
                 gom_lv form_element_link
            join gom_lv              elem on elem.lv_refid = 103
                                and elem.lv_numval1 = form_element_link.lv_numval2
            join gom_lv              val on val.lv_refid = 104
                               and val.lv_numval1 = form_element_link.lv_numval3
            join gom_master_metadata m on m.master_id = p_master_id
                                          and m.master_revision = l_currrev
                                          and m.dataelement_id = form_element_link.lv_id
                                          and ( m.score_type = p_score_type
                                                or p_score_type is null )
                                          and score < nvl(elem.lv_numval3, 1) -- Quality score score limit, default to 1 if not configured
                                          and nvl(elem.lv_numval2, 0) = 0 -- Field is not hidden
                                          and nvl(verified_state, 0) = 0
        where
                form_element_link.lv_refid = 102
            and ( ( val.lv_numval5 = 1
                    and p_score_type = 5 )
                  or nvl(val.lv_numval5, 0) = 0 )
            and ( form_element_link.lv_numval1 = p_page_id
                  or form_element_link.lv_numval1 = 119
                  or p_page_id is null
                  or gom_check_multi_val_lov(p_other_pages, form_element_link.lv_numval1) = 1 )
            and ( nvl(val.lv_charval5, 0) = p_wf_task_id
                  or val.lv_charval5 is null );

    else
        l_count := 0;
    end if;

    return l_count;
exception
    when others then
        return 'ERROR: GOM_VALIDATE_ELEMENTS_COUNT - ' || sqlerrm;
end;
/

