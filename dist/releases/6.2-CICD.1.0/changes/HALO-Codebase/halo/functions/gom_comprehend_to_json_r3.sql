-- liquibase formatted sql
-- changeset HALO:1764324115052 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_comprehend_to_json_r3.sql
-- sqlcl_snapshot src/database/halo/functions/gom_comprehend_to_json_r3.sql:null:4bea5c61d36536a5d791250ef35c490486647077:create

create or replace function halo.gom_comprehend_to_json_r3 (
    p_comprehend_json in clob,
    p_narrative       in clob default null,
    p_master_id       number default null
) return clob is 
------------------------------------------------ 
-- Purpose:            Converts AWS Comprehend medical json into E2B R3 json (for import into HALO).
-- Changes:            1.0, Created (PSP) 2021-02-21
--                     2.0, Updated to re-use master ID from called (optional) 
------------------------------------------------ 
    l_json_r3                 clob;
    l_master_id               number := nvl(p_master_id, gom_process_master_seq.nextval);
    l_report_type             number;
    l_frequency_pre_text      varchar2(100) := 'Frequency: ';
    l_strength_pre_text       varchar2(100) := 'Strength: ';
    l_original_value_pre_text varchar2(100) := 'Reported value: ';
begin
-- Get report type
-- 1 = Spontaneous report
-- 2 = Report from study
-- 3 = Other
-- 4 = Not available to sender (unknown)
    if instr(
        lower(p_narrative),
        'spontaneous'
    ) > 0 then
        l_report_type := 1;
    elsif instr(
        lower(p_narrative),
        'study'
    ) > 0 then
        l_report_type := 2;
    else
        l_report_type := 3;
    end if;
-- ALL
    with comprehend as (
        select
            p_comprehend_json
        from
            dual
    ),
