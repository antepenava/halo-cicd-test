-- liquibase formatted sql
-- changeset HALO:1764324125982 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_get_page_validation_banner.sql
-- sqlcl_snapshot src/database/halo/functions/gom_get_page_validation_banner.sql:null:ec099c88d022b10251ba58ea22b7fef41c705fb7:create

create or replace function halo.gom_get_page_validation_banner (
    p_page_id             number,
    p_master_id           number,
    p_element_item        varchar2,
    p_response_item       varchar2,
    p_execute_validations number default 1,
    p_pk                  number default null,
    p_parent_pk           number default null
) return clob as
------------------------------------------------ 
-- Purpose:            This function returns a banner showing validation errors for the specified page and master_id
-- Input/Output:       
--                     p_page_id: ID of the page to validate
--                     p_master_id: Record ID to validate. Revision is not provided, as validation is always made against the current revision
--                     p_execute_validations: 1 to re-run validations
--                     p_element_item: Item to set when user accepts or rejects an issue
-- Changes:            1.0, PSP, 22-09-2021 HALO 4.0, JIRA HAL-92 
--                     1.1, PSP, 05-12-2021 Updated to remove accept/reject buttons from validations 
--                     1.2, PSP, 09-03-2022 Added confidence review
--                     1.3, VK,  10-07-2023 HLP-5619 Added dataelement name to score review, values are now showing the description instead the coded value
--                     1.4, VK,  31-07-2023 HLP-5878 Limited the number of validations to display to 15
--                     1.5, AJ,  24-03-2025 HLP-12799 added current task id in parameters while calling GOM_VALIDATE_ELEMENTS
------------------------------------------------ 

    l_errors           clob;
    l_master_id        number := p_master_id;
    l_current_revision number := gom_current_prec_revision(p_master_id);
    cursor l_nlp_recs is
    select
        id                                          id,
        master_id,
        create_time,
        dataelement_id,
        dataelement_name,
        score,
        score_type,
        reason_description,
        reason_id,
        master_revision,
        seq1,
        seq2,
        halo.gom_decode_dataelement_value(m.dataelement_value, m.dataelement_name)
        || decode(halo_pk_id, null, ' [NEW]', null) as dataelement_value,
        confidence_score,
        dataelement_value_override,
        parent_id,
        halo_pk_id,
        halo_parent_pk_id,
        lv.lv_charval2                              name
    from
        gom_master_metadata m
        left join gom_lv              lv on m.dataelement_name = lv.lv_charval1
                               and lv_refid = 103
    where
            master_id = l_master_id
        and master_revision = l_current_revision
        and dataelement_name in (
            select
                item_name
            from
                apex_application_page_items
            where
                page_id = p_page_id
        )
        and verified_state is null
        and score_type = 3

    /* To show items only for a specific child element (i.e. specific events) - enable this line */
    -- and (halo_pk_id = p_pk or p_pk is null)

        and ( halo_parent_pk_id = p_pk
              or p_parent_pk is null );

    cursor l_issues is
    select /*ID,
    ELEMENT,*/
        replace(error,
                element,
                gom_get_item_label(p_item_name => element)) as error,  
    --PAGE_ID,
    --SCORE,
        val_type,
    /*MASTER_ID,
    MASTER_REVISION,*/
        dataelement_value/*,
    DATAELEMENT_ID*/
    from
        gom_master_metadata_issues
    where
            master_id = l_master_id
        and master_revision = l_current_revision
        and page_id = p_page_id
    fetch first 15 rows only;

