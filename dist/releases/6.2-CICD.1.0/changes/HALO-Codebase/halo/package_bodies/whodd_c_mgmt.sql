-- liquibase formatted sql
-- changeset HALO:1764324887241 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\whodd_c_mgmt.sql
-- sqlcl_snapshot src/database/halo/package_bodies/whodd_c_mgmt.sql:null:94bd24851aea152c6551b81004cd47f7e0715284:create

create or replace package body halo.whodd_c_mgmt is

    function whodd_atc_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_ATC' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_atc src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_ATC_LIST',
                                     4,
                                     'ERROR: PROCESSING WHODD_ATC_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end whodd_atc_list;

    function whodd_c_countries_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
   -- k_PAGE_SIZE                    CONSTANT NUMBER :=500;
    begin
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_COUNTRIES' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_countries src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_COUNTRIES_LIST',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_COUNTRIES_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end whodd_c_countries_list;

    function whodd_c_link_korea_cas_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_LINK_KOREA_CAS', 1,
                                 'INFO: PROCESSING WHODD_C_LINK_KOREA_CAS_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_LINK_KOREA_CAS' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_link_korea_cas src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_LINK_KOREA_CAS',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_LINK_KOREA_CAS_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_LINK_KOREA_CAS', 1,
                                     'INFO: PROCESSING WHODD_C_LINK_KOREA_CAS_LIST: ' || 'END');

    end whodd_c_link_korea_cas_list;

    function whodd_c_organization_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_ORGANIZATION', 1,
                                 'INFO: PROCESSING WHODD_C_ORGANIZATION_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_ORGANIZATION' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_organization src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_ORGANIZATION',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_ORGANIZATION_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_ORGANIZATION', 1,
                                     'INFO: PROCESSING WHODD_C_ORGANIZATION_LIST: ' || 'END');

    end whodd_c_organization_list;

    function whodd_c_prod_type_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PROD_TYPE', 1,
                                 'INFO: PROCESSING WHODD_C_PROD_TYPE_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_PROD_TYPE' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_prod_type src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_PROD_TYPE',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_PROD_TYPE_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PROD_TYPE', 1,
                                     'INFO: PROCESSING WHODD_C_PROD_TYPE_LIST: ' || 'END');

    end whodd_c_prod_type_list;

    function whodd_c_substance_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_SUBSTANCE', 1,
                                 'INFO: PROCESSING WHODD_C_SUBSTANCE_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_SUBSTANCE' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_substance src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_SUBSTANCE',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_SUBSTANCE_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_SUBSTANCE', 1,
                                     'INFO: PROCESSING WHODD_C_SUBSTANCE_LIST: ' || 'END');

    end whodd_c_substance_list;

    function whodd_c_thg_grp_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_THG_GRP', 1,
                                 'INFO: PROCESSING WHODD_C_THG_GRP_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_THG_GRP' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_thg_grp src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_THG_GRP',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_THG_GRP_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_THG_GRP', 1,
                                     'INFO: PROCESSING WHODD_C_THG_GRP_LIST: ' || 'END');

    end whodd_c_thg_grp_list;

    function whodd_korea_link_version_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_KOREA_LINK_VERSION', 1,
                                 'INFO: PROCESSING WHODD_KOREA_LINK_VERSION_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_KOREA_LINK_VERSION' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_link_korea_version src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_KOREA_LINK_VERSION',
                                     4,
                                     'ERROR: PROCESSING WHODD_KOREA_LINK_VERSION_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_KOREA_LINK_VERSION', 1,
                                     'INFO: PROCESSING WHODD_KOREA_LINK_VERSION_LIST: ' || 'END');

    end whodd_korea_link_version_list;

    function whodd_c_ingredient_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_INGREDIENT', 1,
                                 'INFO: PROCESSING WHODD_C_INGREDIENT_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_INGREDIENT' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_ingredient src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_INGREDIENT',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_INGREDIENT_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_INGREDIENT', 1,
                                     'INFO: PROCESSING WHODD_C_INGREDIENT_LIST: ' || 'END');

    end whodd_c_ingredient_list;

    function whodd_c_link_korea_mpid_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_LINK_KOREA_MPID', 1,
                                 'INFO: PROCESSING WHODD_C_LINK_KOREA_MPID_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_LINK_KOREA_MPID' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_link_korea_mpid src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_LINK_KOREA_MPID',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_LINK_KOREA_MPID_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_LINK_KOREA_MPID', 1,
                                     'INFO: PROCESSING WHODD_C_LINK_KOREA_MPID_LIST: ' || 'END');

    end whodd_c_link_korea_mpid_list;

    function whodd_c_pharm_form_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PHARM_FORM', 1,
                                 'INFO: PROCESSING WHODD_C_PHARM_FORM_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_PHARM_FORM' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_pharm_form src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_PHARM_FORM',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_PHARM_FORM_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PHARM_FORM', 1,
                                     'INFO: PROCESSING WHODD_C_PHARM_FORM_LIST: ' || 'END');

    end whodd_c_pharm_form_list;

    function whodd_c_prod_group_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PROD_GROUP', 1,
                                 'INFO: PROCESSING WHODD_C_PROD_GROUP_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_PROD_GROUP' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_prod_group src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_PROD_GROUP',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_PROD_GROUP_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PROD_GROUP', 1,
                                     'INFO: PROCESSING WHODD_C_PROD_GROUP_LIST: ' || 'END');

    end whodd_c_prod_group_list;

    function whodd_sdg_scope_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG_SCOPE', 1,
                                 'INFO: PROCESSING WHODD_SDG_SCOPE_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_SDG_SCOPE' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_sdg_scope_lx src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_SDG_SCOPE',
                                     4,
                                     'ERROR: PROCESSING WHODD_SDG_SCOPE_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG_SCOPE', 1,
                                     'INFO: PROCESSING WHODD_SDG_SCOPE_LIST: ' || 'END');

    end whodd_sdg_scope_list;

    function whodd_c_strength_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_STRENGTH', 1,
                                 'INFO: PROCESSING WHODD_C_STRENGTH_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_STRENGTH' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_strength src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_STRENGTH ',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_STRENGTH_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_STRENGTH', 1,
                                     'INFO: PROCESSING WHODD_C_STRENGTH_LIST: ' || 'END');

    end whodd_c_strength_list;

    function whodd_c_unit_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_UNIT', 1,
                                 'INFO: PROCESSING WHODD_C_UNIT_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_UNIT' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_unit src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_UNIT ',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_UNIT_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_UNIT', 1,
                                     'INFO: PROCESSING WHODD_C_UNIT_LIST: ' || 'END');

    end whodd_c_unit_list;

    function whodd_c_unit_l_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_UNIT_L', 1,
                                 'INFO: PROCESSING WHODD_C_UNIT_L_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_UNIT_L' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_unit_l src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_UNIT_L ',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_UNIT_L_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_UNIT_L', 1,
                                     'INFO: PROCESSING WHODD_C_UNIT_L_LIST: ' || 'END');

    end whodd_c_unit_l_list;

    function whodd_c_unit_x_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_UNIT_X', 1,
                                 'INFO: PROCESSING WHODD_C_UNIT_X_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_UNIT_X' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_unit_x src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_UNIT_X ',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_UNIT_X_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_UNIT_X', 1,
                                     'INFO: PROCESSING WHODD_C_UNIT_X_LIST: ' || 'END');

    end whodd_c_unit_x_list;

    function whodd_c_med_prod_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_MED_PROD', 1,
                                 'INFO: PROCESSING WHODD_C_MED_PROD_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_MED_PROD' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_med_prod src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_MED_PROD ',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_MED_PROD_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_MED_PROD', 1,
                                     'INFO: PROCESSING WHODD_C_MED_PROD_LIST: ' || 'END');

    end whodd_c_med_prod_list;

    function whodd_c_pharma_prod_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PHARMA_PROD', 1,
                                 'INFO: PROCESSING WHODD_C_PHARMA_PROD_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_PHARMA_PROD' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_pharma_prod src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_PHARMA_PROD ',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_PHARMA_PROD_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PHARMA_PROD', 1,
                                     'INFO: PROCESSING WHODD_C_PHARMA_PROD_LIST: ' || 'END');

    end whodd_c_pharma_prod_list;

    function whodd_c_reference_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_REFERENCE', 1,
                                 'INFO: PROCESSING WHODD_C_REFERENCE_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_REFERENCE' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_reference src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_C_REFERENCE ',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_REFERENCE_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_REFERENCE', 1,
                                     'INFO: PROCESSING WHODD_C_REFERENCE_LIST: ' || 'END');

    end whodd_c_reference_list;

    function whodd_sdg_content_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG_CONTENT', 1,
                                 'INFO: PROCESSING WHODD_SDG_CONTENT_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_REFERENCE' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_sdg_content src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_SDG_CONTENT ',
                                     4,
                                     'ERROR: PROCESSING WHODD_SDG_CONTENT_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG_CONTENT', 1,
                                     'INFO: PROCESSING WHODD_SDG_CONTENT_LIST: ' || 'END');

    end whodd_sdg_content_list;

    function whodd_version_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_VERSION', 1,
                                 'INFO: PROCESSING WHODD_VERSION_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_REFERENCE' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_c_version src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_VERSION ',
                                     4,
                                     'ERROR: PROCESSING WHODD_VERSION_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_VERSION', 1,
                                     'INFO: PROCESSING WHODD_VERSION_LIST: ' || 'END');

    end whodd_version_list;

    function whodd_sdg_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG', 1,
                                 'INFO: PROCESSING WHODD_SDG_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_REFERENCE' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_sdg src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_SDG ',
                                     4,
                                     'ERROR: PROCESSING WHODD_SDG_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG', 1,
                                     'INFO: PROCESSING WHODD_SDG_LIST: ' || 'END');

    end whodd_sdg_list;

    function whodd_sdg_atc_preferred_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG_ATC_PREFERRED', 1,
                                 'INFO: PROCESSING WHODD_SDG_ATC_PREFERRED_LIST: ' || 'START');

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_REFERENCE' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    whodd_sdg_atc_preferred src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_SDG_ATC_PREFERRED ',
                                     4,
                                     'ERROR: PROCESSING WHODD_SDG_ATC_PREFERRED_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG_ATC_PREFERRED', 1,
                                     'INFO: PROCESSING WHODD_SDG_ATC_PREFERRED_LIST: ' || 'END');

    end whodd_sdg_atc_preferred_list;

    procedure call_whodd_list (
        p_meddra_type in varchar2,
        p_resume_code in number,
        p_result      out clob
    ) as
    begin
        if p_meddra_type = 'WHODD_C_ATC' then
            p_result := whodd_atc_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_ATC_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_COUNTRIES' then
            p_result := whodd_c_countries_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_COUNTRIES_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_LINK_KOREA_CAS' then
            p_result := whodd_c_link_korea_cas_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_LINK_KOREA_CAS_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_ORGANIZATION' then
            p_result := whodd_c_organization_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_ORGANIZATION_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_PROD_TYPE' then
            p_result := whodd_c_prod_type_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_PROD_TYPE_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_SUBSTANCE' then
            p_result := whodd_c_substance_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_SUBSTANCE_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_THG_GRP' then
            p_result := whodd_c_thg_grp_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_THG_GRP_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_KOREA_LINK_VERSION' then
            p_result := whodd_korea_link_version_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_KOREA_LINK_VERSION_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_INGREDIENT' then
            p_result := whodd_c_ingredient_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_INGREDIENT_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_LINK_KOREA_MPID' then
            p_result := whodd_c_link_korea_mpid_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_LINK_KOREA_MPID_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_PHARM_FORM' then
            p_result := whodd_c_pharm_form_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_PHARM_FORM_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_PROD_GROUP' then
            p_result := whodd_c_prod_group_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_PROD_GROUP_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_SDG_SCOPE' then
            p_result := whodd_sdg_scope_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_SDG_SCOPE_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_STRENGTH' then
            p_result := whodd_c_strength_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_STRENGTH_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_UNIT' then
            p_result := whodd_c_unit_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_UNIT_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_UNIT_L' then
            p_result := whodd_c_unit_l_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_UNIT_L_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_UNIT_X' then
            p_result := whodd_c_unit_x_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_UNIT_X_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_MED_PROD' then
            p_result := whodd_c_med_prod_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_MED_PROD_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_PHARMA_PROD' then
            p_result := whodd_c_pharma_prod_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_PHARMA_PROD_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_C_REFERENCE' then
            p_result := whodd_c_reference_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_C_REFERENCE_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_SDG_CONTENT' then
            p_result := whodd_sdg_content_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_SDG_CONTENT_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_VERSION' then
            p_result := whodd_version_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_VERSION_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_SDG' then
            p_result := whodd_sdg_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_SDG_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_SDG_ATC_PREFERRED' then
            p_result := whodd_sdg_atc_preferred_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_LIST',
                                     3,
                                     'INFO: WHODD_SDG_ATC_PREFERRED_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        else
            p_result := '{"error": "Invalid P_WHODD_TYPE value. Please provide valid WHODD type."}';
        end if;
    exception
        when others then
            p_result := '{"statusCode":"-1", "errorMessage":"Unhandled error: '
                        || sqlerrm
                        || ' Please provide a valid list of parameters"}';
    end call_whodd_list; 
    
    /*Content JSON*/
    function whodd_atc_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_ATC' value json_arrayagg(
                                    json_object(
                                        'ATC_CODE' value atc_code,
                                        'ATC_LEVEL' value atc_level,
                                        'ATC_TEXT' value atc_text,
                                        'LANGUAGE_CODE' value language_code
                                    )
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            whodd_c_atc
        where
            rownum in (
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
                                     'WHODD_C_MGMT',
                                     'WHODD_ATC_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_ATC_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end whodd_atc_content_json;

    function whodd_c_countries_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_LINK_KOREA_CAS', 1,
                                 'INFO: PROCESSING WHODD_C_COUNTRIES_CONTENT_JSON: '
                                 || 'START '
                                 || ' COUNTRIES_CODE :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_COUNTRIES' value json_arrayagg(
                                    json_object(
                                        'COUNTRY_CODE' value country_code,
                                        'COUNTRY_NAME' value country_name,
                                        'LANGUAGE_CODE' value language_code
                                    )
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum as rn,
                    src.*
                from
                    whodd_c_countries src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_COUNTRIES_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_COUNTRIES_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end whodd_c_countries_content_json;

    function whodd_c_link_korea_cas_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_LINK_KOREA_CAS', 1,
                                 'INFO: PROCESSING WHODD_C_LINK_KOREA_CAS_CONTENT_JSON: '
                                 || 'START '
                                 || ' KR_SUBSTANCE_CODE :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_LINK_KOREA_CAS' value json_arrayagg(
                                    json_object(
                                        'KR_SUBSTANCE_CODE' value kr_substance_code,
                                        'CAS_NUM' value cas_num
                                    )
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum as rn,
                    src.*
                from
                    whodd_c_link_korea_cas src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_LINK_KOREA_CAS_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_LINK_KOREA_CAS_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_LINK_KOREA_CAS_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_LINK_KOREA_CAS_CONTENT_JSON: ' || 'END');

    end whodd_c_link_korea_cas_content_json;

    function whodd_c_organization_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_ORGANIZATION', 1,
                                 'INFO: PROCESSING WHODD_C_ORGANIZATION_CONTENT_JSON: '
                                 || 'START '
                                 || ' ORGANIZATION_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_ORGANIZATION' value json_arrayagg(
                                    json_object(
                                        'ORGANIZATION_ID' value organization_id,
                                        'NAME' value name,
                                        'COUNTRY_CODE' value country_code,
                                        'LANGUAGE_CODE' value language_code
                                    )
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum as rn,
                    src.*
                from
                    whodd_c_organization src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_ORGANIZATION_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_ORGANIZATION_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_ORGANIZATION_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_ORGANIZATION_CONTENT_JSON: ' || 'END');

    end whodd_c_organization_content_json;

    function whodd_c_prod_type_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PROD_TYPE', 1,
                                 'INFO: PROCESSING WHODD_C_PROD_TYPE_CONTENT_JSON: '
                                 || 'START '
                                 || ' PRD_TYPE_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_PROD_TYPE' value json_arrayagg(
                                    json_object(
                                        'PRD_TYPE_ID' value prd_type_id,
                                        'PRD_TEXT' value prd_text,
                                        'LANGUAGE_CODE' value language_code
                                    )
                                returning clob)
                            returning clob)
                    returning clob)
            returning clob)
        into json_result
        from
            (
                select
                    rownum as rn,
                    src.*
                from
                    whodd_c_prod_type src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_PROD_TYPE_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_PROD_TYPE_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PROD_TYPE_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_PROD_TYPE_CONTENT_JSON: ' || 'END');

    end whodd_c_prod_type_content_json;

    function whodd_c_substance_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_SUBSTANCE', 1,
                                 'INFO: PROCESSING WHODD_C_SUBSTANCE_CONTENT_JSON: '
                                 || 'START '
                                 || ' SUBSTANCE_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_SUBSTANCE' value json_arrayagg(
                                    json_object(
                                        'SUBSTANCE_ID' value substance_id,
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
                    whodd_c_substance src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_SUBSTANCE_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_SUBSTANCE_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_SUBSTANCE_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_SUBSTANCE_CONTENT_JSON: ' || 'END');

    end whodd_c_substance_content_json;

    function whodd_c_thg_grp_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_THG_GRP', 1,
                                 'INFO: PROCESSING WHODD_C_THG_GRP_CONTENT_JSON: '
                                 || 'START '
                                 || ' THG_GRP_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_THG_GRP' value json_arrayagg(
                                    json_object(
                                        'THG_GRP_ID' value thg_grp_id,
                                        'ATC_CODE' value atc_code,
                                        'CREATE_DATE' value create_date,
                                        'OFF_ATC_CODE' value off_atc_code,
                                        'MED_PROD_ID' value med_prod_id,
                                                'LANGUAGE_CODE' value language_code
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
                    whodd_c_thg_grp src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_THG_GRP_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_THG_GRP_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_THG_GRP_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_THG_GRP_CONTENT_JSON: ' || 'END');

    end whodd_c_thg_grp_content_json;

    function whodd_korea_link_version_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_KOREA_LINK_VERSION', 1,
                                 'INFO: PROCESSING WHODD_KOREA_LINK_VERSION_CONTENT_JSON: '
                                 || 'START '
                                 || ' ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_KOREA_LINK_VERSION' value json_arrayagg(
                                    json_object(
                                        'VERSION' value version,
                                        'SHORT_VERSION' value short_version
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
                    whodd_c_link_korea_version src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_KOREA_LINK_VERSION_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_KOREA_LINK_VERSION_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_KOREA_LINK_VERSION_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_KOREA_LINK_VERSION_CONTENT_JSON: ' || 'END');

    end whodd_korea_link_version_content_json;

    function whodd_c_ingredient_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_INGREDIENT', 1,
                                 'INFO: PROCESSING WHODD_C_INGREDIENT_CONTENT_JSON: '
                                 || 'START '
                                 || ' ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_INGREDIENT' value json_arrayagg(
                                    json_object(
                                        'INGREDIENT_ID' value ingredient_id,
                                        'CREATE_DATE' value create_date,
                                        'SUBSTANCE_ID' value substance_id,
                                        'QUANTITY_1' value quantity_1,
                                        'QUANTITY_2' value quantity_2,
                                                'UNIT_ID' value unit_id,
                                        'PHARM_PROD_ID' value pharm_prod_id,
                                        'MED_PROD_ID' value med_prod_id,
                                        'LANGUAGE_CODE' value language_code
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
                    whodd_c_ingredient src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_INGREDIENT_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_INGREDIENT_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_INGREDIENT_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_INGREDIENT_CONTENT_JSON: ' || 'END');

    end whodd_c_ingredient_content_json;

    function whodd_c_link_korea_mpid_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_LINK_KOREA_MPID', 1,
                                 'INFO: PROCESSING WHODD_C_LINK_KOREA_MPID_CONTENT_JSON: '
                                 || 'START '
                                 || ' MED_PROD_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_LINK_KOREA_MPID' value json_arrayagg(
                                    json_object(
                                        'MED_PROD_ID' value med_prod_id,
                                        'KR_STD_PROD_CODE' value kr_std_prod_code,
                                        'MARKETING_AUTH_HOLDER' value marketing_auth_holder,
                                        'PHARM_FORM' value pharm_form,
                                        'STRENGTH_TEXT' value strength_text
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
                    whodd_c_link_korea_mpid src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_LINK_KOREA_MPID_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_LINK_KOREA_MPID_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_LINK_KOREA_MPID_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_LINK_KOREA_MPID_CONTENT_JSON: ' || 'END');

    end whodd_c_link_korea_mpid_content_json;

    function whodd_c_pharm_form_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PHARM_FORM', 1,
                                 'INFO: PROCESSING WHODD_C_PHARM_FORM_CONTENT_JSON: '
                                 || 'START '
                                 || ' PHARMA_FORM_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_PHARM_FORM' value json_arrayagg(
                                    json_object(
                                        'PHARMA_FORM_ID' value pharma_form_id,
                                        'FORM_TEXT' value form_text,
                                        'LANGUAGE_CODE' value language_code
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
                    whodd_c_pharm_form src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_PHARM_FORM_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_PHARM_FORM_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PHARM_FORM_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_PHARM_FORM_CONTENT_JSON: ' || 'END');

    end whodd_c_pharm_form_content_json;

    function whodd_c_prod_group_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PROD_GROUP', 1,
                                 'INFO: PROCESSING WHODD_C_PROD_GROUP_CONTENT_JSON: '
                                 || 'START '
                                 || ' PRD_GRP_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_PROD_GROUP' value json_arrayagg(
                                    json_object(
                                        'PRD_GRP_ID' value prd_grp_id,
                                        'PRD_GRP_NAME' value prd_grp_name,
                                        'DATE_RECORDED' value date_recorded,
                                        'LANGUAGE_CODE' value language_code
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
                    whodd_c_prod_group src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_PROD_GROUP_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_PROD_GROUP_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PROD_GROUP_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_PROD_GROUP_CONTENT_JSON: ' || 'END');

    end whodd_c_prod_group_content_json;

    function whodd_sdg_scope_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG_SCOPE', 1,
                                 'INFO: PROCESSING WHODD_SDG_SCOPE_CONTENT_JSON: '
                                 || 'START '
                                 || ' SCOPE_LX_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_SDG_SCOPE' value json_arrayagg(
                                    json_object(
                                        'SCOPE_LX_ID' value scope_lx_id,
                                        'SCOPE_NAME' value scope_name,
                                        'LANGUAGE_CODE' value language_code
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
                    whodd_sdg_scope_lx src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_SDG_SCOPE_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_SDG_SCOPE_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG_SCOPE_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_SDG_SCOPE_CONTENT_JSON: ' || 'END');

    end whodd_sdg_scope_content_json;

    function whodd_c_strength_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_STRENGTH', 1,
                                 'INFO: PROCESSING WHODD_C_STRENGTH_CONTENT_JSON: '
                                 || 'START '
                                 || ' STRENGTH_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_STRENGTH' value json_arrayagg(
                                    json_object(
                                        'STRENGTH_ID' value strength_id,
                                        'STRENGTH_TEXT' value strength_text,
                                        'LANGUAGE_CODE' value language_code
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
                    whodd_c_strength src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_STRENGTH_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_STRENGTH_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_STRENGTH_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_STRENGTH_CONTENT_JSON: ' || 'END');

    end whodd_c_strength_content_json;

    function whodd_c_unit_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_UNIT', 1,
                                 'INFO: PROCESSING WHODD_C_UNIT_CONTENT_JSON: '
                                 || 'START '
                                 || ' UNIT_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_UNIT' value json_arrayagg(
                                    json_object(
                                        'UNIT_ID' value unit_id,
                                        'UNIT_TEXT' value unit_text,
                                        'LANGUAGE_CODE' value language_code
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
                    whodd_c_unit src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_UNIT_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_UNIT_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_UNIT_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_UNIT_CONTENT_JSON: ' || 'END');

    end whodd_c_unit_content_json;

    function whodd_c_unit_l_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_UNIT_L', 1,
                                 'INFO: PROCESSING WHODD_C_UNIT_L_CONTENT_JSON: '
                                 || 'START '
                                 || ' UNIT_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_UNIT_L' value json_arrayagg(
                                    json_object(
                                        'UNIT_ID' value unit_id,
                                        'UNIT_TEXT' value unit_text,
                                        'LANGUAGE_CODE' value language_code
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
                    whodd_c_unit_l src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_UNIT_L_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_UNIT_L_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_UNIT_L_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_UNIT_L_CONTENT_JSON: ' || 'END');

    end whodd_c_unit_l_content_json;

    function whodd_c_unit_x_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_UNIT_X', 1,
                                 'INFO: PROCESSING WHODD_C_UNIT_X_CONTENT_JSON: '
                                 || 'START '
                                 || ' UNIT_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_UNIT_X' value json_arrayagg(
                                    json_object(
                                        'UNIT_ID' value unit_id,
                                        'UNIT_TEXT' value unit_text,
                                        'LANGUAGE_CODE' value language_code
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
                    whodd_c_unit_x src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_UNIT_X_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_UNIT_X_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_UNIT_X_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_UNIT_X_CONTENT_JSON: ' || 'END');

    end whodd_c_unit_x_content_json;

    function whodd_c_med_prod_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_MED_PROD', 1,
                                 'INFO: PROCESSING WHODD_C_MED_PROD_CONTENT_JSON: '
                                 || 'START '
                                 || ' MED_PROD_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_MED_PROD' value json_arrayagg(
                                    json_object(
                                        'MED_PROD_ID' value med_prod_id,
                                        'MED_ID' value med_id,
                                        'DRUG_RECORD_NUM' value drug_record_num,
                                        'SEQ_NUM1' value seq_num1,
                                        'SEQ_NUM2' value seq_num2,
                                                'SEQ_NUM3' value seq_num3,
                                        'SEQ_NUM4' value seq_num4,
                                        'GENERIC' value generic,
                                        'DRUG_NAME' value drug_name,
                                        'NAME_SPECIFIER' value name_specifier,
                                                'MARKETING_AUTH_NUM' value marketing_auth_num,
                                        'MARKETING_AUTH_DATE' value marketing_auth_date,
                                        'MARKETING_AUTH_WITHDRAWAL_DATE' value marketing_auth_withdrawal_date,
                                        'COUNTRY' value country,
                                        'COMPANY' value company,
                                                'MARKETING_AUTH_HOLDER' value marketing_auth_holder,
                                        'REFERENCE_CODE' value reference_code,
                                        'SOURCE_COUNTRY' value source_country,
                                        'REFERENCE_YEAR' value reference_year,
                                        'PRODUCT_TYPE' value product_type,
                                                'PRODUCT_GROUP' value product_group,
                                        'CREATE_DATE' value create_date,
                                        'DATE_CHANGED' value date_changed,
                                        'LANGUAGE_CODE' value language_code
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
                    whodd_c_med_prod src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_MED_PROD_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_MED_PROD_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_MED_PROD_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_MED_PROD_CONTENT_JSON: ' || 'END');

    end whodd_c_med_prod_content_json;

    function whodd_c_pharma_prod_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PHARMA_PROD', 1,
                                 'INFO: PROCESSING WHODD_C_PHARMA_PROD_CONTENT_JSON: '
                                 || 'START '
                                 || ' PHARMA_PROD_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_PHARMA_PROD' value json_arrayagg(
                                    json_object(
                                        'PHARMA_PROD_ID' value pharma_prod_id,
                                        'PHARMA_FORM_ID' value pharma_form_id,
                                        'ROUTE_OF_ADMIN' value route_of_admin,
                                        'MED_PROD_ID' value med_prod_id,
                                        'NUM_OF_ING' value num_of_ing,
                                                'CREATE_DATE' value create_date,
                                        'LANGUAGE_CODE' value language_code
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
                    whodd_c_pharma_prod src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_PHARMA_PROD_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_PHARMA_PROD_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_PHARMA_PROD_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_PHARMA_PROD_CONTENT_JSON: ' || 'END');

    end whodd_c_pharma_prod_content_json;

    function whodd_c_reference_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_REFERENCE', 1,
                                 'INFO: PROCESSING WHODD_C_REFERENCE_CONTENT_JSON: '
                                 || 'START '
                                 || ' REFERENCE_CODE :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_C_REFERENCE' value json_arrayagg(
                                    json_object(
                                        'REFERENCE_CODE' value reference_code,
                                        'REFERENCE' value reference,
                                        'COUNTRY_CODE' value country_code,
                                        'LANGUAGE_CODE' value language_code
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
                    whodd_c_reference src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_C_REFERENCE_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_C_REFERENCE_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_C_REFERENCE_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_C_REFERENCE_CONTENT_JSON: ' || 'END');

    end whodd_c_reference_content_json;

    function whodd_sdg_content_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG_CONTENT', 1,
                                 'INFO: PROCESSING WHODD_SDG_CONTENT_CONTENT_JSON: '
                                 || 'START '
                                 || ' DRUG_RECORD_NUM :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_SDG_CONTENT' value json_arrayagg(
                                    json_object(
                                        'P_CODE' value rn,
                                        'DRUG_RECORD_NUM' value drug_record_num,
                                        'SEQ_NUM1' value seq_num1,
                                        'SEQ_NUM2' value seq_num2,
                                        'DRUG_NAME' value drug_name,
                                                'GROUP_ID' value group_id,
                                        'SCOPE_LX_ID' value scope_lx_id,
                                        'ING_COUNT' value ing_count,
                                        'VERSION_FIRST_ENTERED' value version_first_entered,
                                        'VERSION_CHANGED' value version_changed,
                                                'LANGUAGE_CODE' value language_code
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
                    whodd_sdg_content src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_SDG_CONTENT_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_SDG_CONTENT_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG_CONTENT_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_SDG_CONTENT_CONTENT_JSON: ' || 'END');

    end whodd_sdg_content_content_json;

    function whodd_version_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_VERSION', 1,
                                 'INFO: PROCESSING WHODD_VERSION_CONTENT_JSON: '
                                 || 'START '
                                 || ' ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_VERSION' value json_arrayagg(
                                    json_object(
                                        'VERSION' value version,
                                        'SHORT_VERSION' value short_version,
                                        'LANGUAGE_CODE' value language_code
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
                    whodd_c_version src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_VERSION_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_VERSION_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_VERSION_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_VERSION_CONTENT_JSON: ' || 'END');

    end whodd_version_content_json;

    function whodd_sdg_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG', 1,
                                 'INFO: PROCESSING WHODD_SDG_CONTENT_JSON: '
                                 || 'START '
                                 || ' GROUP_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_SDG' value json_arrayagg(
                                    json_object(
                                        'GROUP_NAME' value group_name,
                                        'GROUP_ID' value group_id,
                                        'DESCRIPTION' value description,
                                        'NOTES' value notes,
                                        'PARENT_GROUP_ID' value parent_group_id,
                                                'VERSION_FIRST_ENTERED' value version_first_entered,
                                        'VERSION_CHANGED' value version_changed,
                                        'LANGUAGE_CODE' value language_code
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
                    whodd_sdg src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_SDG_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_SDG_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_SDG_CONTENT_JSON: ' || 'END');

    end whodd_sdg_content_json;

    function whodd_sdg_atc_preferred_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG_ATC_PREFERRED', 1,
                                 'INFO: PROCESSING WHODD_SDG_ATC_PREFERRED_CONTENT_JSON: '
                                 || 'START '
                                 || ' DRUG_RECORD_NUM :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'WHODD' value
                            json_object(
                                'WHODD_SDG_ATC_PREFERRED' value json_arrayagg(
                                    json_object(
                                        'DRUG_RECORD_NUM' value drug_record_num,
                                        'SEQ_NUM1' value seq_num1,
                                        'SEQ_NUM2' value seq_num2,
                                        'ATC_LX_ID' value atc_lx_id,
                                        'ATC_TEXT' value atc_text,
                                                'OFFICIAL_ATC_CODE' value official_atc_code,
                                        'LANGUAGE_CODE' value language_code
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
                    whodd_sdg_atc_preferred src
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
                                     'WHODD_C_MGMT',
                                     'WHODD_SDG_ATC_PREFERRED_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_SDG_ATC_PREFERRED_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_SDG_ATC_PREFERRED_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_SDG_ATC_PREFERRED_CONTENT_JSON: ' || 'END');

    end whodd_sdg_atc_preferred_content_json;

    procedure call_whodd_content (
        p_input_json clob,
        p_result     out clob
    ) as
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'CALL_WHODD_CONTENT', 1,
                                 'INFO: PROCESSSING CALL_WHODD_CONTENT: ' || p_input_json);
            --||SUBSTR(P_INPUT_JSON,1,1000));
        for req_rec in (
            select
                *
            from
                json_table ( to_clob(p_input_json), '$[*]'
                    columns (
                        meddra_type varchar2 path '$.P_WHODD_TYPE',
                        p_code clob format json path '$.P_CODE'
                    )
                )
        )--, MEDDRA_VERSION NUMBER PATH '$.MEDDRA_VERSION', L_LANGUAGE VARCHAR2 PATH '$.LANGUAGE'
         loop
            if req_rec.meddra_type = 'WHODD_C_ATC' then
                p_result := whodd_atc_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_ATC_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_COUNTRIES' then
                p_result := whodd_c_countries_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_COUNTRIES_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_LINK_KOREA_CAS' then
                p_result := whodd_c_link_korea_cas_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_LINK_KOREA_CAS_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_ORGANIZATION' then
                p_result := whodd_c_organization_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_ORGANIZATION_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_PROD_TYPE' then
                p_result := whodd_c_prod_type_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_PROD_TYPE_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_SUBSTANCE' then
                p_result := whodd_c_substance_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_SUBSTANCE_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_THG_GRP' then
                p_result := whodd_c_thg_grp_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_THG_GRP_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_KOREA_LINK_VERSION' then
                p_result := whodd_korea_link_version_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_KOREA_LINK_VERSION_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_INGREDIENT' then
                p_result := whodd_c_ingredient_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_INGREDIENT_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_LINK_KOREA_MPID' then
                p_result := whodd_c_link_korea_mpid_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_LINK_KOREA_MPID_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_PHARM_FORM' then
                p_result := whodd_c_pharm_form_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_PHARM_FORM_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_PROD_GROUP' then
                p_result := whodd_c_prod_group_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_PROD_GROUP_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_SDG_SCOPE' then
                p_result := whodd_sdg_scope_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_SDG_SCOPE_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_STRENGTH' then
                p_result := whodd_c_strength_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_STRENGTH_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_UNIT' then
                p_result := whodd_c_unit_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_UNIT_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_UNIT_L' then
                p_result := whodd_c_unit_l_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_UNIT_L_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_UNIT_X' then
                p_result := whodd_c_unit_x_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_UNIT_X_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_MED_PROD' then
                p_result := whodd_c_med_prod_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_MED_PROD_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_PHARMA_PROD' then
                p_result := whodd_c_pharma_prod_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_PHARMA_PROD_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_C_REFERENCE' then
                p_result := whodd_c_reference_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_C_REFERENCE_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_SDG_CONTENT' then
                p_result := whodd_sdg_content_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_SDG_CONTENT_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_VERSION' then
                p_result := whodd_version_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_VERSION_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_SDG' then
                p_result := whodd_sdg_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_SDG_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'WHODD_SDG_ATC_PREFERRED' then
                p_result := whodd_sdg_atc_preferred_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_WHODD_CONTENT',
                                         3,
                                         'INFO: WHODD_SDG_ATC_PREFERRED_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            else
                halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'CALL_WHODD_CONTENT', 1,
                                         'INFO: PROCESSSING ELSE BLOCK');
						--||REQ_REC.P_CODE);
                p_result := '{"error": "Invalid P_WHODD_TYPE value. Please provide valid WHODD type."' || '}';
            end if;
        end loop;

    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_WHODD_CONTENT',
                                     4,
                                     'INFO: PROCESSSING CALL_WHODD_CONTENT  '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            p_result := '{"statusCode":"-1", "errorMessage":"Unhandled error: '
                        || sqlerrm
                        || dbms_utility.format_error_backtrace()
                        || ' Please provide a valid list of parameters"}';
    end call_whodd_content;
    
    
 /******************************************************************************************************************
File Name     : WHODD_IDF_JDRUG_JPN_FORMULATION_CODE_LIST
Purpose       : To import IDFJ Data in to HALO
Input         : P_RESUME_CODE :- Last SEQNUM for the current page/ This is used for pagination.
Change Log    : Mayank Gupta,  18-JAN-2024 Created Jira NVS-451,
 
******************************************************************************************************************/

    function whodd_idf_jdrug_jpn_formulation_code_list (
        p_resume_code in number,
        start_date    timestamp,
        end_date      timestamp
    ) return clob is
        json_result clob;
    begin
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'IDFJ' value
                            json_object(
                                'IDF_FORMULATION' value json_arrayagg(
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
                    rownum as rn,
                    src.*
                from
                    idf_formulation src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('IDFJ',
                                     'Halo',
                                     'WHODD_C_MGMT',
                                     'WHODD_IDF_JDRUG_JPN_FORMULATION_CODE_LIST',
                                     4,
                                     'ERROR: PROCESSING WHODD_IDF_JDRUG_JPN_FORMULATION_CODE_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end whodd_idf_jdrug_jpn_formulation_code_list;
 
 
    
 /******************************************************************************************************************
File Name     : WHODD_IDF_JDRUG_JPN_DRUG_DICT_LIST
Purpose       : To import IDFJ Data in to HALO
Input         : P_RESUME_CODE :- Last SEQNUM for the current page/ This is used for pagination.
                START_DATE :- START DATE FROM WHICH DATA NEEDS TO BE PICKED
                END_DATE :- THE DATE TILL WHICH WE NEED TO FETCH DATA.
Change Log    : Mayank Gupta,  31-JAN-2024 UPDATED Jira NVS-530,
 
******************************************************************************************************************/

    function whodd_idf_jdrug_jpn_drug_dict_list (
        p_resume_code in number,
        start_date    in timestamp,
        end_date      in timestamp
    ) return clob is
        json_result clob;
    begin
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'IDFJ' value
                            json_object(
                                'JDRUG_JPN_DRUG_DICT' value json_arrayagg(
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
                    idf_drug_combined src
            )
        where
                last_modified_date >= start_date
            and last_modified_date <= end_date
            and rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            halo_db_logger.write_log('IDFJ',
                                     'Halo',
                                     'WHODD_C_MGMT',
                                     'WHODD_IDF_JDRUG_JPN_DRUG_DICT_LIST',
                                     4,
                                     'ERROR: PROCESSING WHODD_IDF_JDRUG_JPN_DRUG_DICT_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end whodd_idf_jdrug_jpn_drug_dict_list;
 
 
/******************************************************************************************************************
File Name     : WHODD_IDF_JDRUG_JPN_DRUG_DICT_CONTENT_JSON
Purpose       : To import IDFJ Data in to HALO
Input         : P_CODE :- Last SEQNUM for the current page/ This is used for pagination.
Change Log    : Mayank Gupta,  18-JAN-2024 Created Jira NVS-451,
 
******************************************************************************************************************/

    function whodd_idf_jdrug_jpn_drug_dict_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'IDFJ' value
                            json_object(
                                'JDRUG_JPN_DRUG_DICT' value json_arrayagg(
                                    json_object(
                                        'RELEASE_VERSION' value release_version,
                                        'RELEASE_FILE_TYPE' value release_file_type,
                                        'MAINTENANCE_SEQ' value maintenance_seq,
                                        'MAINTENANCE_TIME' value maintenance_time,
                                        'MAINTENANCE_FLAG' value maintenance_flag,
                                                'JAN_FLAG' value jan_flag,
                                        'INN_FLAG' value inn_flag,
                                        'DRUG_CODE' value drug_code,
                                        'DRUG_NAME_ENGLISH' value drug_name_english,
                                        'DRUG_CLASSIFICATION' value drug_classification,
                                                'USAGE_CLASSIFICATION_1' value usage_classification_1,
                                        'USAGE_CLASSIFICATION_2' value usage_classification_2,
                                        'STANDARD_NAME_CODE' value standard_name_code,
                                        'DRUG_NAME_KANJI' value drug_name_kanji,
                                        'DRUG_NAME_KANA' value drug_name_kana,
                                                'GENERIC_NAME_KANJI' value generic_name_kanji,
                                        'GENERIC_NAME_KANA' value generic_name_kana,
                                        'MANUFACTURER_CODE' value manufacturer_code,
                                        'MANUFACTURER_ABBREV' value manufacturer_abbrev,
                                        'DOSAGE_FORM_CODE' value dosage_form_code,
                                                'DRUG_CODE_CATEGORY_1' value drug_code_category_1,
                                        'DRUG_CODE_CATEGORY_2' value drug_code_category_2,
                                        'DDDRCODE' value dddrcode,
                                        'WHO_DDE_HD' value who_dde_hd,
                                        'ALL_NAMES' value all_names,
                                                'LAST_MODIFIED_DATE' value last_modified_date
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
                    idf_drug_combined src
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
            halo_db_logger.write_log('IDFJ',
                                     'Halo',
                                     'WHODD_C_MGMT',
                                     'WHODD_IDF_JDRUG_JPN_DRUG_DICT_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_IDF_JDRUG_JPN_DRUG_DICT_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end whodd_idf_jdrug_jpn_drug_dict_content_json;
 
/******************************************************************************************************************
File Name     : WHODD_IDF_JDRUG_JPN_FORMULATION_CODE_CONTENT_JSON
Purpose       : To import IDFJ Data in to HALO
Input         : P_CODE :- Last SEQNUM for the current page/ This is used for pagination.
Change Log    : Mayank Gupta,  18-JAN-2024 Created Jira NVS-451,
 
******************************************************************************************************************/

    function whodd_idf_jdrug_jpn_formulation_code_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'IDFJ' value
                            json_object(
                                'JDRUG_PN_FORMULATION_CODE_LIST' value json_arrayagg(
                                    json_object(
                                        'USAGE_CLASSIFICATION' value usage_classification,
                                        'DOSAGE_FORM_CODE' value dosage_form_code,
                                        'DOSAGE_FORM_KANJI' value dosage_form_kanji,
                                        'DOSAGE_FORM_EN' value dosage_form_en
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
                    idf_formulation src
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
            halo_db_logger.write_log('IDFJ',
                                     'Halo',
                                     'WHODD_C_MGMT',
                                     'WHODD_IDF_JDRUG_JPN_FORMULATION_CODE_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_IDF_JDRUG_JPN_FORMULATION_CODE_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end whodd_idf_jdrug_jpn_formulation_code_content_json;
 
/******************************************************************************************************************
File Name     : CALL_IDFJ_CONTENT
Purpose       : To get the CONTENT OF IDFJ Data 
Input         : P_INPUT_JSON:- List of codes will e passed in the form of JSON
                P_RESULT  :- Content on teh basis of each code will be returned in form of JSON
Change Log    : Mayank Gupta,  18-JAN-2024 Created Jira NVS-451,
******************************************************************************************************************/

    procedure call_idfj_content (
        p_input_json clob,
        p_result     out clob
    ) as
    begin
        halo_db_logger.write_log('IDFJ', 'Halo', 'WHODD_C_MGMT', 'CALL_IDFJ_CONTENT', 1,
                                 'INFO: PROCESSSING CALL_IDFJ_CONTENT: ' || p_input_json);
            --||SUBSTR(P_INPUT_JSON,1,1000));
        for req_rec in (
            select
                *
            from
                json_table ( to_clob(p_input_json), '$[*]'
                    columns (
                        meddra_type varchar2 path '$.P_IDFJ_TYPE',
                        p_code clob format json path '$.P_CODE'
                    )
                )
        )--, MEDDRA_VERSION NUMBER PATH '$.MEDDRA_VERSION', L_LANGUAGE VARCHAR2 PATH '$.LANGUAGE'
         loop
            if req_rec.meddra_type = 'JDRUG_JPN_DRUG_DICT' then
                p_result := whodd_idf_jdrug_jpn_drug_dict_content_json(req_rec.p_code);
                halo_db_logger.write_log('IDFJ',
                                         'Halo',
                                         'WHODD_C_MGMT',
                                         'CALL_IDFJ_CONTENT',
                                         3,
                                         'INFO: WHODD_IDF_JDRUG_JPN_DRUG_DICT_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.meddra_type = 'JDRUG_PN_FORMULATION_CODE_LIST' then
                p_result := whodd_idf_jdrug_jpn_formulation_code_content_json(req_rec.p_code);
                halo_db_logger.write_log('IDFJ',
                                         'Halo',
                                         'WHODD_C_MGMT',
                                         'CALL_IDFJ_CONTENT',
                                         3,
                                         'INFO: WHODD_IDF_JDRUG_JPN_FORMULATION_CODE_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            else
                halo_db_logger.write_log('IDFJ', 'Halo', 'IDFJ_C_MGMT', 'CALL_IDFJ_CONTENT', 1,
                                         'INFO: PROCESSSING ELSE BLOCK');
                            --||REQ_REC.P_CODE);
                p_result := '{"error": "Invalid P_IDFJ_TYPE value. Please provide valid IDFJ Type."' || '}';
            end if;
        end loop;

    exception
        when others then
            halo_db_logger.write_log('IDFJ',
                                     'Halo',
                                     'WHODD_C_MGMT',
                                     'CALL_IDFJ_CONTENT',
                                     4,
                                     'INFO: PROCESSSING CALL_IDFJ_CONTENT  '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            p_result := '{"statusCode":"-1", "errorMessage":"Unhandled error: '
                        || sqlerrm
                        || dbms_utility.format_error_backtrace()
                        || ' Please provide a valid list of parameters"}';
    end call_idfj_content;
 
/******************************************************************************************************************
File Name     : CALL_IDFJ_LIST
Purpose       : To get the LIST OF IDFJ Data 
Input         : P_MEDDRA_TYPE :- Meddra tis passed in this
                P_RESUME_CODE :- The Last SEQNUM for the current page/ This is used for pagination
                P_RESULT  :- Content on the basis of each code will be returned in form of JSON
                START_DATE :- START DATE FROM WHICH DATA NEEDS TO BE PICKED
                END_DATE :- THE DATE TILL WHICH WE NEED TO FETCH DATA.
Change Log    : Mayank Gupta,  31-JAN-2024 UPDATED Jira NVS-530,
******************************************************************************************************************/

    procedure call_idfj_list (
        p_meddra_type in varchar2,
        p_resume_code in number,
        start_date    in varchar2,
        end_date      in varchar2,
        p_result      out clob
    ) as
    begin
        if p_meddra_type = 'JDRUG_PN_FORMULATION_CODE_LIST' then
            p_result := whodd_idf_jdrug_jpn_formulation_code_list(p_resume_code, to_timestamp(start_date, 'DD-MM-RR fmHH24:fmMI:SSXFF'
            ), to_timestamp(end_date, 'DD-MM-RR fmHH24:fmMI:SSXFF'));

            halo_db_logger.write_log('IDFJ',
                                     'Halo',
                                     'WHODD_C_MGMT',
                                     'CALL_IDFJ_LIST',
                                     3,
                                     'INFO: WHODD_IDFJ_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'JDRUG_JPN_DRUG_DICT' then
            p_result := whodd_idf_jdrug_jpn_drug_dict_list(p_resume_code, to_timestamp(start_date, 'DD-MM-RR fmHH24:fmMI:SSXFF'), to_timestamp
            (end_date, 'DD-MM-RR fmHH24:fmMI:SSXFF'));

            halo_db_logger.write_log('IDFJ',
                                     'Halo',
                                     'WHODD_C_MGMT',
                                     'CALL_IDFJ_LIST',
                                     3,
                                     'INFO: WHODD_IDFJ_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        else
            p_result := '{"error": "Invalid P_IDFJ_TYPE value. Please provide valid IDFJ type."}';
            -- dbms_output.put_line('P_MEDDRA_LEVEL = ' || P_MEDDRA_LEVEL); 
            halo_db_logger.write_log('IDFJ', 'Halo', 'WHODD_C_MGMT', 'CALL_IDFJ_LIST', 1,
                                     'INFO: PROCESSSING ELSE BLOCK');
        end if;
    exception
        when others then
            halo_db_logger.write_log('IDFJ',
                                     'Halo',
                                     'WHODD_C_MGMT',
                                     'CALL_IDFJ_LIST',
                                     3,
                                     'INFO: WHODD_IDFJ_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            p_result := '{"statusCode":"-1", "errorMessage":"Unhandled error: '
                        || sqlerrm
                        || ' Please provide a valid list of parameters"}';
    end call_idfj_list;
 
--------------------------------------------------------CRT----------------------------------------------------------------------------

    procedure call_crt_list (
        p_meddra_type in varchar2,
        p_resume_code in number,
        p_result      out clob
    ) as
    /******************************************************************************************************************
    Purpose       : To get the LIST OF CRT Data 
    Input         : P_MEDDRA_TYPE :- Meddra type passed in this
                    P_RESUME_CODE :- The Last SEQNUM for the current page/ This is used for pagination
                    P_RESULT  :- Content on the basis of each code will be returned in form of JSON
    Change Log    : Vaishnavi Ojha,  09-02-2024 Jira NVS-505
    ******************************************************************************************************************/
    begin
        if p_meddra_type = 'WHODD_CRT_JP_ATC' then
            p_result := whodd_crt_jp_atc_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_CRT_LIST',
                                     1,
                                     'INFO: WHODD_CRT_JP_ATC_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_CRT_JP_GENERIC_NAMES' then
            p_result := whodd_crt_jp_generic_names_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_CRT_LIST',
                                     1,
                                     'INFO: WHODD_CRT_JP_GENERIC_NAMES_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_CRT_JP_ID_MAPPING' then
            p_result := whodd_crt_jp_id_mapping_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_CRT_LIST',
                                     1,
                                     'INFO: WHODD_CRT_JP_ID_MAPPING_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_CRT_JP_ID_TYPE' then
            p_result := whodd_crt_jp_id_type_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_CRT_LIST',
                                     1,
                                     'INFO: WHODD_CRT_JP_ID_TYPE_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        elsif p_meddra_type = 'WHODD_CRT_JP_CONCATENATED' then
            p_result := whodd_crt_jp_concatenated_list(p_resume_code);
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_CRT_LIST',
                                     1,
                                     'INFO: WHODD_CRT_JP_CONCATENATED_LIST:'
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

        else
                -- Handle other cases or raise an error
            p_result := '{"error": "Invalid P_CRT_TYPE value. Please provide valid CRT type."}';
        end if;
    exception
        when others then
                -- Handle any other exceptions here
            p_result := '{"statusCode":"-1", "errorMessage":"Unhandled error: '
                        || sqlerrm
                        || ' Please provide a valid list of parameters"}';
    end call_crt_list;

    function whodd_crt_jp_atc_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'CRT' value
                            json_object(
                                'WHODD_CRT_JP_ATC' value json_arrayagg(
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
                    whodd_crt_jp_atc src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            -- Log the error and re-raise the exception
            halo_db_logger.write_log('CRT',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_CRT_JP_ATC_LIST',
                                     4,
                                     'ERROR: PROCESSING WHODD_CRT_JP_ATC_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end whodd_crt_jp_atc_list;

    function whodd_crt_jp_generic_names_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'CRT' value
                            json_object(
                                'WHODD_CRT_JP_GENERIC_NAMES' value json_arrayagg(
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
                    whodd_crt_jp_generic_names src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            -- Log the error and re-raise the exception
            halo_db_logger.write_log('CRT',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_CRT_JP_GENERIC_NAMES_LIST',
                                     4,
                                     'ERROR: PROCESSING WHODD_CRT_JP_GENERIC_NAMES_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end whodd_crt_jp_generic_names_list;

    function whodd_crt_jp_id_mapping_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'CRT' value
                            json_object(
                                'WHODD_CRT_JP_ID_MAPPING' value json_arrayagg(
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
                    whodd_crt_jp_id_mapping src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            -- Log the error and re-raise the exception
            halo_db_logger.write_log('CRT',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_CRT_JP_ID_MAPPING_LIST',
                                     4,
                                     'ERROR: PROCESSING WHODD_CRT_JP_ID_MAPPING_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end whodd_crt_jp_id_mapping_list;

    function whodd_crt_jp_id_type_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'CRT' value
                            json_object(
                                'WHODD_CRT_JP_ID_TYPE' value json_arrayagg(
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
                    whodd_crt_jp_id_type src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            -- Log the error and re-raise the exception
            halo_db_logger.write_log('CRT',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_CRT_JP_ID_TYPE_LIST',
                                     4,
                                     'ERROR: PROCESSING WHODD_CRT_JP_ID_TYPE_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end whodd_crt_jp_id_type_list;

    function whodd_crt_jp_concatenated_list (
        p_resume_code in number
    ) return clob is
        json_result clob;
    begin
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'CRT' value
                            json_object(
                                'WHODD_CRT_JP_CONCATENATED' value json_arrayagg(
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
                    whodd_crt_jp_concatenated src
            )
        where
                rn > nvl(p_resume_code, 0)
            and rn < k_page_size;

        return json_result;
    exception
        when others then
            -- Log the error and re-raise the exception
            halo_db_logger.write_log('CRT',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_CRT_JP_CONCATENATED_LIST',
                                     4,
                                     'ERROR: PROCESSING WHODD_CRT_JP_CONCATENATED_LIST: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
    end whodd_crt_jp_concatenated_list;

    procedure call_crt_content (
        p_input_json clob,
        p_result     out clob
    ) as
        /******************************************************************************************************************
        Purpose       : To get the CONTENT OF CRT Data 
        Input         : P_MEDDRA_TYPE :- Meddra type passed in this
                        P_RESUME_CODE :- The Last SEQNUM for the current page/ This is used for pagination
                        P_RESULT  :- Content on the basis of each code will be returned in form of JSON
        Change Log    : Vaishnavi Ojha,  09-02-2024 Jira NVS-507
        ******************************************************************************************************************/
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'CALL_CRT_CONTENT', 1,
                                 'INFO: PROCESSSING CALL_CRT_CONTENT: ' || p_input_json);

        for req_rec in (
            select
                *
            from
                json_table ( to_clob(p_input_json), '$[*]'
                    columns (
                        p_meddra_type varchar2 path '$.P_CRT_TYPE',
                        p_code clob format json path '$.P_CODE'
                    )
                )
        ) loop
            if req_rec.p_meddra_type = 'WHODD_CRT_JP_ATC' then
                p_result := whodd_crt_jp_atc_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_CRT_CONTENT',
                                         1,
                                         'INFO: WHODD_CRT_JP_ATC_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.p_meddra_type = 'WHODD_CRT_JP_GENERIC_NAMES' then
                p_result := whodd_crt_jp_generic_names_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_CRT_CONTENT',
                                         1,
                                         'INFO: WHODD_CRT_JP_GENERIC_NAMES_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.p_meddra_type = 'WHODD_CRT_JP_ID_MAPPING' then
                p_result := whodd_crt_jp_id_mapping_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_CRT_CONTENT',
                                         1,
                                         'INFO: WHODD_CRT_JP_ID_MAPPING_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.p_meddra_type = 'WHODD_CRT_JP_ID_TYPE' then
                p_result := whodd_crt_jp_id_type_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_CRT_CONTENT',
                                         1,
                                         'INFO: WHODD_CRT_JP_ID_TYPE_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            elsif req_rec.p_meddra_type = 'WHODD_CRT_JP_CONCATENATED' then
                p_result := whodd_crt_jp_concatenated_content_json(req_rec.p_code);
                halo_db_logger.write_log('WHODD',
                                         'HALO',
                                         'WHODD_C_MGMT',
                                         'CALL_CRT_CONTENT',
                                         1,
                                         'INFO: WHODD_CRT_JP_CONCATENATED_CONTENT_JSON'
                                         || substr(sqlerrm, 1, 1000)
                                         || '. '
                                         || dbms_utility.format_error_backtrace());

            else
                halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'CALL_CRT_CONTENT', 1,
                                         'INFO: PROCESSSING ELSE BLOCK');
                            -- Handle other cases or raise an error
                p_result := '{"error": "Invalid P_CRT_TYPE value. Please provide valid CRT tpe."' || '}';
            end if;
        end loop;

    exception
        when others then
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'CALL_CRT_CONTENT',
                                     4,
                                     'INFO: PROCESSSING CALL_CRT_CONTENT  '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());
            -- Handle any other exceptions here
            p_result := '{"statusCode":"-1", "errorMessage": "Unhandled error: '
                        || sqlerrm
                        || dbms_utility.format_error_backtrace()
                        || ' Please provide a valid list of parameters"}';
    end call_crt_content;

    function whodd_crt_jp_atc_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_CRT_JP_ATC_CONTENT_JSON', 1,
                                 'INFO: PROCESSING WHODD_CRT_JP_ATC_CONTENT_JSON: '
                                 || 'START '
                                 || ' GROUP_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'CRT' value
                            json_object(
                                'WHODD_CRT_JP_ATC' value json_arrayagg(
                                    json_object(
                                        'DRUG_CODE' value drug_code,
                                        'ATC_CODE' value atc_code,
                                        'ATC_TEXT' value atc_text,
                                        'OFFICIAL' value official,
                                        'OFFICIAL_DESCRIPTION' value official_description,
                                                'LANGUAGE_CODE' value language_code,
                                        'LAST_MODIFIED_DATE' value last_modified_date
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
                    whodd_crt_jp_atc src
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
            -- Log the error and re-raise the exception
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_CRT_JP_ATC_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_CRT_JP_ATC_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_CRT_JP_ATC_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_CRT_JP_ATC_CONTENT_JSON: ' || 'END');

    end whodd_crt_jp_atc_content_json;

    function whodd_crt_jp_generic_names_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_CRT_JP_GENERIC_NAMES_CONTENT_JSON', 1,
                                 'INFO: PROCESSING WHODD_CRT_JP_GENERIC_NAMES_CONTENT_JSON: '
                                 || 'START '
                                 || ' GROUP_ID :- '
                                 || p_code);

        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'CRT' value
                            json_object(
                                'WHODD_CRT_JP_GENERIC_NAMES' value json_arrayagg(
                                    json_object(
                                        'DRUG_CODE' value drug_code,
                                        'GENERIC_NAME' value generic_name,
                                        'LANGUAGE_CODE' value language_code,
                                        'LAST_MODIFIED_DATE' value last_modified_date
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
                    whodd_crt_jp_generic_names src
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
            -- Log the error and re-raise the exception
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_CRT_JP_GENERIC_NAMES_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_CRT_JP_GENERIC_NAMES_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_CRT_JP_GENERIC_NAMES_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_CRT_JP_GENERIC_NAMES_CONTENT_JSON: ' || 'END');

    end whodd_crt_jp_generic_names_content_json;

    function whodd_crt_jp_id_mapping_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_CRT_JP_ID_MAPPING_CONTENT_JSON', 1,
                                 'INFO: PROCESSING WHODD_CRT_JP_ID_MAPPING_CONTENT_JSON: '
                                 || 'START '
                                 || ' GROUP_ID :- '
                                 || p_code);
        -- Query to fetch data from the table and generate JSON
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'CRT' value
                            json_object(
                                'WHODD_CRT_JP_ID_MAPPING' value json_arrayagg(
                                    json_object(
                                        'ID_MAPPING_TYPE_1' value id_mapping_type_1,
                                        'ID_1' value id_1,
                                        'ID_MAPPING_TYPE_2' value id_mapping_type_2,
                                        'ID_2' value id_2,
                                        'DICTIONARY_TYPE' value dictionary_type,
                                                'LANGUAGE_CODE' value language_code,
                                        'LAST_MODIFIED_DATE' value last_modified_date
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
                    whodd_crt_jp_id_mapping src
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
            -- Log the error and re-raise the exception
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_CRT_JP_ID_MAPPING_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_CRT_JP_ID_MAPPING_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_CRT_JP_ID_MAPPING_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_CRT_JP_ID_MAPPING_CONTENT_JSON: ' || 'END');

    end whodd_crt_jp_id_mapping_content_json;

    function whodd_crt_jp_id_type_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_CRT_JP_ID_TYPE_CONTENT_JSON', 1,
                                 'INFO: PROCESSING WHODD_CRT_JP_ID_TYPE_CONTENT_JSON: '
                                 || 'START '
                                 || ' GROUP_ID :- '
                                 || p_code);
        -- Query to fetch data from the table and generate JSON
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'CRT' value
                            json_object(
                                'WHODD_CRT_JP_ID_TYPE' value json_arrayagg(
                                    json_object(
                                        'ID_MAPPING_TYPE' value id_mapping_type,
                                        'DESCRIPTION' value description,
                                        'LANGUAGE_CODE' value language_code,
                                        'LAST_MODIFIED_DATE' value last_modified_date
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
                    whodd_crt_jp_id_type src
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
            -- Log the error and re-raise the exception
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_CRT_JP_ID_TYPE_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_CRT_JP_ID_TYPE_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_CRT_JP_ID_TYPE_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_CRT_JP_ID_TYPE_CONTENT_JSON: ' || 'END');

    end whodd_crt_jp_id_type_content_json;

    function whodd_crt_jp_concatenated_content_json (
        p_code in clob
    ) return clob is
        json_result clob;
    begin
        halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_CRT_JP_CONCATENATED_CONTENT_JSON', 1,
                                 'INFO: PROCESSING WHODD_CRT_JP_CONCATENATED_CONTENT_JSON: '
                                 || 'START '
                                 || ' GROUP_ID :- '
                                 || p_code);
        -- Query to fetch data from the table and generate JSON
        select
            json_object(
                'HALO_MESSAGE' value
                    json_object(
                        'CRT' value
                            json_object(
                                'WHODD_CRT_JP_CONCATENATED' value json_arrayagg(
                                    json_object(
                                        'DRUG_CODE' value drug_code,
                                        'IDF_CODE' value idf_code,
                                        'DICTIONARY_TYPE' value dictionary_type,
                                        'GENERIC_NAME' value generic_name,
                                        'ATC_CODE' value atc_code,
                                                'ATC_TEXT' value atc_text,
                                        'OFFICIAL' value official,
                                        'OFFICIAL_DESCRIPTION' value official_description,
                                        'LANGUAGE_CODE' value language_code,
                                        'LAST_MODIFIED_DATE' value last_modified_date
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
                    whodd_crt_jp_concatenated src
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
            -- Log the error and re-raise the exception
            halo_db_logger.write_log('WHODD',
                                     'HALO',
                                     'WHODD_C_MGMT',
                                     'WHODD_CRT_JP_CONCATENATED_CONTENT_JSON',
                                     4,
                                     'ERROR: PROCESSING WHODD_CRT_JP_CONCATENATED_CONTENT_JSON: '
                                     || substr(sqlerrm, 1, 1000)
                                     || '. '
                                     || dbms_utility.format_error_backtrace());

            raise;
            halo_db_logger.write_log('WHODD', 'HALO', 'WHODD_C_MGMT', 'WHODD_CRT_JP_CONCATENATED_CONTENT_JSON', 1,
                                     'INFO: PROCESSING WHODD_CRT_JP_CONCATENATED_CONTENT_JSON: ' || 'END');

    end whodd_crt_jp_concatenated_content_json;

end whodd_c_mgmt;
/

