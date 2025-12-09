-- liquibase formatted sql
-- changeset HALO:1764246423692 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\whodd_b_mgmt.sql
-- sqlcl_snapshot src/database/halo/package_bodies/whodd_b_mgmt.sql:null:850be448cc56a126ab0442550c1b0cc43c43c714:create

create or replace package body halo.whodd_b_mgmt is

    function whodd_b_atc_text_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_ATC_TEXT', 1,
                                 'INFO: PROCESSING WHODD_B_ATC_TEXT_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_ATC_TEXT' value json_arrayagg(
                                    json_object(
                                        'SEQ_NUM' value rn
                                    )
                                order by
                                    rn
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_atc_text src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_ATC_TEXT ',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_ATC_TEXT_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_ATC_TEXT', 1,
                                     'INFO: PROCESSING WHODD_B_ATC_TEXT_LIST: ' || 'END');

    end whodd_b_atc_text_list;

    function whodd_b_atc_classification_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_ATC_CLASSIFICATION', 1,
                                 'INFO: PROCESSING WHODD_B_ATC_CLASSIFICATION_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_ATC_CLASSIFICATION' value json_arrayagg(
                                    json_object(
                                        'SEQ_NUM' value rn
                                    )
                                order by
                                    rn
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_atc_classification src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_ATC_CLASSIFICATION ',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_ATC_CLASSIFICATION_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_ATC_CLASSIFICATION', 1,
                                     'INFO: PROCESSING WHODD_B_ATC_CLASSIFICATION_LIST: ' || 'END');

    end whodd_b_atc_classification_list;

    function whodd_b_countries_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_COUNTRIES', 1,
                                 'INFO: PROCESSING WHODD_B_COUNTRIES_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_COUNTRIES' value json_arrayagg(
                                    json_object(
                                        'SEQ_NUM' value rn
                                    )
                                order by
                                    rn
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_countries src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_COUNTRIES ',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_COUNTRIES_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_COUNTRIES', 1,
                                     'INFO: PROCESSING WHODD_B_COUNTRIES_LIST: ' || 'END');

    end whodd_b_countries_list;

    function whodd_b_drug_dict_list (
        p_resume_code in number
    ) return clob is
    -- Declare a variable to store the JSON result
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_DRUG_DICT', 1,
                                 'INFO: PROCESSING WHODD_B_DRUG_DICT_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_DRUG_DICT' value json_arrayagg(
                                    json_object(
                                        'SEQ_NUM' value rn
                                    )
                                order by
                                    rn
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_drug_dict src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_DRUG_DICT ',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_DRUG_DICT_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_DRUG_DICT', 1,
                                     'INFO: PROCESSING WHODD_B_DRUG_DICT_LIST: ' || 'END');

    end whodd_b_drug_dict_list;

    function whodd_b_ingredients_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_INGREDIENTS', 1,
                                 'INFO: PROCESSING WHODD_B_INGREDIENTS_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_INGREDIENTS' value json_arrayagg(
                                    json_object(
                                        'SEQ_NUM' value rn
                                    )
                                order by
                                    rn
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_ingredients src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_INGREDIENTS ',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_INGREDIENTS_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_INGREDIENTS', 1,
                                     'INFO: PROCESSING WHODD_B_INGREDIENTS_LIST: ' || 'END');

    end whodd_b_ingredients_list;

    function whodd_b_dsource_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_DSOURCE', 1,
                                 'INFO: PROCESSING WHODD_B_DSOURCE_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_DSOURCE' value json_arrayagg(
                                    json_object(
                                        'SEQ_NUM' value rn
                                    )
                                order by
                                    rn
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_dsource src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_DSOURCE ',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_DSOURCE_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_DSOURCE', 1,
                                     'INFO: PROCESSING WHODD_B_DSOURCE_LIST: ' || 'END');

    end whodd_b_dsource_list;

    function whodd_b_manufacturers_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_MANUFACTURERS', 1,
                                 'INFO: PROCESSING WHODD_B_MANUFACTURERS_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_MANUFACTURERS' value json_arrayagg(
                                    json_object(
                                        'SEQ_NUM' value rn
                                    )
                                order by
                                    rn
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_manufacturers src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_MANUFACTURERS ',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_MANUFACTURERS_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_MANUFACTURERS', 1,
                                     'INFO: PROCESSING WHODD_B_MANUFACTURERS_LIST: ' || 'END');

    end whodd_b_manufacturers_list;

    function whodd_b_substances_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_SUBSTANCES', 1,
                                 'INFO: PROCESSING WHODD_B_SUBSTANCES_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_SUBSTANCES' value json_arrayagg(
                                    json_object(
                                        'SEQ_NUM' value rn
                                    )
                                order by
                                    rn
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_substances src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_SUBSTANCES ',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_SUBSTANCES_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_SUBSTANCES', 1,
                                     'INFO: PROCESSING WHODD_B_SUBSTANCES_LIST: ' || 'END');

    end whodd_b_substances_list;

    procedure call_whodd_b_list (
        p_meddra_type in varchar2,
        p_resume_code in number,
        p_result      out clob
    ) as
    begin
        if p_meddra_type = 'WHODD_B_ATC_TEXT' then
            p_result := whodd_b_atc_text_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'CALL_WHODD_B_LIST',
                                     3,
                                     'INFO: WHODD_B_ATC_TEXT_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_B_ATC_CLASSIFICATION' then
            p_result := whodd_b_atc_classification_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'CALL_WHODD_B_LIST',
                                     3,
                                     'INFO: WHODD_B_ATC_CLASSIFICATION_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_B_COUNTRIES' then
            p_result := whodd_b_countries_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'CALL_WHODD_B_LIST',
                                     3,
                                     'INFO: WHODD_B_COUNTRIES_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_B_DRUG_DICT' then
            p_result := whodd_b_drug_dict_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'CALL_WHODD_B_LIST',
                                     3,
                                     'INFO: WHODD_B_DRUG_DICT_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_B_INGREDIENTS' then
            p_result := whodd_b_ingredients_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'CALL_WHODD_B_LIST',
                                     3,
                                     'INFO: WHODD_B_INGREDIENTS_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_B_DSOURCE' then
            p_result := whodd_b_dsource_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'CALL_WHODD_B_LIST',
                                     3,
                                     'INFO: WHODD_B_DSOURCE_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_B_MANUFACTURERS' then
            p_result := whodd_b_manufacturers_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'CALL_WHODD_B_LIST',
                                     3,
                                     'INFO: WHODD_B_MANUFACTURERS_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_B_SUBSTANCES' then
            p_result := whodd_b_substances_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'CALL_WHODD_B_LIST',
                                     3,
                                     'INFO: WHODD_B_SUBSTANCES_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        else
            p_result := '{"error": "Invalid P_MEDDRA_TYPE value CHECK AGAIN"}';
        end if;
    exception
        when others then
            p_result := '{"statusCode":"-1", "errorMessage":"Unhandled error: '
                        || sqlerrm
                        || ' Please provide a valid list of parameters"}';
    end call_whodd_b_list; 

