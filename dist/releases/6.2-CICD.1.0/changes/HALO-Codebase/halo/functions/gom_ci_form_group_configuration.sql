-- liquibase formatted sql
-- changeset HALO:1764243453185 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_ci_form_group_configuration.sql
-- sqlcl_snapshot src/database/halo/functions/gom_ci_form_group_configuration.sql:null:9593339a26dd55cde312788bca14631720794b2f:create

create or replace function halo.gom_ci_form_group_configuration return clob is
    v_result clob;
begin
   -- Initialize v_result to ensure it's not null
    v_result := empty_clob();
    select
        json_arrayagg(
            json_object(
                'form_name' value form_name,
                'classification_keys' value form_classification_keys,
                'language_code' value language_code,
                'form_id' value gom_form_master_config_id
            )
        returning clob)
    into v_result
    from
        gom_form_master_config
    where
            form_deactivated = 0
        and parent_form_id is not null;

   -- Log the JSON result (uncomment if needed)
   -- DBMS_OUTPUT.PUT_LINE('JSON Result: ' || v_result);
   -- HALO_DB_LOGGER.WRITE_LOG ('CI', 'HALO', 'PDF_EXTRACTION', 'GOM_CI_FORM_GROUP_CONFIGURATION', 1, ' JSON RESPONSE: ' || v_result);
    return v_result;
exception
    when others then
      -- Log the error with traceback
        halo_db_logger.write_log('CI',
                                 'HALO',
                                 'PDF_EXTRACTION',
                                 'GOM_CI_FORM_GROUP_CONFIGURATION',
                                 4,
                                 'Unexpected Error in GOM_CI_FORM_GROUP_CONFIGURATION: '
                                 || substr(sqlerrm, 1, 1000)
                                 || dbms_utility.format_error_backtrace());

      -- Optionally, re-raise the exception or return NULL if preferred
        raise;
end gom_ci_form_group_configuration;
/

