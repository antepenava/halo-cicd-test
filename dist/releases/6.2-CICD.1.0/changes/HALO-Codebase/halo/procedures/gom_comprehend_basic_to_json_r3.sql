-- liquibase formatted sql
-- changeset HALO:1764324916319 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_comprehend_basic_to_json_r3.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_comprehend_basic_to_json_r3.sql:null:db6eec53ea4335660c6c1837dcfea170761b5886:create

create or replace procedure halo.gom_comprehend_basic_to_json_r3 (
    p_p151_json         in clob,
    p_narrative         in clob default null,
    p_r3_json           out clob,
    p_comprehend_source out clob
) is 
------------------------------------------------ 
-- Purpose:            Converts a basic JSON form (Page 151) into E2B R3 json (for import into HALO) after applying Medical comprehend to the medical history field.
-- Changes:            1.0, Created (PSP) 2021-02-21
------------------------------------------------ 
-- Limitations (unsupported scenarios):
-- Problem: Only one date (how to distinguish "started in 200x" from "it stopped in 200x")
-- Detection of diagnosis vs symptom in AWS is not consitent
-- CONCOMITANT PRODUCTS NOT YET ADDED IN FINAL FORMAT
/* 
Sample input (Medical history):
Please refer to the structured fields for event details and suspect products. In addition to this, the following history applies:
In 2020, the patient complained about nausea after being treated with Hycamtin (to treat lung cancer).
From dec-2020 to jan-2021, the patient got redness while taking kodimagnyl to treat migraine.
Since 2013, the patient has been treated with Benadryl (for allergic rhinitis) without any issues reported.
The following test results are available:
The patients blood pressure was measured in jun-2020, result: 180/170 mmHG.
In 2019, the patients hemoglobin was 17.5 g/dL.
*/
    l_json_r3                 clob;
    l_master_id               number := gom_process_master_seq.nextval;
    l_medhist                 clob;
    l_medhist_raw             clob;
    l_false                   varchar2(10);
    l_true                    varchar2(10);
    l_report_type             number := 1; -- Spontaneous for this intake bot
    l_frequency_pre_text      varchar2(100) := 'Frequency: ';
    l_strength_pre_text       varchar2(100) := 'Strength: ';
    l_original_value_pre_text varchar2(100) := 'Reported value: ';
    l_test_res_unit_split     varchar2(5) := ' ';
    l_adjuststartoffset       number := 10;
    l_block_definition        varchar2(5) := '.';
begin
    begin
        select
            lv_charval1
        into l_false
        from
            gom_lv
        where
                lv_refid = 502
            and lv_charval2 = 'No';

        select
            lv_charval1
        into l_true
        from
            gom_lv
        where
                lv_refid = 502
            and lv_charval2 = 'Yes';

    exception
        when others then
            p_r3_json := 'Please check that list values are configured for True/false values';
    end;
