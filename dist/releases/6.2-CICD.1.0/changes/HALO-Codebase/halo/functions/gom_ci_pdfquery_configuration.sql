-- liquibase formatted sql
-- changeset HALO:1764243453627 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_ci_pdfquery_configuration.sql
-- sqlcl_snapshot src/database/halo/functions/gom_ci_pdfquery_configuration.sql:null:5f934fb9ef1260d1130937489e2eb53ecc3d6466:create

create or replace function halo.gom_ci_pdfquery_configuration (
    p_form_group in number
) return clob is
    v_result clob := '{}';
-------------------------------------------------------------- 
-- Purpose:            Returns the ci pdfquery configuartion
-- Input/Output:       
-- Version:            1.0, 2024-02-07 
-- Changes:            1.0, Created (ARYAN GOEL) 
---------------------------------------------------------------
begin
    select
        json_objectagg(parent_ich_field value json_objectagg(label value
            json_object(
                'label' value label,
                        'x0' value to_number(regexp_substr(coordinates, '[^,]+', 1, 1)),
                        'y0' value to_number(regexp_substr(coordinates, '[^,]+', 1, 2)),
                        'x1' value to_number(regexp_substr(coordinates, '[^,]+', 1, 3)),
                        'y1' value to_number(regexp_substr(coordinates, '[^,]+', 1, 4)),
                        'start_with' value start_with,
                        'end_with' value end_with,
                        'height' value height,
                        'width' value width,
                        'HALO_KEY' value ich_field,
                        'TRANSFORMATION' value transformation
             --'LOGIC' VALUE LOGIC
            returning clob)
        returning clob) returning clob)
    into v_result
    from
        gom_form_configuration
    where
            form_id = p_form_group
        and coordinates is not null
        and parent_ich_field is not null
        and ( transformation = '1,2'
              or transformation = '1,3'
              or transformation = '1' )
    group by
        parent_ich_field;
   --HALO_DB_LOGGER.WRITE_LOG ('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_CI_PDFQUERY_CONFIGURATION', 1 , ' JSON RESPONSE: ' || v_result);
    return v_result;
exception
    when others then
        halo_db_logger.write_log('CI',
                                 'HALO',
                                 'PDF_EXTRACTION',
                                 'GOM_CI_PDFQUERY_CONFIGURATION',
                                 4,
                                 'Unexpected Error in GOM_CI_PDFQUERY_CONFIGURATION: '
                                 || substr(sqlerrm, 1, 1000)
                                 || dbms_utility.format_error_backtrace());
end;
/

