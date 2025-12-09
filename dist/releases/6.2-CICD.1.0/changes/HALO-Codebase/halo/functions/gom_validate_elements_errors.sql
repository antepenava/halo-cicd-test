-- liquibase formatted sql
-- changeset HALO:1764246101387 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_validate_elements_errors.sql
-- sqlcl_snapshot src/database/halo/functions/gom_validate_elements_errors.sql:null:4734d64ef720281498f31bad0f71cdcb90fc9d27:create

create or replace function halo.gom_validate_elements_errors (
    p_page_id      in number default null,
    p_master_id    in number,
    p_element_name in varchar2 default null,
    p_score_type   in number default 2,
    p_other_pages  in varchar2 default null
) return varchar2 is 
------------------------------------------------ 
-- Purpose:            This function shows validation errors from the quality score framework. The function assumes that the validation procedure GOM_VALIDATE_ELEMENTS is executed.
-- Input/Output:       
--                     p_page_id: Form / Page ID
--                     p_element_name: Name of element
--                     p_master_id: Record ID to validate
--                     p_score_type: 1 - confidence, 2 - quality
-- Changes:            1.0, PSP, 05-04-2021 HALO 3.0
--                     1.1, PSP, 08-12-2021 The field gom_lv.lv_numval2 where lv_refid = 103 repuposed to hide fields (previously used for Confidence score).
------------------------------------------------ 
    l_errmsg  clob;
    l_currrev number := gom_current_prec_revision(p_master_id);
begin
    if p_master_id is not null then
        select
            listagg(elem.lv_charval1
                    || ': '
                    || val.lv_charval3, ', ')
        into l_errmsg
        from
                 gom_lv form_element_link
            join gom_lv              elem on elem.lv_refid = 103
                                and elem.lv_numval1 = form_element_link.lv_numval2
            join gom_lv              val on val.lv_refid = 104
                               and val.lv_numval1 = form_element_link.lv_numval3
            join gom_master_metadata m on m.master_id = p_master_id
                                          and m.master_revision = l_currrev
                                          and m.dataelement_id = form_element_link.lv_id
                                          and m.score_type = p_score_type
                                          and score < nvl(elem.lv_numval3, 1) -- Quality score score limit, default to 1 if not configured
                                          and nvl(elem.lv_numval2, 0) = 0 -- Field is not hidden
                                          and nvl(verified_state, 0) != 1
        where
                form_element_link.lv_refid = 102
            and ( form_element_link.lv_numval1 = p_page_id
                  or p_page_id is null
                  or gom_check_multi_val_lov(p_other_pages, form_element_link.lv_numval1) = 1 );

    end if;

    return l_errmsg;
exception
    when others then
        return 'ERROR: GOM_VALIDATE_ELEMENTS_ERRORS - ' || sqlerrm;
end;
/

