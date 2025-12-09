-- liquibase formatted sql
-- changeset HALO:1764243453375 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_ci_getform_config.sql
-- sqlcl_snapshot src/database/halo/functions/gom_ci_getform_config.sql:null:7b698f64b2dfa686828a0d534be587654dbe1f70:create

create or replace function halo.gom_ci_getform_config (
    p_form_id   number,
    p_form_name varchar2
) return clob is
    v_result         clob := '{}'; -- Default value in case of exception
    v_form_transform number;

---------------------------------------------------------------------- 
-- Purpose:             This will return the ci getform configuartion
-- Input/Output:       
-- Version:            1.0, 2024-02-07 
-- Changes:            1.0, Created (ARYAN GOEL) 
----------------------------------------------------------------------- 
begin
    if upper(p_form_name) like '%CANADA%' then
        v_form_transform := '5';
    else
        v_form_transform := '6';
    end if;

    -- Retrieve the result of the functions and format them into a JSON object
    select
        json_object(
            'pdfquery_config' value gom_ci_pdfquery_configuration(p_form_id)
        format json,
                    'textractml_config' value gom_ci_textract_ml_configuration(p_form_id)
        format json,
                    'tabula_config' value gom_ci_canada_configuration(p_form_id, v_form_transform)
        format json returning clob)
    into v_result
    from
        dual;
    -- Logging JSON response
    --HALO_DB_LOGGER.WRITE_LOG('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_CI_GETFORM_CONFIG', 1, 'JSON RESPONSE: ' || v_result);
    return v_result;
exception
    when others then
        -- Log exception
        halo_db_logger.write_log('CI',
                                 'HALO',
                                 'PDF_EXTRACTION',
                                 'GOM_CI_GETFORM_CONFIG',
                                 4,
                                 'Unexpected Error in GOM_CI_GETFORM_CONFIG: '
                                 || substr(sqlerrm, 1, 1000)
                                 || dbms_utility.format_error_backtrace());

        return v_result; -- Return default value
end gom_ci_getform_config;
/