begin
    dbms_lob.createtemporary(l_errors, false);
    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_PAGE_VALIDATION_BANNER', 2,
                             'INFO: GOM_GET_PAGE_VALIDATION_BANNER:    MASTER_ID '
                             || l_master_id
                             || ' p_page_id  '
                             || p_page_id
                             || ' p_execute_validations '
                             || p_execute_validations
                             || ' p_pk '
                             || p_pk
                             || ' p_parent_pk '
                             || p_parent_pk);

    if p_execute_validations = 1 then
        begin
            gom_validate_elements(
                p_page_id   => p_page_id,
                p_master_id => l_master_id,
                p_task_id   => gom_wf_current_task_id(p_master_id)
            );

        exception
            when others then
                halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_PAGE_VALIDATION_BANNER', 4,
                                         'ERROR: GOM_GET_PAGE_VALIDATION_BANNER:    GOM_VALIDATE_ELEMENTS, MASTER_ID '
                                         || l_master_id
                                         || ' p_page_id  '
                                         || p_page_id
                                         || ', SQLERRM: '
                                         || sqlerrm);
        end;
    end if;

    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_PAGE_VALIDATION_BANNER', 2,
                             'INFO: GOM_GET_PAGE_VALIDATION_BANNER:  before l_ssies  MASTER_ID '
                             || l_master_id
                             || ' p_page_id  '
                             || p_page_id);

    begin
        for issue in l_issues loop
            if issue.val_type != 'Warning' then
                halo_db_logger.write_log('Core',
                                         'HALO',
                                         null,
                                         'GOM_GET_PAGE_VALIDATION_BANNER',
                                         2,
                                         'INFO: GOM_GET_PAGE_VALIDATION_BANNER:  in l_ssies  MASTER_ID '
                                         || l_master_id
                                         || '  issue.DATAELEMENT_VALUE '
                                         || dbms_lob.substr(issue.dataelement_value, 4000, 1)
                                         || ' issue.error  '
                                         || issue.error);

                dbms_lob.append(l_errors,
                                '<tr><td><font color="red"><span class="badge bg-danger">Validation error</span></font></td>'
                                || '<td>'
                                || apex_escape.html(dbms_lob.substr(issue.dataelement_value, 4000, 1)
                                                    || '. ' || issue.error)
                                || '</td></tr>');

            else
                halo_db_logger.write_log('Core',
                                         'HALO',
                                         null,
                                         'GOM_GET_PAGE_VALIDATION_BANNER',
                                         2,
                                         'INFO: GOM_GET_PAGE_VALIDATION_BANNER:  in l_ssies  MASTER_ID '
                                         || l_master_id
                                         || 'issue.DATAELEMENT_VALUE'
                                         || dbms_lob.substr(issue.dataelement_value, 4000, 1)
                                         || 'issue.error'
                                         || issue.error);

                dbms_lob.append(l_errors,
                                '<tr><td><font color="orange"><span class="badge bg-warning">Warning</span></font></td>'
                                || '<td>'
                                || apex_escape.html(dbms_lob.substr(issue.dataelement_value, 4000, 1)
                                                    || '. ' || issue.error)
                                || '</td></tr>');

            end if;
        end loop;
    exception
        when others then
            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_PAGE_VALIDATION_BANNER', 4,
                                     'ERROR: GOM_GET_PAGE_VALIDATION_BANNER:    l_issues, MASTER_ID '
                                     || l_master_id
                                     || ' p_page_id  '
                                     || p_page_id
                                     || ', SQLERRM: '
                                     || sqlerrm);
    end;

    begin
        for rec in l_nlp_recs loop
            dbms_lob.append(l_errors,
                            '<tr><td><a class="badge bg-primary ms-2" href="#" target="_blank">Score Review <i class="fas fa-fw fa-external-link-alt"></i></a></td><td><b>'
                            || apex_escape.html(rec.name)
                            || ' - '
                            || apex_escape.html(rec.dataelement_value)
                            || '</b> - Confidence score <b> '
                            || round(100 * rec.confidence_score, 1)
                            || '%</b></font></td>'  
    
            -- Enable to include accept/reject buttons (future functionality)
            /*|| '<td><a href="javascript:apex.item(''' || p_element_item || ''').setValue(''' || rec."ID" || '''); javascript:apex.item(''' 
            || p_response_item || ''').setValue(''1''); apex.submit(''ISSUERESPONSE'');" class="btn btn-sm btn-success mt-1"><i class="feather-sm" data-feather="thumbs-up"></i> Accept</a></td>'
            || '<td><a href="javascript:apex.item(''' || p_element_item || ''').setValue(''' || rec."ID" || '''); javascript:apex.item(''' 
            || p_response_item || ''').setValue(''2''); apex.submit(''ISSUERESPONSE'');" class="btn btn-sm btn-danger mt-1"><i class="feather-sm" data-feather="thumbs-down"></i> Reject</a></td>'
            */
                            || '</tr>');
        end loop;
    exception
        when others then
            halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_PAGE_VALIDATION_BANNER', 4,
                                     'ERROR: GOM_GET_PAGE_VALIDATION_BANNER:    l_nlp_recs, MASTER_ID '
                                     || l_master_id
                                     || ' p_page_id  '
                                     || p_page_id
                                     || ', SQLERRM: '
                                     || sqlerrm);
    end;

    halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_PAGE_VALIDATION_BANNER', 2,
                             'INFO: GOM_GET_PAGE_VALIDATION_BANNER:    MASTER_ID '
                             || l_master_id
                             || ' p_page_id  '
                             || p_page_id
                             || ' Validation error string: <table cellpadding = "2", cellspacing="10">'
                             || l_errors
                             || '</table><br />');

    return '<table cellpadding = "2", cellspacing="10">'
           || l_errors
           || '</table><br />';
    dbms_lob.freetemporary(l_errors);
exception
    when others then
        halo_db_logger.write_log('Core', 'HALO', null, 'GOM_GET_PAGE_VALIDATION_BANNER', 4,
                                 'ERROR: GOM_GET_PAGE_VALIDATION_BANNER:    MASTER_ID '
                                 || l_master_id
                                 || ' p_page_id  '
                                 || p_page_id
                                 || ', SQLERRM: '
                                 || sqlerrm);
end;
/

