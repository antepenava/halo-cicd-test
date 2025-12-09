-- liquibase formatted sql
-- changeset HALO:1764243453085 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_ci_canada_configuration.sql
-- sqlcl_snapshot src/database/halo/functions/gom_ci_canada_configuration.sql:null:e5f641a19cf47df71246aeaee075e339e4cccaf8:create

create or replace function halo.gom_ci_canada_configuration (
    p_form_group in number,
    p_transform  varchar2
) return clob is
    v_result clob := '{}';
-------------------------------------------------------------- 
-- Purpose:            Returns the ci textract configuartion
-- Input/Output:       
-- Version:            1.0, 2024-02-07 
-- Changes:            1.0, Created (ARYAN GOEL) 
--------------------------------------------------------------- 
begin
    select
        json_objectagg(parent_ich_field value json_objectagg(label value
            json_object(
                'label' value label,
                'HALO_KEY' value ich_field,
                'TRANSFORMATION' value transformation,
                'start_with' value start_with,
                'end_with' value end_with
            returning clob)
        returning clob) returning clob)
    into v_result
    from
        gom_form_configuration
    where
            form_id = p_form_group
        and parent_ich_field is not null -- parrent dataelement such as PATIENT_D
        and label is not null
        and transformation = p_transform
    group by
        parent_ich_field;
   --HALO_DB_LOGGER.WRITE_LOG ('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_CI_TEXTRACT_CONFIGURATION', 1 , ' JSON RESPONSE: ' || v_result);
    return v_result;
exception
    when others then
        halo_db_logger.write_log('CI',
                                 'HALO',
                                 'PDF_EXTRACTION',
                                 'GOM_CI_TEXTRACT_CONFIGURATION',
                                 4,
                                 'Unexpected Error in GOM_CI_TEXTRACT_CONFIGURATION: '
                                 || substr(sqlerrm, 1, 1000)
                                 || dbms_utility.format_error_backtrace());
end;
/

