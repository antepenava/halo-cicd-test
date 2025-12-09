-- liquibase formatted sql
-- changeset HALO:1764246385241 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\mq_dict_outbound_apis.sql
-- sqlcl_snapshot src/database/halo/package_bodies/mq_dict_outbound_apis.sql:null:b1a09e123021344311500d26379819619baa44db:create

create or replace package body halo.mq_dict_outbound_apis as

    function halo_mq_json 
/******************************************************************************************************************
File Name     : HALO_MQ_JSON
Purpose       : Mart To import Agreement JSON data to HALO
Input         : P_MQ_TYPE :- This is a parameter for MQ TYPE eg. SMQ,CMQ,NMQ,
                P_MEDDRA_CODE  :- This is the MedDRA Code for example LLT_Code, PT_CODE etc.,
                P_MEDDRA_VERSION :- Version of MedDRA to be loaded,
                P_LANGUAGE_CODE  :-Language Code of the MedDRA to be loaded,
                P_START_DATE  :- Start Date from which MedDra terms are to be updated/added,
                P_END_DATE  :- End Date upto which MedDRA terms are to be added/updated,
                P_RESUME_CODE :- Last LLT_Code for the current page/ This is used for pagination.
                P_ONLY_LATEST_REVISION:- 
Change Log    : Christian Pedersen, 27-MAY-2024: Removed hard-coded tenancy, basic formatting, removed most comments
                Madan Lal, 28-SEP-2022 Created Jira NVS-139,
                Nikhil Jain, 17/06/2024 HLP-9396, header update added due to code review (PSP)
                Nikhil Jain, 17/06/2024 HLP-9139, LV_CHARval3 will be selected instead of charval1 for lv_refid 102874

******************************************************************************************************************/ (
        p_mq_type              in varchar2,
        p_meddra_version       in number,
        p_language_code        in varchar2,
        p_start_date           in timestamp,
        p_end_date             in timestamp,
        p_resume_code          in number,
        p_only_latest_revision in varchar2
    ) return clob is
        v_result clob;
    begin
        halo_db_logger.write_log('MedDRA QUERY CDM', 'HALO', 'MQ_DICT_OUTBOUND_APIS', 'HALO_MQ_JSON', 1,
                                 'INFO: PROCESSSING HALO_MQ_JSON: ' || 'START');

        begin
            halo_db_logger.write_log('MedDRA QUERY CDM', 'HALO', 'MQ_DICT_OUTBOUND_APIS', 'HALO_MQ_JSON', 1,
                                     'INFO: PROCESSSING HALO_MQ_JSON: '
                                     || 'P_MEDDRA_VERSION '
                                     || p_meddra_version
                                     || '.P_MQ_TYPE '
                                     || p_mq_type);

            select
                json_arrayagg(
                    json_object(
                        'QUERY_CODE' value query_code,
                        'QUERY_NAME' value query_name,
                        'QUERY_STATUS' value status,
                        'QUERY_TYPE' value query_type,
                        'QUERY_REVISION' value query_revision
                    returning clob)
                returning clob)
            into v_result
            from
                (
                    select
                        *
                    from
                        (
                            select
                                smq_code as query_code,
                                smq_name as query_name,
                                status   as status,
                                'SMQ'    as query_type,
                                1        as query_revision
                            from
                                meddra_smq_list
                            where
                                    meddra_version = p_meddra_version
                                and language_code = p_language_code
                                and smq_code > nvl(p_resume_code, 0)
                                and 'SMQ' in (
                                    select
                                        value
                                    from
                                        json_table ( p_mq_type, '$[*]'
                                            columns (
                                                value path '$'
                                            )
                                        )
                                )
                            order by
                                smq_code
                        )
                    union
                    select
                        *
                    from
                        (
                            select distinct
                                pm.master_id                  query_code,
                                pm.master_title               as query_name,
                                decode(pm.master_deactivated, 0, 'A', 1, 'D',
                                       pm.master_deactivated) as status,
                                decode(pc.child_num_9, 102842, 'CMQ', 102868, 'NMQ',
                                       pc.child_num_9)        as query_type,
                                pm.revision                   query_revision
                            from
                                     gom_process_master pm
                                inner join gom_process_child pc on ( pm.master_id = pc.child_id
                                                                     and pm.revision = pc.child_revision )
                            where
                                    pm.master_lastchanged >= p_start_date
                                and pm.master_lastchanged <= p_end_date
                                and ( p_only_latest_revision = 'N'
                                      or ( p_only_latest_revision = 'Y'
                                           and pm.current_revision = 1 ) )
                                and pm.master_id > nvl(p_resume_code, 0)
                                and pm.master_wf_id = 2586
                                and pm.master_approved_revision = 1
                                and pc.page_id = 291
                                and decode(pc.child_num_9, 102842, 'CMQ', 102868, 'NMQ',
                                           pc.child_num_9) in (
                                    select
                                        value
                                    from
                                        json_table ( p_mq_type, '$[*]'
                                            columns (
                                                value path '$'
                                            )
                                        )
                                )
                            order by
                                pm.master_id
                        )
                ) tb
            where
                rownum <= k_page_size;

            if v_result is null then
                halo_db_logger.write_log('MedDRA QUERY CDM', 'HALO', 'MQ_DICT_OUTBOUND_APIS', 'HALO_MQ_JSON', 1,
                                         'INFO : PROCESSSING HALO_MQ_JSON: No data Found'
                                         || 'V_RESULT '
                                         || v_result);
            end if;

            return v_result;
        end;

    exception
        when others then
            halo_db_logger.write_log('MedDRA QUERY CDM',
                                     'HALO',
                                     'MQ_DICT_OUTBOUND_APIS',
                                     'HALO_MQ_JSON',
                                     4,
                                     'ERROR: PROCESSSING HALO_MQ_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end halo_mq_json;

    function halo_meddra_query_list
/******************************************************************************************************************
File Name     : HALO_MEDDRA_QUERY_LIST
Purpose       : Mart To import Agreement JSON data to HALO
Input         : P_REQUEST_JSON IN CLOB 
Change Log    : Madan Lal, 28-SEP-2022 Created Jira NVS-139,

******************************************************************************************************************/ (
        p_request_json in clob
    ) return clob is
        p_result     clob;
        v_start_date timestamp;
        v_end_date   timestamp;
    begin
        p_result := empty_clob();
        for mq_req in (
            select
                *
            from
                json_table ( p_request_json, '$[*]'
                    columns (
                        mq_type varchar2 ( 255 ) format json path '$.MQ_TYPE',
                        start_date varchar2 ( 50 ) path '$.START_DATE',
                        end_date varchar2 ( 50 ) path '$.END_DATE',
                        resume_code number path '$.RESUME_CODE',
                        only_latest_revision varchar2 ( 2 ) path '$.ONLY_LATEST_REVISION',
                        meddra_version number path '$.MEDDRA_VERSION',
                        language_code varchar2 ( 3200 ) path '$.LANGUAGE_CODE'
                    )
                )
        ) loop
            v_start_date := to_timestamp ( mq_req.start_date, 'DD-MM-RR fmHH24:fmMI:SSXFF' );
            v_end_date := to_timestamp ( mq_req.end_date, 'DD-MM-RR fmHH24:fmMI:SSXFF' );
            halo_db_logger.write_log('MedDRA CDM', 'HALO', 'MQ_DICT_OUTBOUND_APIS', 'HALO_MEDDRA_QUERY_LIST', 1,
                                     'INFO: PARAMETER VALIDATION: V_START_DATE-'
                                     || v_start_date
                                     || '. V_END_DATE-'
                                     || v_end_date);

            begin
                select
                        json_object(
                            'HALO_message' value
                                json_object(
                                    'MEDDRA' value
                                        json_object(
                                            'MEDDRA_QUERIES_LIST' value nvl(
                                                halo_mq_json(mq_req.mq_type, mq_req.meddra_version, mq_req.language_code, v_start_date
                                                , v_end_date,
                                                             mq_req.resume_code, mq_req.only_latest_revision),
                                                '[]'
                                            )
                                        format json returning clob)
                                returning clob)
                        returning clob)
                    data
                into p_result
                from
                    dual;

                return p_result;
                halo_db_logger.write_log('MedDRA CDM', 'HALO', 'MQ_DICT_OUTBOUND_APIS', 'HALO_MEDDRA_QUERY_LIST', 1,
                                         'INFO: PARAMETER VALIDATION: V_START_DATE-'
                                         || v_start_date
                                         || '. V_END_DATE-'
                                         || v_end_date);

            exception
                when others then
                    halo_db_logger.write_log('MedDRA CDM',
                                             'HALO',
                                             'MQ_DICT_OUTBOUND_APIS',
                                             'HALO_MEDDRA_QUERY_LIST',
                                             4,
                                             'ERROR: JSON CONSTRUCTION FAILED: '
                                             || substr(sqlerrm, 1, 1000)
                                             || '. '
                                             || dbms_utility.format_error_backtrace());

                    raise;
            end;

        end loop;

    exception
        when others then
            halo_db_logger.write_log('MedDRA CDM',
                                     'HALO',
                                     'MQ_DICT_OUTBOUND_APIS',
                                     'HALO_MEDDRA_QUERY_LIST',
                                     4,
                                     'ERROR: PROCESSSING MEDDRA_QUERY_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            return null;
            halo_db_logger.write_log('MedDRA QUERY CDM', 'HALO', 'MQ_DICT_OUTBOUND_APIS', 'HALO_MEDDRA_QUERY_LIST', 1,
                                     'INFO: PROCESSSING HALO_MEDDRA_QUERY_LIST: ' || 'END');

    end halo_meddra_query_list;

/*-------------------Child function of HALO_MEDDRA_SMQ_CONTENT---------------------------*/

    function smq_term_content_json (
        p_meddra_version in number,
        p_mq_code        in number,
        p_language_code  in varchar2
    ) return clob is

        term_code                  number(20, 0);
        term_level                 number(20, 0);
        term_scope                 number(20, 0);
        term_category              varchar2(1);
        term_weight                number(20, 0);
        term_status                varchar2(1);
        term_addition_version      varchar2(5);
        term_last_modified_version varchar2(5);
        last_modified_date         timestamp(6);
        output_json                clob;
        v_count                    number;
    begin
        halo_db_logger.write_log('MedDRA QUERY CDM', 'HALO', 'MQ_DICT_OUTBOUND_APIS', 'SMQ_TERM_CONTENT_JSON', 1,
                                 'INFO: PROCESSSING SMQ_TERM_CONTENT_JSON: '
                                 || 'P_MEDDRA_VERSION '
                                 || p_meddra_version
                                 || '.P_MQ_CODE '
                                 || p_mq_code);

        select
            json_arrayagg(
                json_object(
                    'TERM_CODE' value term_code,
                    'TERM_NAME' value null,
                    'TERM_LEVEL' value term_level,
                    'TERM_SCOPE' value term_scope,
                    'TERM_CATEGORY' value term_category,
                            'TERM_WEIGHT' value term_weight,
                    'TERM_STATUS' value term_status,
                    'TERM_ADDITION_VERSION' value term_addition_version,
                    'TERM_LAST_MODIFIED_VERSION' value term_last_modified_version,
                    'LAST_MODIFIED_DATE' value last_modified_date
                returning clob)
            returning clob)
        into output_json
        from
            (
                select
                    msc.term_code,
                    msc.term_level,
                    msc.term_scope,
                    msc.term_category,
                    msc.term_weight,
                    msc.term_status,
                    msc.term_addition_version,
                    msc.term_last_modified_version,
                    msc.last_modified_date
                from
                    meddra_smq_content msc
                where
                        msc.meddra_version = p_meddra_version
                    and msc.smq_code = p_mq_code
                    and msc.language_code = p_language_code
            )
        order by
            term_code;

        halo_db_logger.write_log('MedDRA QUERY CDM', 'HALO', 'MQ_DICT_OUTBOUND_APIS', 'SMQ_TERM_CONTENT_JSON', 1,
                                 'INFO: PROCESSSING SMQ_TERM_CONTENT_JSON: '
                                 || 'P_MEDDRA_VERSION '
                                 || p_meddra_version
                                 || '.P_MQ_CODE '
                                 || p_mq_code);

        return output_json;
    exception
        when others then
            halo_db_logger.write_log('MedDRA QUERY CDM',
                                     'HALO',
                                     'MQ_DICT_OUTBOUND_APIS',
                                     'SMQ_TERM_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSSING SMQ_TERM_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            return null;
    end smq_term_content_json;    
/*----------------------------------------parent function for generating SMQ Content JSON------------------------------------------------------------ */
    function halo_meddra_smq_content (
        p_mq_type        in varchar2,
        p_meddra_version in number,
        p_language_code  in varchar2,
        p_mq_code        in number
    ) return clob is
        output_json clob;
    begin
        halo_db_logger.write_log('MedDRA QUERY CDM', 'HALO', 'MQ_DICT_OUTBOUND_APIS', 'HALO_MEDDRA_SMQ_CONTENT', 1,
                                 'INFO: PROCESSSING HALO_MEDDRA_SMQ_CONTENT: '
                                 || 'P_MEDDRA_VERSION '
                                 || p_meddra_version
                                 || '.P_MQ_CODE '
                                 || p_mq_code);

        begin
            select
                json_object(
                    'HALO_message' value
                        json_object(
                            'MEDDRA' value
                                json_object(
                                    'MEDDRA_QUERIES_CONTENT' value(
                                        select
                                            json_arrayagg(
                                                json_object(
                                                    'MEDDRA_VERSION' value mq.meddra_version,
                                                            'QUERY_CODE' value mq.mq_code,
                                                            'MASTER_ID' value mq.master_id,
                                                            'QUERY_NAME' value mq.query_name,
                                                            'QUERY_REVISION' value mq.query_revision,
                                                            'QUERY_STATUS' value mq.query_status,
                                                            'QUERY_TYPE' value mq.query_type,
                                                            'LANGUAGE_CODE' value mq.language_code,
                                                            'QUERY_LEVEL' value mq.query_level,
                                                            'QUERY_SCOPE' value mq.query_scope,
                                                            'QUERY_DESCRIPTION' value mq.query_description,
                                                            'QUERY_SOURCE' value mq.query_source,
                                                            'QUERY_NOTE' value mq.query_note,
                                                            'QUERY_ALGORITHM' value mq.query_algorithm,
                                                            'QUERY_PRODUCT_CODE' value mq.product_code,
                                                            'LAST_MODIFIED_DATE' value mq.last_modified_date,
                                                            'QUERY_KANJI' value mq.smq_kanji,
                                                            'QUERY_DESC_KANJI' value mq.smq_desc_kanji,
                                                            'CONTENT' value nvl(
                                                        smq_term_content_json(p_meddra_version, p_mq_code, p_language_code),
                                                        '[ ]'
                                                    )
                                                format json returning clob)
                                            returning clob)
                                        from
                                            (
                                                with process_master as(
                                                    select
                                                        gpm.master_id,
                                                        gpm.revision,
                                                        gpm.source_system_ref,
                                                        gpm.master_wf_id,
                                                        gpc.page_id,
                                                        gpc.child_num_6
                                                    from
                                                             gom_process_master gpm
                                                        join gom_process_child gpc on(gpm.master_id = gpc.child_id
                                                                                      and gpm.revision = gpc.child_revision
                                                                                      and gpc.page_id = 291
                                                                                      and gpc.child_num_6 = p_meddra_version)
                                                )
                                                select distinct
                                                    sl.meddra_version,
                                                    sl.smq_code        as mq_code,
                                                    gpm.master_id      as master_id,
                                                    sl.smq_name        as query_name,
                                                    gpm.revision       as query_revision,
                                                    sl.status          as query_status,
                                                    'SMQ'              as query_type,
                                                    sl.language_code,
                                                    sl.smq_level       as query_level,
                                                    null               as query_scope,
                                                    sl.smq_description as query_description,
                                                    sl.smq_source      as query_source,
                                                    sl.smq_note        as query_note,
                                                    sl.smq_algorithm   as query_algorithm,
                                                    null               as product_code,
                                                    sl.last_modified_date,
                                                    null               as smq_kanji,
                                                    null               as smq_desc_kanji
                                                from
                                                    meddra_smq_list sl
                                                    left join process_master  gpm on(to_char(sl.smq_code) = substr(gpm.source_system_ref
                                                    , 11)
                                                                                    and gpm.master_wf_id = 2586
                                                                                    and gpm.source_system_ref like '%SMQ-BROAD%')
                                                where
                                                        meddra_version = p_meddra_version
                                                    and smq_code = p_mq_code
                                                    and language_code = p_language_code
                                            ) mq
                                    )
                                returning clob)
                        returning clob)
                returning clob)
            into output_json
            from
                dual;

            return output_json;
            halo_db_logger.write_log('MedDRA QUERY CDM', 'HALO', 'MQ_DICT_OUTBOUND_APIS', 'HALO_MEDDRA_QUERY_LIST', 1,
                                     'INFO: JSON CONSTRUCTION : ' || ' JSON Created successfully ');

        exception
            when others then
                halo_db_logger.write_log('MedDRA QUERY CDM',
                                         'HALO',
                                         'MQ_DICT_OUTBOUND_APIS',
                                         'HALO_MEDDRA_SMQ_CONTENT',
                                         4,
                                         'ERROR: JSON CONSTRUCTION FAILED: '
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

                raise;
        end;

    exception
        when others then
            halo_db_logger.write_log('MedDRA QUERY CDM',
                                     'HALO',
                                     'MQ_DICT_OUTBOUND_APIS',
                                     'HALO_MEDDRA_SMQ_CONTENT',
                                     4,
                                     'ERROR: PROCESSSING MEDDRA_QUERY_CONTENT: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            return null;
    end halo_meddra_smq_content;

/*----------------------------------------Child function of HALO_MEDDRA_MQ_CONTENT ----------------------------------------*/
    function mq_content_json (
        p_mq_code     in number,
        p_mq_revision in number
    ) return clob is
        output_json clob;
    begin
        halo_db_logger.write_log('MedDRA QUERY CDM', 'HALO', 'MQ_DICT_OUTBOUND_APIS', 'MQ_CONTENT_JSON', 1,
                                 'INFO: PROCESSSING MQ_CONTENT_JSON for MQ_CODE: ' || p_mq_code);

        select
            json_arrayagg(
                json_object(
                    'MEDDRA_VERSION' value nvl(tlxc.child_num_6, 0),
                            'MQ_CODE' value tlxc.collection_id,
                            'TERM_CODE' value tlxc.code,
                            'TERM_NAME' value tlxc.term_name,
                            'TERM_LEVEL' value decode(tlxc.term_level, 'SMQ', 'MQ', 'NMQ', 'MQ',
                                                      'CMQ', 'MQ', tlxc.term_level),
                            'SELECTION_TYPE' value tlxc.selection_type,
                            'TERM_SCOPE' value tlxc.scope,
                            'TERM_CATEGORY' value tlxc.category,
                            'TERM_WEIGHT' value tlxc.weight,
                            'REVISION' value tlxc.collection_revision,
                            'LAST_MODIFIED_DATE' value to_char(tlxc.last_modified_date, 'DD:MM:YY HH24:MI:SS')
                returning clob)
            returning clob)
        into output_json
        from
            (
                select
                    gpc.child_num_6,
                    tlxc.collection_id,
                    tlxc.code,
                    tlxc.term_name,
                    tlxc.term_level,
                    tlxc.selection_type,
                    tlxc.scope,
                    tlxc.category,
                    tlxc.weight,
                    gpc.child_num_18,
                    tlxc.collection_revision,
                    tlxc.last_modified_date
                from
                    term_level_x_collection tlxc,
                    gom_process_child       gpc
                where
                        tlxc.collection_revision = gpc.child_revision
                    and tlxc.collection_id = gpc.child_id
                    and tlxc.collection_id = p_mq_code
                    and tlxc.collection_revision = p_mq_revision
                    and gpc.page_id = 291
            ) tlxc
        order by
            tlxc.code;

        halo_db_logger.write_log('MedDRA QUERY CDM', 'HALO', 'MQ_DICT_OUTBOUND_APIS', 'MQ_CONTENT_JSON', 1,
                                 'INFO: PROCESSSING MQ_CONTENT_JSON: '
                                 || '.P_MQ_CODE '
                                 || p_mq_code);

        return output_json;
    exception
        when others then
            halo_db_logger.write_log('MedDRA QUERY CDM',
                                     'HALO',
                                     'MQ_DICT_OUTBOUND_APIS',
                                     'MQ_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSSING MQ_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            return null;
    end mq_content_json;
/*----------------------------------------parent function for generating MQ Content(CMQ,NMQ) JSON------------------------------------------------------------ */
    function halo_meddra_mq_content (
        p_mq_type       in varchar2,
        p_language_code in varchar2,
        p_mq_code       in number,
        p_mq_revision   in number
    ) return clob is
        output_json clob;
    begin
        begin
            select
                json_object(
                    'HALO_message' value(
                        json_object(
                            'MEDDRA_QUERIES_CONTENT' value(
                                select
                                    json_object(
                                        'MASTER_ID' value gpm.master_id,
                                                'MEDDRA_VERSION' value gpc.child_num_6,
                                                'QUERY_CODE' value gpm.master_id,
                                                'QUERY_NAME' value gpc.child_char255_2,
                                                'SOURCE_SYSTEM_REF' value gpm.source_system_ref,
                                                'QUERY_STATUS' value decode(gpm.master_deactivated, 1, 'D', 'A'),
                                                'FREE_FLOAT_PT' value gpc.child_num_18,
                                                'QUERY_TYPE' value(
                                            select
                                                lv_charval1
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 102840
                                                and lv_numval1 = gpc.child_num_9
                                        ),
                                                'QUERY_LEVEL' value(
                                            select
                                                lv_numval2
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 102876
                                                and lv_numval1 = gpc.child_num_3
                                        ),
                                                'QUERY_GROUP' value gpc.child_char255_17,
                                                'QUERY_SCOPE' value(
                                            select
                                                lv_charval3
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 102874
                                                and lv_numval1 = gpc.child_num_11
                                        ),
                                                'QUERY_DESCRIPTION' value gpc.child_char4000_1,
                                                'QUERY_SOURCE' value gpc.child_char4000_4,
                                                'QUERY_NOTE' value gpc.child_char4000_3,
                                                'QUERY_ALGORITHM' value gpc.child_char255_15,
                                                'QUERY_ALGORITHMIC' value(
                                            select
                                                lv_charval1
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 102877
                                                and lv_numval1 = gpc.child_num_12
                                        ),
                                                'QUERY_PRODUCT_CODE' value(
                                            case
                                                when gpc.child_num_10 = 0 then
                                                    'DRB436,TMT212'
                                                else
                                                    (
                                                        select
                                                            lv_charval1
                                                        from
                                                            gom_lv
                                                        where
                                                                lv_refid = 102845
                                                            and lv_numval1 = gpc.child_num_10
                                                    )
                                            end
                                        ),
                                                'QUERY_STANDARD_LABEL' value(
                                            select
                                                lv_charval1
                                            from
                                                gom_lv
                                            where
                                                    lv_refid = 102841
                                                and lv_numval1 = gpc.child_num_8
                                        ),
                                                'QUERY_DICT_RELEASE_DATE' value to_char(gpc.child_date_2, 'DD:MM:YY HH24:MI:SS'),
                                                'QUERY_CRITICAL_EVENT' value gpc.child_num_17,
                                                'CREATED_DATE' value to_char(gpm.master_createtime, 'DD:MM:YY HH24:MI:SS'),
                                                'LAST_MODIFIED_DATE' value to_char(gpm.last_modified_date, 'DD:MM:YY HH24:MI:SS'),
                                                'REVISION' value gpm.revision,
                                                'CURRENT_REVISION' value gpm.current_revision,
                                                'QUERY_KANJI' value null,
                                                'MQ_DESC_KANJI' value null,
                                                'CONTENT' value nvl(
                                            mq_content_json(p_mq_code, p_mq_revision),
                                            '[ ]'
                                        )
                                    format json returning clob)
                                from
                                    gom_process_master gpm,
                                    gom_process_child  gpc
                                where
                                        gpm.master_id = gpc.child_id
                                    and gpm.revision = gpc.child_revision
                                    and gpm.master_id = p_mq_code
                                    and gpm.revision = p_mq_revision
                                    and gpm.master_wf_id in(2575, 2067, 2129, 2584, 2586)
                                    and gpc.page_id = 291
                            )
                        returning clob)
                    )
                returning clob)
            into output_json
            from
                dual;

            halo_db_logger.write_log('MedDRA CDM', 'HALO', 'MQ_DICT_OUTBOUND_APIS', 'MQ_CONTENT_JSON', 1,
                                     'INFO: PROCESSSING MQ_CONTENT_JSON: '
                                     || '.P_MQ_CODE '
                                     || p_mq_code);

            return output_json;
        end;
    exception
        when others then
            halo_db_logger.write_log('MedDRA CDM',
                                     'HALO',
                                     'MQ_DICT_OUTBOUND_APIS',
                                     'HALO_MEDDRA_MQ_CONTENT',
                                     4,
                                     'ERROR: JSON CONSTRUCTION FAILED: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end halo_meddra_mq_content;

    procedure halo_call_meddra_query_content (
        p_input_json  in clob,
        p_result      out clob,
        p_status_code out number
    ) as
    begin
        for req_rec in (
            select
                *
            from
                json_table ( p_input_json, '$[*]'
                    columns (
                        p_mq_type varchar2 path '$.MQ_TYPE',
                        p_meddra_version number path '$.MEDDRA_VERSION',
                        p_language_code varchar2 path '$.LANGUAGE_CODE',
                        p_mq_code number path '$.MQ_CODE',
                        p_mq_revision number path '$.MQ_REVISION'
                    )
                )
        ) loop
            if req_rec.p_mq_type = 'SMQ' then
                p_result := halo_meddra_smq_content(req_rec.p_mq_type, req_rec.p_meddra_version, req_rec.p_language_code, req_rec.p_mq_code
                );

                p_status_code := 200;
            elsif ( req_rec.p_mq_type = 'CMQ'
            or req_rec.p_mq_type = 'NMQ' ) then
                p_result := halo_meddra_mq_content(req_rec.p_mq_type, req_rec.p_language_code, req_rec.p_mq_code, req_rec.p_mq_revision
                );

                p_status_code := 200;
                halo_db_logger.write_log('MedDRA QUERY CDM', 'HALO', 'MQ_DICT_OUTBOUND_APIS', 'MQ_CONTENT_JSON', 1,
                                         'INFO: PROCESSSING HALO_MEDDRA_MQ_CONTENT for Content JSON: ' || 'END');

            else
                p_result := '{"error": "Invalid P_MQ_CODE value PLEASE CHECK AGAIN"}';
                p_status_code := 500;
            end if;
        end loop;
    exception
        when others then
            halo_db_logger.write_log('MedDRA QUERY CDM',
                                     'HALO',
                                     'MQ_DICT_OUTBOUND_APIS',
                                     'HALO_CALL_MEDDRA_CONTENT',
                                     4,
                                     'ERROR: PROCESSSING HALO_CALL_MEDDRA_CONTENT: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            p_result := '{"errorMessage":"Unhandled error: '
                        || sqlerrm
                        || '""}';
            p_status_code := 500;
    end halo_call_meddra_query_content;

end mq_dict_outbound_apis;
/