/* Get Medical history via comprehend */
    select
        jt.medical_history
    into l_medhist_raw
    from
            json_table ( replace(p_p151_json, '\r\n', ' '), '$.MEDICAL_HISTORY'
                columns (
                    medical_history path '$'
                )
            )
        jt;

    l_medhist := l_medhist_raw;
    l_medhist := gom_comprehend_ws(l_medhist);
    with medhist_all as (
        select
            *
        from
            (
                select
                    id,
                    beginoffset,
                    text,
                    score,
                    category,
                    type,
                    traitsname,
                    traitsscore,
                    attrtype,
                    attrrelationshipscore,
                    attrrelationshiptype,
                    attrid,
                    attrtext,
                    attrscore,
                    instr(l_medhist_raw, l_block_definition, beginoffset - l_adjuststartoffset) logicalblock,
                    case
                        when category = 'TIME_EXPRESSION'
                             or ( type = 'DATE'
                                  and category = 'PROTECTED_HEALTH_INFORMATION' ) then
                            gom_date_soundex_r3(text)
                    end                                                                         fuzzydate
                from
                        json_table ( l_medhist, '$.Entities[*]'
                            columns (
                                id number ( 10 ) path '$.Id',
                                beginoffset number ( 10 ) path '$.BeginOffset',
                                endoffset number ( 10 ) path '$.EndOffset',
                                text varchar2 ( 255 ) path '$.Text',
                                score varchar2 ( 255 ) path '$.Score',
                                category varchar2 ( 255 ) path '$.Category',
                                type varchar2 ( 255 ) path '$.Type',
                                nested path '$.Traits[*]'
                                    columns (
                                        traitsname varchar2 ( 255 ) path '$.Name',
                                        traitsscore varchar2 ( 255 ) path '$.Score'
                                    ),
                                nested path '$.Attributes[*]'
                                    columns (
                                        attrtype varchar2 ( 255 ) path '$.Type',
                                        attrrelationshipscore varchar2 ( 255 ) path '$.RelationshipScore',
                                        attrrelationshiptype varchar2 ( 255 ) path '$.RelationshipType',
                                        attrid varchar2 ( 255 ) path '$.Id',
                                        attrtext varchar2 ( 255 ) path '$.Text',
                                        attrscore varchar2 ( 255 ) path '$.Score'
                                    )
                            )
                        )
                    dat
                order by
                    id asc
            )
        where
            fuzzydate is not null
            or not ( category = 'TIME_EXPRESSION'
                     or type = 'DATE' )
    ) -- Exclude records which are comprised of invalid dates
    , medhist as (
        select
            *
        from
            medhist_all
        where
            not ( category = 'PROTECTED_HEALTH_INFORMATION'
                  and type = 'DATE' ) /* Exclude dates caught as personal identifiers - onless a timeexpression for the same is not available (within same text block) */
        union all
    /* Get "standalone" dates in PHI records */
        select
            id,
            beginoffset,
            text,
            score,
            category,
            type,
            traitsname,
            traitsscore,
            attrtype,
            attrrelationshipscore,
            attrrelationshiptype, 
    
    /* For standalone dates, get the "best" parent by looking for a near-by Medical Condition entity (for multiple, get the first) */
            nvl(attrid,
                (
                select
                    min(id)
                from
                    medhist_all best_parent
                where
                    (best_parent.category) in('MEDICATION', 'TEST_TREATMENT_PROCEDURE')
                    and best_parent.logicalblock = medhist_all_sub.logicalblock
            )) attrid,
            attrtext,
            attrscore,
            logicalblock,
            fuzzydate
        from
            medhist_all medhist_all_sub
        where
            ( medhist_all_sub.category = 'PROTECTED_HEALTH_INFORMATION'
              and type = 'DATE' )
            and not exists (
                select
                    1
                from
                    medhist_all dupsearch
                where
                        dupsearch.beginoffset = medhist_all_sub.beginoffset
                    and dupsearch.fuzzydate = medhist_all_sub.fuzzydate
                    and dupsearch.category = 'TIME_EXPRESSION'
            )
    )       
