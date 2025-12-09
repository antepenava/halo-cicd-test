-- liquibase formatted sql
-- changeset HALO:1764243453736 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_ci_textract_ml_configuration.sql
-- sqlcl_snapshot src/database/halo/functions/gom_ci_textract_ml_configuration.sql:null:a468eb82e382ca541caaff77b9e51ebc1a964373:create

create or replace function halo.gom_ci_textract_ml_configuration (
    p_form_group in number
) return clob is
    v_result clob := '{}';
---------------------------------------------------------------- 
-- Purpose:            Returns the ci textract_ml configuartion
-- Input/Output:       
-- Version:            1.0, 2024-02-07 
-- Changes:            1.0, Created (ARYAN GOEL) 
-----------------------------------------------------------------  
begin
    select
        json_objectagg(parent_ich_field value json_objectagg(label value
            json_object(
                'label' value label,
                'HALO_KEY' value ich_field,
                'TRANSFORMATION' value transformation,
                'LOGIC' value logic
            returning clob)
        returning clob) returning clob)
    into v_result
    from
        gom_form_configuration
    where
            form_id = p_form_group
        and parent_ich_field is not null
        and coordinates is null
        and label is not null
        and transformation = '2'
    group by
        parent_ich_field;
   --HALO_DB_LOGGER.WRITE_LOG ('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_CI_TEXTRACT_ML_CONFIGURATION', 1 , ' JSON RESPONSE: ' || v_result) ;
    return v_result;
exception
    when others then
        halo_db_logger.write_log('CI',
                                 'HALO',
                                 'PDF_EXTRACTION',
                                 'GOM_CI_TEXTRACT_ML_CONFIGURATION',
                                 4,
                                 'Unexpected Error in GOM_CI_TEXTRACT_ML_CONFIGURATION: '
                                 || substr(sqlerrm, 1, 1000)
                                 || dbms_utility.format_error_backtrace());
end;
/