/* We default to years (a) - the age is found stripping the age unit part of the age entity */ patient_age as (
        select
            regexp_replace(jt."Text", '[^0-9]', '') json,
            jt."Score"                              score
        from
            comprehend so,
            json_table ( so.p_comprehend_json, '$.Entities[*]'
                    columns (
                        "Id" path '$."Id"',
                        "Category" path '$."Category"',
                        "Type" path '$."Type"',
                        "Text" path '$."Text"',
                        "Score" path '$."Score"',
                        row_number for ordinality
                    )
                )
            as jt
        where
                jt."Category" = 'PROTECTED_HEALTH_INFORMATION'
            and jt."Type" = 'AGE'
    ), first_date as (
        select
            gom_date_soundex_r3(jt."Text") json,
            jt."Score"                     score
        from
            comprehend so,
            json_table ( so.p_comprehend_json, '$.Entities[*]'
                    columns (
                        "Id" path '$."Id"',
                        "Category" path '$."Category"',
                        "Type" path '$."Type"',
                        "Text" path '$."Text"',
                        "Score" path '$."Score"',
                        row_number for ordinality
                    )
                )
            as jt
        where
                jt."Category" = 'PROTECTED_HEALTH_INFORMATION'
            and jt."Type" = 'DATE'
    ), patient as (
        select
            jt."Text"  json,
            jt."Score" score,
            jt."Id"
        from
            comprehend so,
            json_table ( so.p_comprehend_json, '$.Entities[*]'
                    columns (
                        "Id" path '$."Id"',
                        "Category" path '$."Category"',
                        "Type" path '$."Type"',
                        "Text" path '$."Text"',
                        "Score" path '$."Score"',
                        row_number for ordinality
                    )
                )
            as jt
        where
                jt."Category" = 'PROTECTED_HEALTH_INFORMATION'
            and jt."Type" = 'NAME'
    ), distinct_products as (
        select
            jt."Text"    drug,
            min(jt."Id") id -- We use this to convert similar products to the first occurence of the ID
        from
            comprehend so,
            json_table ( so.p_comprehend_json, '$.Entities[*]'
                    columns (
                        "Id" path '$."Id"',
                        "Category" path '$."Category"',
                        "Type" path '$."Type"',
                        "Text" path '$.Text'
                    )
                )
            as jt
        where
                jt."Category" = 'MEDICATION'
            and jt."Type" in ( 'BRAND_NAME', 'GENERIC_NAME' )
        group by
            jt."Text"
    ), distinct_events as (
        select
            jt."Text"    drug,
            min(jt."Id") id -- We use this to convert similar products to the first occurence of the ID
        from
            comprehend so,
            json_table ( so.p_comprehend_json, '$.Entities[*]'
                    columns (
                        "Id" path '$."Id"',
                        "Category" path '$."Category"',
                        "Type" path '$."Type"',
                        "Text" path '$.Text'
                    )
                )
            as jt
        where
                jt."Category" = 'MEDICAL_CONDITION'
            and jt."Type" in ( 'DX_NAME' )
        group by
            jt."Text"
    )
    select
        json_object(
            'CASE_ID' value l_master_id,
                    'CASE_NUM' value to_char(l_master_id),
                    'C_1_1' value to_char(l_master_id),
                    'C_1_3' value l_report_type,
                    'C_1_5' value nvl((
                select
                    json
                from
                    first_date
                where
                        rownum = 1
                    and 1 = 2 /* Turned off */
            ),
                                      to_char(current_date, 'YYYYMMDD')), /* flexible date search */
                    'C_1_4' value nvl((
                select
                    json
                from
                    first_date
                where
                        rownum = 1
                    and 1 = 2 /* Turned off */
            ),
                                      to_char(current_date, 'YYYYMMDD')), /* flexible date search */
                    'NARRATIVES_H' value(
                json_object(
                    'CASE_ID' value l_master_id,
                    'H_1' value p_narrative,
                    'H_2' value 'Automated intake'
                returning clob)
            ),
    
    /* --- Reporters --- */
                    'REPORTER_INFO_C_2_R' value(
                select
                    json_arrayagg(
                        json_object(
                            'CASE_ID' value l_master_id,
                            'REPORTEREMAILADDRESS' value n.recipient
                        )
                    )
                from
                    gom_notifications n
                where
                        n.master_id = l_master_id
                    and n.master_revision = 1
            ),
 
    /* --- EVENTS  --------*/

                    'EVENTS_E' value(
                select
                    json_arrayagg(
                        json_object(
                            'CASE_ID' value l_master_id,
                                    'ID' value jt."Id",
                                    'E_I_1_1A' value jt."Text",
                                    'E_I_1_1A_CONF' value jt."Score",
                                    'E_I_4' value gom_date_soundex_r3(jt_dates."Text"),
                                    'E_I_4_CONF' value jt_dates."Score",
                                    'E_I_2_1B' value gom_meddra_soundex_r3(jt."Text"),
                                    'E_I_2_1B_CONF' value jt."Score",
                                    'E_I_2_1A' value gom_get_common_profile_value('Dictionaries', 'MedDRA version')
                        returning clob)
                    returning clob)
                from
                         comprehend so
                    join
                        json_table(so.p_comprehend_json,
                    '$.Entities[*]'
                            columns(
                                "Id" path '$."Id"',
                    "Category" path '$."Category"',
                    "Type" path '$."Type"',
                    "Score" path '$."Score"',
                    "Text" path '$."Text"',
                    nested path '$.Traits[*]'
                                    columns(
                                        "TraitName" path '$.Name'
                                    )
                            )
                        )
                    as jt
                    left join
    
      /* EVENT DATES */
                        json_table(so.p_comprehend_json,
                    '$.Entities[*]'
                            columns(
                                "Id" path '$."Id"',
                    "Category" path '$."Category"',
                    "Type" path '$."Type"',
                    "Text" path '$."Text"',
                    "Score" path '$."Score"',
                    nested path '$.Attributes[*]'
                                    columns(
                                        "AttrId" path '$.Id',
                    "AttrScore" path '$."Score"',
                    "AttrRelationshipType" path '$.RelationshipType',
                    "AttrCategory" path '$.Category',
                    "AttrText" path '$."Text"'
                                    )
                            )
                        )
                    as jt_dates on jt_dates."AttrId" = jt."Id"
                                   and jt_dates."Category" = 'TIME_EXPRESSION'
                                   and jt_dates."Type" = 'TIME_TO_DX_NAME'
                                   and jt_dates."AttrRelationshipType" = 'OVERLAP' on jt."Category" = 'MEDICAL_CONDITION'
                                                                                      and jt."Type" = 'DX_NAME'
                                                                                      and("TraitName" in('SYMPTOM', 'SIGN'))
                where
                    jt."Id" in(
                        select
                            id
                        from
                            distinct_events
                    )
            ),
    
    
    /* --- MED HISTORY  --------*/

                    'PAT_HIST_D_7_1' value(
                select
                    json_arrayagg(
                        json_object(
                            'CASE_ID' value l_master_id,
                                    'ID' value jt."Id",
                                    'D_7_1_R_5' value l_original_value_pre_text || jt."Text",
                                    'D_7_1_R_5_CONF' value jt."Score",
                                    'D_7_1_R_2' value gom_date_soundex_r3(jt_dates."Text"),
                                    'D_7_1_R_2_CONF' value jt_dates."Score",
                                    'D_7_1_R_1B' value gom_meddra_soundex_r3(jt."Text"),
                                    'D_7_1_R_1B_CONF' value jt."Score",
                                    'D_7_1_R_1A' value gom_get_common_profile_value('Dictionaries', 'MedDRA version')
                        returning clob)
                    returning clob)
                from
                         comprehend so
                    join
                        json_table(so.p_comprehend_json,
                    '$.Entities[*]'
                            columns(
                                "Id" path '$."Id"',
                    "Category" path '$."Category"',
                    "Type" path '$."Type"',
                    "Score" path '$."Score"',
                    "Text" path '$."Text"',
                    nested path '$.Traits[*]'
                                    columns(
                                        "TraitName" path '$.Name',
                    "TraitScore" path '$.Score'
                                    )
                            )
                        )
                    as jt
                    left join
    
          /* HISTORY DATES */
                        json_table(so.p_comprehend_json,
                    '$.Entities[*]'
                            columns(
                                "Id" path '$."Id"',
                    "Category" path '$."Category"',
                    "Type" path '$."Type"',
                    "Text" path '$."Text"',
                    "Score" path '$."Score"',
                    nested path '$.Attributes[*]'
                                    columns(
                                        "AttrId" path '$.Id',
                    "AttrRelationshipType" path '$.RelationshipType',
                    "AttrCategory" path '$.Category',
                    "AttrScore" path '$.Score',
                    "AttrText" path '$."Text"'
                                    )
                            )
                        )
                    as jt_dates on jt_dates."AttrId" = jt."Id"
                                   and jt_dates."Category" = 'TIME_EXPRESSION'
                                   and jt_dates."Type" = 'TIME_TO_DX_NAME'
                                   and jt_dates."AttrRelationshipType" = 'OVERLAP' on jt."Category" = 'MEDICAL_CONDITION'
                                                                                      and jt."Type" = 'DX_NAME'
                                                                                      and("TraitName" = 'DIAGNOSIS')
                where
                    jt."Id" in(
                        select
                            id
                        from
                            distinct_events
                    )
            ),
                    'PATIENT_D' value(
                json_object(
                    'CASE_ID' value l_master_id,
                    'D_2_2B' value 'a',
                    'D_2_2A' value(
                        select
                            json
                        from
                            patient_age
                        where
                            rownum = 1
                    ), /* Only one age element - strip all non-numbers */
                    'D_2_2A_CONF' value(
                        select
                            score
                        from
                            patient_age
                        where
                            rownum = 1
                    ),
                    'D_1' value(
                        select
                            json
                        from
                            patient
                        where
                            rownum = 1
                    ),
                            'D_1_CONF' value(
                        select
                            score
                        from
                            patient
                        where
                            rownum = 1
                    ),
                    'D_1_ID' value(
                        select
                            "Id"
                        from
                            patient
                        where
                            rownum = 1
                    ),
                    'D_2_1' value null
                returning clob /* DOB currently not used */)
            ),
    
   /* --- PRODUCTS  --------*/

                    'PRODUCT_G_K' value(
                select
                    json_arrayagg(
                        json_object(
                            'CASE_ID' value l_master_id,
                            'PRODUCT_ID' value jt."Id",
                            'G_K_2_2' value jt."Text",
                            'G_K_2_2_CONF' value jt."Score",
                            'G_K_1' value 1, /* We assume that all products are suspect (worst case) */
                                    'G_K_1_CONF' value jt."Score", /* Use score for product */
                            'G_K_11' value jt_freq."AttrText"
                                           || ' '
                                           || jt_strength."AttrText"
                                           || ' '
                                           || jt_route."AttrText"
                        )
                    returning clob)
                from
                    comprehend so
                    left join
                        json_table(so.p_comprehend_json,
                    '$.Entities[*]'
                            columns(
                                "Id" path '$."Id"',
                    "Category" path '$."Category"',
                    "Type" path '$."Type"',
                    "Text" path '$."Text"',
                    "Score" path '$."Score"'
                            )
                        )
                    jt
                    left join
      /* FREQUENCY */
                        json_table(so.p_comprehend_json,
                    '$.Entities[*]'
                            columns(
                                "Id" path '$."Id"',
                    "Category" path '$."Category"',
                    "Type" path '$."Type"',
                    "Text" path '$."Text"',
                    "Score" path '$."Score"',
                    nested path '$.Attributes[*]'
                                    columns(
                                        "AttrId" path '$.Id',
                    "AttrRelationshipType" path '$.RelationshipType',
                    "AttrType" path '$.Type',
                    "AttrCategory" path '$.Category',
                    "AttrText" path '$."Text"',
                    "AttrScore" path '$."Score"'
                                    )
                            )
                        )
                    as jt_freq on jt_freq."Id" = jt."Id"
                                  and jt_freq."AttrCategory" = 'MEDICATION'
                                  and jt_freq."AttrType" = 'FREQUENCY'
                                  and jt_freq."AttrRelationshipType" = 'FREQUENCY'
                    left join
      /* STRENGTH */
                        json_table(so.p_comprehend_json,
                    '$.Entities[*]'
                            columns(
                                "Id" path '$."Id"',
                    "Category" path '$."Category"',
                    "Type" path '$."Type"',
                    "Text" path '$."Text"',
                    "Score" path '$."Score"',
                    nested path '$.Attributes[*]'
                                    columns(
                                        "AttrId" path '$.Id',
                    "AttrRelationshipType" path '$.RelationshipType',
                    "AttrType" path '$.Type',
                    "AttrCategory" path '$.Category',
                    "AttrText" path '$."Text"',
                    "AttrScore" path '$."Score"'
                                    )
                            )
                        )
                    as jt_strength on jt_strength."Id" = jt."Id"
                                      and jt_strength."AttrCategory" = 'MEDICATION'
                                      and jt_strength."AttrType" = 'STRENGTH'
                                      and jt_strength."AttrRelationshipType" = 'STRENGTH'
                    left join
      /* ROUTE_OR_MODE */
                        json_table(so.p_comprehend_json,
                    '$.Entities[*]'
                            columns(
                                "Id" path '$."Id"',
                    "Category" path '$."Category"',
                    "Type" path '$."Type"',
                    "Text" path '$."Text"',
                    "Score" path '$."Score"',
                    nested path '$.Attributes[*]'
                                    columns(
                                        "AttrId" path '$.Id',
                    "AttrRelationshipType" path '$.RelationshipType',
                    "AttrType" path '$.Type',
                    "AttrCategory" path '$.Category',
                    "AttrText" path '$."Text"',
                    "AttrScore" path '$."Score"'
                                    )
                            )
                        )
                    as jt_route on jt_route."Id" = jt."Id"
                                   and jt_route."AttrCategory" = 'MEDICATION'
                                   and jt_route."AttrType" = 'ROUTE_OR_MODE'
                                   and jt_route."AttrRelationshipType" = 'ROUTE_OR_MODE' on jt."Category" = 'MEDICATION'
                                                                                            and jt."Type" in('BRAND_NAME', 'GENERIC_NAME'
                                                                                            )
                where
                    jt."Id" in(
                        select
                            id
                        from
                            distinct_products
                    )
            ),
                    'PRODUCT_DOSE_G_K_4' value(
                select
                    json_arrayagg(
                        json_object(
                            'CASE_ID' value l_master_id,
                                    'SEQ_PRODUCT' value jt."Product Id",
                                    'G_K_4_R_8' value jt."Text",
                                    'G_K_4_R_8_CONF' value jt."Score",
                                    'G_K_4_R_1A' value regexp_replace(jt."Text", '[^0-9]', ''), /* Retrieve number value for dose */
                                    'G_K_4_R_1A_CONF' value jt."Score",
                                    'G_K_4_R_1B_CONF' value jt."Score",
                                    'G_K_4_R_1B' value gom_dose_unit_soundex_r3(regexp_replace(jt."Text", '[0-9 ]', ''))
                        returning clob)
                    returning clob          /* Flexible search on dose unit */)
                from
                    comprehend so,
                    json_table(so.p_comprehend_json,
                    '$.Entities[*]'
                            columns(
                                "Product Id" number path '$."Id"',
                    nested path '$.Attributes[*]'
                                    columns(
                                        "Type" path '$.Type',
                    "RelationshipType" path '$.RelationshipType',
                    "Category" path '$.Category',
                    "Text" path '$."Text"',
                    "Score" path '$."Score"'
                                    )
                            )
                        )
                    as jt
                where
                        jt."Category" = 'MEDICATION'
                    and jt."RelationshipType" in('DOSAGE', 'ROUTE_OR_MODE')
            ),
    
    
    /* --- TEST RESULTS --------*/

                    'LAB_F_R' value(
                select
                    json_arrayagg(
                        json_object(
                            'CASE_ID' value l_master_id,
                                    'SEQ_NUM' value jt."Lab Id",
                                    'F_R_2_1' value jt."Text",
                                    'F_R_2_1_CONF' value jt."Score",
                                    'F_R_2_2B' value gom_meddra_soundex_r3(jt."Text"),  /* Soundex search to get meddra Code*/
                                    'F_R_2_2B_CONF' value jt."Score",
                                    'F_R_2_2A' value gom_get_common_profile_value('Dictionaries', 'MedDRA version'),
                                    'F_R_3_2' value jt_result."AttrText",
                                    'F_R_3_2_CONF' value jt_result."AttrScore",
                                    'F_R_6' value l_original_value_pre_text
                                                  || jt."Text"
                                                  || ' '
                                                  || jt_result."AttrText"
                                                  || ' '
                                                  || jt_result_unit."AttrText",
                                    'F_R_3_3' value gom_dose_unit_soundex_r3(jt_result_unit."AttrText"), /* Flexible search for unit */
                                    'F_R_3_3_CONF' value jt_result_unit."Score"
                        returning clob)
                    returning clob)
                from
                         comprehend so
                    join
                        json_table(so.p_comprehend_json,
                    '$.Entities[*]'
                            columns(
                                "Id" path '$."Id"',
                    "Type" path '$."Type"',
                    "Lab Id" number path '$."Id"',
                    "Category" path '$.Category',
                    "Text" path '$."Text"',
                    "Score" path '$."Score"'
                            )
                        )
                    as jt
                    left join
        
      /* RESULT UNITS */
                        json_table(so.p_comprehend_json,
                    '$.Entities[*]'
                            columns(
                                "Id" path '$."Id"',
                    "Category" path '$."Category"',
                    "Type" path '$."Type"',
                    "Text" path '$."Text"',
                    "Score" path '$."Score"',
                    nested path '$.Attributes[*]'
                                    columns(
                                        "AttrId" path '$.Id',
                    "AttrRelationshipType" path '$.RelationshipType',
                    "AttrType" path '$.Type',
                    "AttrCategory" path '$.Category',
                    "AttrText" path '$."Text"',
                    "AttrScore" path '$."Score"'
                                    )
                            )
                        )
                    as jt_result_unit on jt_result_unit."Id" = jt."Id"
                                         and jt_result_unit."AttrCategory" = 'TEST_TREATMENT_PROCEDURE'
                                         and jt_result_unit."AttrType" = 'TEST_UNIT'
                                         and jt_result_unit."AttrRelationshipType" = 'TEST_UNIT'
                    left join
        
        /* RESULTS */
                        json_table(so.p_comprehend_json,
                    '$.Entities[*]'
                            columns(
                                "Id" path '$."Id"',
                    "Category" path '$."Category"',
                    "Type" path '$."Type"',
                    "Text" path '$."Text"',
                    "Score" path '$."Score"',
                    nested path '$.Attributes[*]'
                                    columns(
                                        "AttrId" path '$.Id',
                    "AttrRelationshipType" path '$.RelationshipType',
                    "AttrCategory" path '$.Category',
                    "AttrType" path '$.Type',
                    "AttrText" path '$."Text"',
                    "AttrScore" path '$."Score"'
                                    )
                            )
                        )
                    as jt_result on jt_result."Id" = jt."Id"
                                    and jt_result."AttrCategory" = 'TEST_TREATMENT_PROCEDURE'
                                    and jt_result."AttrType" = 'TEST_VALUE'
                                    and jt_result."AttrRelationshipType" = 'TEST_VALUE' on jt."Category" = 'TEST_TREATMENT_PROCEDURE'
                                                                                           and jt."Type" = 'TEST_NAME'
            )
        returning clob)
    into l_json_r3
    from
        dual;
-- Check if the conversion was successful - if not, return error message to caller
    if false then
        return
            json_object(
                'ERROR' value 'GOM_COMPREHEND_TO_JSON_R3: The comprehend data file could not be converted to JSON R3 format.'
            );
    end if;
    return l_json_r3;
exception
    when others then
        return
            json_object(
                'ERROR' value 'GOM_COMPREHEND_TO_JSON_R3: Unable to convert comprehend data to R3 - ' || dbms_utility.format_error_backtrace
                ()
            );
end;
/