--------------------------------------------
/* Build R3 structure */
--------------------------------------------
    select
        json_object(
            'CASE_ID' value l_master_id,
                    'CASE_NUM' value to_char(l_master_id),
                    'C_1_1' value to_char(l_master_id),
                    'C_1_3' value l_report_type,
                    'C_1_5' value to_char(current_date, 'YYYYMMDD'), /* flexible date search */
                    'C_1_5_CONF' value 1, /* flexible date search */
                    'NARRATIVES_H' value(
                json_object(
                    'CASE_ID' value l_master_id,
                    'H_1' value l_medhist_raw,
                    'H_2' value 'Automated intake'
                returning clob)
            ),
    
     /* --- PAST DRUG HISTORY  --------*/
                    'PAT_PAST_DRUG_D_8_R' value(
                select
                    json_arrayagg(
                        json_object(
                            'CASE_ID' value l_master_id,
                                    'ID' value jt.id,
                                    'D_8_R_1' value jt.text,
                                    'SEQNUM' value jt.id,
                                    'D_8_R_1_CONF' value nvl(jt.attrscore, 1) * nvl(jt.score, 1) * nvl(start_dates.attrscore, 1) * nvl
                                    (end_dates.attrscore, 1) * nvl(diagnosis.attrscore, 1) * nvl(reaction.attrscore, 1),
                                    'D_8_R_4' value start_dates.fuzzydate,
                                    'D_8_R_5' value end_dates.fuzzydate,
                                    'D_8_R_6A' value gom_get_common_profile_value('Dictionaries', 'MedDRA version'),
                                    'D_8_R_6B' value gom_meddra_soundex_r3(diagnosis.text),
                                    'D_8_R_7A' value gom_get_common_profile_value('Dictionaries', 'MedDRA version'),
                                    'D_8_R_7B' value gom_meddra_soundex_r3(reaction.text)
                        returning clob)
                    returning clob)
                from
                    (
                        select
                            id,
                            logicalblock,
                            beginoffset,
                            text,
                            score,
                            category,
                            type,
                            traitsname,
                            traitsscore,
                            attrtype,
                            attrrelationshipscore,
                            attrrelationshiptype,
                            attrid,
                            attrtext,
                            attrscore,
                            fuzzydate,
                            row_number()
                            over(partition by id
                                 order by
                                            id nulls last
                                    ) r
                        from
                            medhist
                        where
                                category = 'MEDICATION'
                            and type in('BRAND_NAME', 'GENERIC_NAME')
                    ) jt
                    left join(
                        select
                            row_number()
                            over(partition by attrid
                                 order by
                                     fuzzydate asc nulls last
                            ) r,
                            attrid,
                            fuzzydate,
                            text,
                            attrscore,
                            logicalblock
                        from
                            medhist
                        where
                            ((attrrelationshiptype = 'OVERLAP'
                              and category = 'TIME_EXPRESSION')
                             or(category = 'PROTECTED_HEALTH_INFORMATION'
                                and type = 'DATE')
                             and fuzzydate is not null)
                        order by
                            fuzzydate asc nulls last
                    ) start_dates on(start_dates.attrid = jt.id)
                                    and start_dates.r = 1
                    left join(
                        select
                            row_number()
                            over(partition by attrid
                                 order by
                                     fuzzydate asc nulls last
                            ) r,
                            attrid,
                            fuzzydate,
                            text,
                            attrscore,
                            logicalblock
                        from
                            medhist
                        where
                            ((attrrelationshiptype = 'OVERLAP'
                              and category = 'TIME_EXPRESSION')
                             or(category = 'PROTECTED_HEALTH_INFORMATION'
                                and type = 'DATE')
                             and fuzzydate is not null)
                        order by
                            fuzzydate asc nulls last
                    ) end_dates on(end_dates.attrid = jt.id)
                                  and end_dates.r = 2
        
        /* Indications - based on Diagnosis entities */
                    left join(
                        select
                            row_number()
                            over(partition by logicalblock
                                 order by
                                     traitsname asc nulls last
                            ) r,
                            attrid,
                            fuzzydate,
                            text,
                            attrscore,
                            logicalblock
                        from
                            medhist
                        where
                                category = 'MEDICAL_CONDITION'
                            and nvl(traitsname, 'X') in('DIAGNOSIS')
                        order by
                            logicalblock asc nulls last
                    ) diagnosis on(diagnosis.logicalblock = jt.logicalblock)
                                  and diagnosis.r < 4
        
         /* Reactions - based on Symptoms and signs entities */
                    left join(
                        select
                            row_number()
                            over(partition by logicalblock
                                 order by
                                     traitsname asc nulls last
                            ) r,
                            attrid,
                            fuzzydate,
                            text,
                            attrscore,
                            logicalblock
                        from
                            medhist
                        where
                                category = 'MEDICAL_CONDITION'
                            and(nvl(traitsname, 'X') in('SYMPTOM', 'SIGN', 'X')) /* Used for sort - we prioritize signs, then symptoms, then blank events (X) */
                        order by
                            logicalblock asc nulls last
                    ) reaction on(reaction.logicalblock = jt.logicalblock)
                                 and reaction.r < 4
                where
                    jt.r = 1 /* Get the first if multiple */
            ),
    
    /* --- EVENTS  --------*/

                    'EVENTS_E' value(
                select
                    json_arrayagg(
                        json_object(
                            'CASE_ID' value l_master_id,
                                    'ID' value null, /* Leave it to HALO to set the ID (sequence) */
                                    'E_I_1_1A' value jt.event_description,
                                    'E_I_2_1B' value gom_meddra_soundex_r3(jt.event_term),
                                    'E_I_4' value gom_date_soundex_r3(jt.start_date), -- Flexible date formats supported
                                    'E_I_5' value gom_date_soundex_r3(jt.end_date), -- Flexible date formats supported
                                    'E_I_7' value(
                                select
                                    max(lv_numval1)
                                from
                                    gom_lv
                                where
                                        lv_refid = 519
                                    and lv_charval1 = jt.outcome
                            ), -- Decode from HALO code list
                                    'E_I_3_1' value decode(jt.serious_yes_no, 'Yes', 3, 'No', 1,
                                                           2), /* Highlighted by reported */
                                    'E_I_3_2F' value decode(jt.serious_medically_significant,
                                                            'Yes',
                                                            l_true,
                                                            decode(jt.serious_significant, 'Yes', l_true, l_false)),
                                    'E_I_3_2C' value decode(jt.serious_hospitalized, 'Yes', l_true, l_false),
                                    'E_I_3_2D' value decode(jt.serious_short_term_effect, 'Yes', l_true, l_false),
                                    'E_I_3_2E' value decode(jt.serious_caused_abnormality, 'Yes', l_true, l_false),
                                    'E_I_3_2B' value decode(jt.serious_life_threatening, 'Yes', l_true, l_false),
                                    'E_I_3_2A' value decode(jt.serious_death, 'Yes', l_true, l_false),
                                    'E_I_2_1A' value gom_get_common_profile_value('Dictionaries', 'MedDRA version')
                        returning clob)
                    returning clob)
                from
                        json_table(p_p151_json,
                    '$.REACTIONS[*]'
                            columns(
                                event_description path '$.EVENT_DESCRIPTION',
                    event_term path '$.EVENT_TERM',
                    start_date path '$.START_DATE',
                    end_date path '$.END_DATE',
                    outcome path '$.OUTCOME',
                    serious_yes_no path '$.SERIOUS_YES_NO',
                    serious_mild path '$.SERIOUS_MILD',
                    serious_moderate path '$.SERIOUS_MODERATE',
                    serious_short_term_effect path '$.SERIOUS_SHORT_TERM_EFFECT',
                    serious_significant path '$.SERIOUS_SIGNIFICANT',
                    serious_medically_significant path '$.SERIOUS_MEDICALLY_SIGNIFICANT',
                    serious_hospitalized path '$.SERIOUS_HOSPITALIZED',
                    serious_caused_abnormality path '$.SERIOUS_CAUSED_ABNORMALITY',
                    serious_life_threatening path '$.SERIOUS_LIFE_THREATENING',
                    serious_death path '$.SERIOUS_DEATH'
                            )
                        )
                    as jt
            ),
    /* --- MED HISTORY  --------*/

                    'PAT_HIST_D_7_1' value(
                select
                    json_arrayagg(
                        json_object(
                            'CASE_ID' value l_master_id,
                                    'SEQ_NUM' value jt.id,
                                    'D_7_1_R_5' value l_original_value_pre_text || jt.text,
                                    'D_7_1_R_2' value start_dates.fuzzydate,
                                    'D_7_1_R_4' value end_dates.fuzzydate,
                                    'D_7_1_R_3' value
                                case 
                                      
                                          -- Ongoing tickmark logic
                                    when gom_time_exp_eqv_current_soundex(start_dates.text) = 1 then
                                        l_true
                                    when end_dates.fuzzydate is not null then
                                        l_false
                                    when start_dates.fuzzydate is not null then
                                        l_true
                                    when end_dates.text is null
                                         and start_dates.text is null then
                                        l_true
                                    else
                                        l_false
                                end,
                                    'D_7_1_R_1B' value gom_meddra_soundex_r3(jt.text),
                                    'D_7_1_R_1B_CONF' value jt.score * nvl(start_dates.attrscore, 1) * nvl(end_dates.attrscore, 1),
                                    'D_7_1_R_1A' value gom_get_common_profile_value('Dictionaries', 'MedDRA version')
                        returning clob)
                    returning clob)
                from
                    (
                        select
                            id,
                            logicalblock,
                            beginoffset,
                            text,
                            score,
                            category,
                            type,
                            traitsname,
                            traitsscore,
                            attrtype,
                            attrrelationshipscore,
                            attrrelationshiptype,
                            attrid,
                            attrtext,
                            attrscore,
                            fuzzydate,
                            row_number()
                            over(partition by id
                                 order by
                                            id nulls last
                                    ) r
                        from
                            medhist
                        where
                                category = 'MEDICAL_CONDITION'
                            and nvl(traitsname, 'X') in('DIAGNOSIS')
                    ) /* We only consider diagnosis for events */ jt
                    left join(
                        select
                            row_number()
                            over(partition by attrid
                                 order by
                                     fuzzydate asc
                            ) r,
                            attrid,
                            fuzzydate,
                            text,
                            attrscore,
                            logicalblock
                        from
                            medhist
                        where
                            ((attrrelationshiptype = 'OVERLAP'
                              and category = 'TIME_EXPRESSION')
                             or(category = 'PROTECTED_HEALTH_INFORMATION'
                                and type = 'DATE')
                             and fuzzydate is not null)
                        order by
                            fuzzydate asc
                    ) start_dates on(start_dates.attrid = jt.id)
                                    and start_dates.r = 1
                    left join(
                        select
                            row_number()
                            over(partition by attrid
                                 order by
                                     fuzzydate asc
                            ) r,
                            attrid,
                            fuzzydate,
                            text,
                            attrscore,
                            logicalblock
                        from
                            medhist
                        where
                            ((attrrelationshiptype = 'OVERLAP'
                              and category = 'TIME_EXPRESSION')
                             or(category = 'PROTECTED_HEALTH_INFORMATION'
                                and type = 'DATE')
                             and fuzzydate is not null)
                        order by
                            fuzzydate asc
                    ) end_dates on(end_dates.attrid = jt.id)
                                  and end_dates.r = 2
                where
                    jt.r = 1 /* We only want one row per unique history episide */
            ),
  
     /* --- PATIENT  --------*/

                    'PATIENT_D' value(
                select
                    json_object(
                        'CASE_ID' value l_master_id,
                                'D_2_2B' value 'a', -- Years
                                'D_2_2A' value jt.age_years,
                                'D_2_2A_CONF' value 1,
                                'D_1' value jt.initials,
                                'D_3' value jt.weight_kg,
                                'D_4' value jt.height_cm,
                                'D_5' value decode(jt.sex, 'Female', 2, 'Male', 1,
                                                   null),
                                'D_1_CONF' value 1,
                                'D_1_ID' value null,
                                'D_2_1' value null /* DOB - NOT USED */
                    returning clob)
                from
                        json_table(p_p151_json,
                    '$.PATIENT_DETAILS'
                            columns(
                                sex path '$.SEX',
                    age_years path '$.AGE_YEARS',
                    initials path '$.INITIALS',
                    height_cm path '$.HEIGHT_CM',
                    weight_kg path '$.WEIGHT_KG'
                            )
                        )
                    as jt
            ),
       
   /* --- PRODUCTS  --------*/

                    'PRODUCT_G_K' value 
        
        /* Suspect products */(
                select
                    json_arrayagg(
                        json_object(
                            'CASE_ID' value l_master_id,
                            'PRODUCT_ID' value jt.id,
                            'G_K_1' value 1, /* Suspect */
                            'G_K_1_CONF' value 1,
                            'G_K_2_2' value jt.medicine
                        returning clob)
                    )
                from
                        json_table(p_p151_json,
                    '$.SUSPECT_PRODUCTS[*]'
                            columns(
                                id path '$.ID',
                    medicine path '$.MEDICINE',
                    batch path '$.BATCH',
                    strength path '$.STRENGTH',
                    doses path '$.DOSES',
                    times path '$.TIMES',
                    per path '$.PER',
                    prod_start path '$.PROD_START',
                    prod_end path '$.PROD_END'
                            )
                        )
                    as jt
            ),
        
        /* Concomittant products */
        
 --        (SELECT JSON_ARRAYAGG(
 --
 --                    JSON_OBJECT(
 --                        'CASE_ID' value L_MASTER_ID, 
 --                        'PRODUCT_ID' VALUE null, /* Let HALO assign unique ID */
 --                        'G_K_1' VALUE 2, /* Concomittant */
 --                        'G_K_1_CONF' VALUE 1,
 --                        'G_K_2_2' value JT."MEDICINE",
 --                        'G_K_11' value JT."REASON"
 --                        
 --                        RETURNING CLOB
 --                        )
 --                      )
 --                FROM JSON_TABLE(P_P151_JSON, '$.OTHER_PRODUCTS[*]'
 --                       COLUMNS (
 --                                "MEDICINE" path '$.MEDICINE',
 --                                "REASON" path '$.REASON'
 --                                )
 --                       ) AS "JT" 
 --               )
 --    ,
  
     /* --- PRODUCTS DOSAGES --------*/

                    'PRODUCT_DOSE_G_K_4' value(
                select
                    json_arrayagg(
                        json_object(
                            'CASE_ID' value l_master_id,
                                    'SEQ_PRODUCT' value jt.id,
                                    'G_K_4_R_1A' value regexp_replace(jt.strength, '[^0-9]', ' '), /* Get the number part of the dose */
                                    'G_K_4_R_1B' value gom_dose_unit_soundex_r3(trim(regexp_replace(jt.strength, '[0-9]', ' '))), /* Get the non-number dose and do fuzzy search */
                                    'B_4_K_5_3' value null,
                                    'G_K_4_R_2' value jt.times,
                                    'G_K_4_R_3' value(
                                select
                                    max(lv_charval1)
                                from
                                    gom_lv
                                where
                                        lv_refid = 516
                                    and lv_charval2 = jt.per
                            ), /* There should only be one match - therefore MAX is safe */
                                    'G_K_4_R_4' value replace(jt.prod_start, '-', ''),
                                    'G_K_4_R_5' value replace(jt.prod_end, '-', ''),
                                    'G_K_4_R_7' value jt.batch
                        returning clob)
                    returning clob)
                from
                        json_table(p_p151_json,
                    '$.SUSPECT_PRODUCTS[*]'
                            columns(
                                id path '$.ID',
                    medicine path '$.MEDICINE',
                    batch path '$.BATCH',
                    strength path '$.STRENGTH',
                    doses path '$.DOSES',
                    times path '$.TIMES',
                    per path '$.PER',
                    prod_start path '$.PROD_START',
                    prod_end path '$.PROD_END'
                            )
                        )
                    as jt
            ),
    
    /* --- LAB TESTS  --------*/

                    'LAB_F_R' value(
                select
                    json_arrayagg(
                        json_object(
                            'CASE_ID' value l_master_id,
                                    'SEQ_NUM' value jt.id,
                                    'F_R_2_1' value jt.text,
                                    'F_R_2_2B' value gom_meddra_soundex_r3(jt.text),  /* Soundex search to get meddra Code*/
                                    'F_R_2_2A' value gom_get_common_profile_value('Dictionaries', 'MedDRA version'),
                                    'F_R_2_2A_CONF' value jt.score * nvl(jt_unit.attrscore, 1) * nvl(jt_value.attrscore, 1),
                                    'F_R_1' value start_dates.fuzzydate,
                                      /* If Unit and result is combined then split on first space */
                                    'F_R_3_2' value
                                case
                                    when jt_unit.id is not null
                                         and jt_value.id is not null then
                                        jt_value.attrtext
                                    when jt_unit.id is null then
                                        substr(jt.attrtext,
                                               1,
                                               instr(jt.attrtext, l_test_res_unit_split))
                                    else
                                        jt.attrtext
                                end, /* Code */
                                    'F_R_3_3' value
                                case
                                    when jt_unit.id is not null
                                         and jt_value.id is not null then
                                        gom_dose_unit_soundex_r3(jt_unit.attrtext)
                                    when jt_unit.id is null then
                                        gom_dose_unit_soundex_r3(substr(jt.attrtext,
                                                                        instr(jt.attrtext, l_test_res_unit_split),
                                                                        length(jt.attrtext)))
                                    else
                                        gom_dose_unit_soundex_r3(jt_unit.attrtext)
                                end, /* Unit */
                                    'F_R_3_4' value l_original_value_pre_text
                                                    || jt.text
                                                    || ' '
                                                    || jt_value.attrtext
                                                    || ' '
                                                    || jt_unit.attrtext
                        returning clob)
                    returning clob)
                from
                    (
                        select
                            id,
                            beginoffset,
                            text,
                            score,
                            category,
                            type,
                            traitsname,
                            traitsscore,
                            attrtype,
                            attrrelationshipscore,
                            attrrelationshiptype,
                            attrid,
                            attrtext,
                            attrscore,
                            fuzzydate,
                            row_number()
                            over(partition by id
                                 order by
                                            id nulls last
                                    ) r
                        from
                            medhist
                        where
                                category = 'TEST_TREATMENT_PROCEDURE'
                            and type in('TEST_NAME')
                    )       jt
                    left join medhist jt_unit on jt_unit.id = jt.id
                                                 and jt.category = 'TEST_TREATMENT_PROCEDURE'
                                                 and jt_unit.type = 'TEST_NAME'
                                                 and jt_unit.attrtype = 'TEST_UNIT'
                    left join medhist jt_value on jt_value.id = jt.id
                                                  and jt.category = 'TEST_TREATMENT_PROCEDURE'
                                                  and jt_value.type = 'TEST_NAME'
                                                  and jt_value.attrtype = 'TEST_VALUE'
                    left join(
                        select
                            row_number()
                            over(partition by attrid
                                 order by
                                     fuzzydate asc
                            ) r,
                            attrid,
                            fuzzydate,
                            text,
                            attrscore,
                            logicalblock
                        from
                            medhist
                        where
                            ((type = 'TIME_TO_TEST_NAME'
                              and category = 'TIME_EXPRESSION')
                             or(category = 'PROTECTED_HEALTH_INFORMATION'
                                and type = 'DATE')
                             and fuzzydate is not null)
                        order by
                            fuzzydate asc
                    )       start_dates on(start_dates.attrid = jt.id)
                                    and start_dates.r = 1
                where
                    jt.r = 1 /* Only get first unique record for each Lab test */
            )
        returning clob)
    into l_json_r3
    from
        dual;
-- Check if the conversion was successful - if not, return error message to caller
    if false then
        p_r3_json :=
            json_object(
                'ERROR' value 'GOM_COMPREHEND_BASIC_TO_JSON_R3: The comprehend data file could not be converted to JSON R3 format.'
            );
    end if;
    p_comprehend_source := l_medhist;
    p_r3_json := l_json_r3;
exception
    when others then
        p_r3_json :=
            json_object(
                'ERROR' value 'GOM_COMPREHEND_BASIC_TO_JSON_R3: Unable to convert comprehend data to R3 - ' || sqlerrm
            );
end;
/