--***************************************************************************************************************
    function whodd_b_atc_text_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_ATC_TEXT', 1,
                                 'INFO: PROCESSING WHODD_B_ATC_TEXT_CONTENT_JSON: '
                                 || 'START '
                                 || ' ATC_CODE :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_ATC_TEXT' value json_arrayagg(
                                    json_object(
                                        'ATC_CODE' value atc_code,
                                        'ATC_LEVEL' value atc_level,
                                        'ATC_TEXT' value atc_text
                                    )
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_atc_text src
            )
        where
            rn in (
                select
                    value
                from
                    json_table ( p_code, '$[*]'
                        columns (
                            value path '$'
                        )
                    )
            );

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_ATC_TEXT_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_ATC_TEXT_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_ATC_TEXT_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_B_ATC_TEXT_CONTENT_JSON: ' || 'END');

    end whodd_b_atc_text_content_json;

    function whodd_b_atc_classification_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_ATC_CLASSIFICATION', 1,
                                 'INFO: PROCESSING WHODD_B_ATC_CLASSIFICATION_CONTENT_JSON: '
                                 || 'START '
                                 || ' DRUG_RECORD_NUMBER :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_ATC_CLASSIFICATION' value json_arrayagg(
                                    json_object(
                                        'DRUG_RECORD_NUMBER' value drug_record_number,
                                        'SEQ_NUM1' value seq_num1,
                                        'SEQ_NUM2' value seq_num2,
                                        'CHECK_DIGIT' value check_digit,
                                        'ATC_CODE' value atc_code,
                                                'YEAR_QUARTER' value year_quarter,
                                        'OFFICIAL_ATC_CODE' value official_atc_code,
                                        'P_CODE' value rn
                                    )
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_atc_classification src
            )
        where
            rn in (
                select
                    value
                from
                    json_table ( p_code, '$[*]'
                        columns (
                            value path '$'
                        )
                    )
            );

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_ATC_CLASSIFICATION_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_ATC_CLASSIFICATION_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_ATC_CLASSIFICATION_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_B_ATC_CLASSIFICATION_CONTENT_JSON: ' || 'END');

    end whodd_b_atc_classification_content_json;

    function whodd_b_countries_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_COUNTRIES', 1,
                                 'INFO: PROCESSING WHODD_B_COUNTRIES_CONTENT_JSON: '
                                 || 'START '
                                 || ' COUNTRY_CODE :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_COUNTRIES' value json_arrayagg(
                                    json_object(
                                        'COUNTRY_CODE' value country_code,
                                        'COUNTRY_NAME' value country_name
                                    )
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_countries src
            )
        where
            rn in (
                select
                    value
                from
                    json_table ( p_code, '$[*]'
                        columns (
                            value path '$'
                        )
                    )
            );

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_COUNTRIES_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_COUNTRIES_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_COUNTRIES_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_B_COUNTRIES_CONTENT_JSON: ' || 'END');

    end whodd_b_countries_content_json;

    function whodd_b_drug_dict_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_DRUG_DICT', 1,
                                 'INFO: PROCESSING WHODD_B_DRUG_DICT_CONTENT_JSON: '
                                 || 'START '
                                 || ' DRUG_RECORD_NUMBER :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_DRUG_DICT' value json_arrayagg(
                                    json_object(
                                        'DRUG_RECORD_NUMBER' value drug_record_number,
                                        'SEQ_NUM1' value seq_num1,
                                        'SEQ_NUM2' value seq_num2,
                                        'CHECK_DIGIT' value check_digit,
                                        'DESIGNATION' value designation,
                                                'REFERENCE_YEAR' value reference_year,
                                        'REFERENCE_CODE' value reference_code,
                                        'COMPANY_CODE' value company_code,
                                        'NUMB_INGREDIENTS' value numb_ingredients,
                                        'SALT_CODE' value salt_code,
                                                'YEAR_QUARTER' value year_quarter,
                                        'DRUG_NAME' value drug_name,
                                        'P_CODE' value rn
                                    )
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_drug_dict src
            )
        where
            rn in (
                select
                    value
                from
                    json_table ( p_code, '$[*]'
                        columns (
                            value path '$'
                        )
                    )
            );

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_DRUG_DICT_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_DRUG_DICT_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_DRUG_DICT_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_B_DRUG_DICT_CONTENT_JSON: ' || 'END');

    end whodd_b_drug_dict_content_json;

    function whodd_b_ingredients_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_INGREDIENTS', 1,
                                 'INFO: PROCESSING WHODD_B_INGREDIENTS_CONTENT_JSON: '
                                 || 'START '
                                 || ' DRUG_RECORD_NUMBER :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_INGREDIENTS' value json_arrayagg(
                                    json_object(
                                        'DRUG_RECORD_NUMBER' value drug_record_number,
                                        'SEQ_NUM1' value seq_num1,
                                        'SEQ_NUM2' value seq_num2,
                                        'CHECK_DIGIT' value check_digit,
                                        'CAS_NUMBER' value cas_number
                                    )
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_ingredients src
            )
        where
            rn in (
                select
                    value
                from
                    json_table ( p_code, '$[*]'
                        columns (
                            value path '$'
                        )
                    )
            );

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_INGREDIENTS_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_INGREDIENTS_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_INGREDIENTS_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_B_INGREDIENTS_CONTENT_JSON: ' || 'END');

    end whodd_b_ingredients_content_json;

    function whodd_b_dsource_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_DSOURCE', 1,
                                 'INFO: PROCESSING WHODD_B_DSOURCE_CONTENT_JSON: '
                                 || 'START '
                                 || ' REFERENCE_CODE :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_DSOURCE' value json_arrayagg(
                                    json_object(
                                        'REFERENCE_CODE' value reference_code,
                                        'REFERENCE' value reference,
                                        'COUNTRY_CODE' value country_code
                                    )
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_dsource src
            )
        where
            rn in (
                select
                    value
                from
                    json_table ( p_code, '$[*]'
                        columns (
                            value path '$'
                        )
                    )
            );

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_DSOURCE_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_DSOURCE_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_DSOURCE_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_B_DSOURCE_CONTENT_JSON: ' || 'END');

    end whodd_b_dsource_content_json;

    function whodd_b_manufacturers_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_MANUFACTURERS', 1,
                                 'INFO: PROCESSING WHODD_B_MANUFACTURERS_CONTENT_JSON: '
                                 || 'START '
                                 || ' COMPANY_CODE :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_MANUFACTURERS' value json_arrayagg(
                                    json_object(
                                        'COMPANY_CODE' value company_code,
                                        'NAME' value name,
                                        'COUNTRY_CODE' value country_code
                                    )
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_manufacturers src
            )
        where
            rn in (
                select
                    value
                from
                    json_table ( p_code, '$[*]'
                        columns (
                            value path '$'
                        )
                    )
            );

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_MANUFACTURERS_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_MANUFACTURERS_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_MANUFACTURERS_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_B_MANUFACTURERS_CONTENT_JSON: ' || 'END');

    end whodd_b_manufacturers_content_json;

    function whodd_b_substances_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_SUBSTANCES', 1,
                                 'INFO: PROCESSING WHODD_B_SUBSTANCES_CONTENT_JSON: '
                                 || 'START '
                                 || ' CAS_NUMBER :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_B_SUBSTANCES' value json_arrayagg(
                                    json_object(
                                        'CAS_NUMBER' value cas_number,
                                        'LANGUAGE_CODE' value language_code,
                                        'SUBSTANCE_NAME' value substance_name,
                                        'REFERENCE_YEAR' value reference_year,
                                        'REFERENCE_CODE' value reference_code
                                    )
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum rn,
                    src.*
                from
                    whodd_b_substances src
            )
        where
            rn in (
                select
                    value
                from
                    json_table ( p_code, '$[*]'
                        columns (
                            value path '$'
                        )
                    )
            );

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'WHODD_B_SUBSTANCES_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_B_SUBSTANCES_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'WHODD_B_SUBSTANCES_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_B_SUBSTANCES_CONTENT_JSON: ' || 'END');

    end whodd_b_substances_content_json;

    procedure call_whodd_b_content (
        p_input_json clob,
        p_result     out clob
    ) as
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'CALL_WHODD_B_CONTENT', 1,
                                 'INFO: PROCESSSING CALL_WHODD_B_CONTENT: ' || p_input_json);
            --||SUBSTR(P_INPUT_JSON,1,1000));
        for req_rec in (
            select
                *
            from
                json_table ( to_clob(p_input_json), '$[*]'
                    columns (
                        meddra_type varchar2 path '$.P_MEDDRA_TYPE',
                        p_code clob format json path '$.P_CODE'
                    )
                )
        )--, MEDDRA_VERSION NUMBER PATH '$.MEDDRA_VERSION', L_LANGUAGE VARCHAR2 PATH '$.LANGUAGE'
         loop
            if req_rec.meddra_type = 'WHODD_B_ATC_TEXT' then
                p_result := whodd_b_atc_text_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_B_MGMT',
                                         'CALL_WHODD_B_CONTENT',
                                         3,
                                         'INFO: WHODD_B_ATC_TEXT_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_B_ATC_CLASSIFICATION' then
                p_result := whodd_b_atc_classification_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_B_MGMT',
                                         'CALL_WHODD_B_CONTENT',
                                         3,
                                         'INFO: WHODD_B_ATC_CLASSIFICATION_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_B_COUNTRIES' then
                p_result := whodd_b_countries_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_B_MGMT',
                                         'CALL_WHODD_B_CONTENT',
                                         3,
                                         'INFO: WHODD_B_COUNTRIES_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_B_DRUG_DICT' then
                p_result := whodd_b_drug_dict_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_B_MGMT',
                                         'CALL_WHODD_B_CONTENT',
                                         3,
                                         'INFO: WHODD_B_DRUG_DICT_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_B_INGREDIENTS' then
                p_result := whodd_b_ingredients_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_B_MGMT',
                                         'CALL_WHODD_B_CONTENT',
                                         3,
                                         'INFO: WHODD_B_INGREDIENTS_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_B_DSOURCE' then
                p_result := whodd_b_dsource_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_B_MGMT',
                                         'CALL_WHODD_B_CONTENT',
                                         3,
                                         'INFO: WHODD_B_DSOURCE_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_B_MANUFACTURERS' then
                p_result := whodd_b_manufacturers_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_B_MGMT',
                                         'CALL_WHODD_B_CONTENT',
                                         3,
                                         'INFO: WHODD_B_MANUFACTURERS_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_B_SUBSTANCES' then
                p_result := whodd_b_substances_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_B_MGMT',
                                         'CALL_WHODD_B_CONTENT',
                                         3,
                                         'INFO: WHODD_B_SUBSTANCES_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            else
                halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_B_MGMT', 'CALL_WHODD_B_CONTENT', 1,
                                         'INFO: PROCESSSING ELSE BLOCK');
                p_result := '{"error": "Invalid P_MEDDRA_TYPE value.... please provide valid MedDRA TYPE"' || '}';
            end if;
        end loop;

    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_B_MGMT',
                                     'CALL_WHODD_B_CONTENT',
                                     4,
                                     'INFO: PROCESSSING CALL_WHODD_B_CONTENT  '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());
            -- Handle any other exceptions here
            p_result := '{"statusCode":"-1", "errorMessage":"Unhandled error: '
                        || sqlerrm
                        || dbms_utility.format_error_backtrace()
                        || ' Please provide a valid list of parameters"}';
    end call_whodd_b_content;

end whodd_b_mgmt;
/

