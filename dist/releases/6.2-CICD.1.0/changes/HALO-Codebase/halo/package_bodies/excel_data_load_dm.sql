-- liquibase formatted sql
-- changeset HALO:1764246167687 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\excel_data_load_dm.sql
-- sqlcl_snapshot src/database/halo/package_bodies/excel_data_load_dm.sql:null:95e3f0921657552fc2b49b25b243c76c4586e444:create

create or replace package body halo.excel_data_load_dm is
/******************************************************************************
   NAME:       EXCEL_DATA_LOAD_DM
   PURPOSE:    This is to load data into HALO for CSL data migration
   AUTHOR:     Sudarshan Hegde
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------   
   1.0        05-Sep-2022 Sudarshan  1. Created this package HLP-2163,
              09-Sep-2022 Sudarshan  1. Change done for PV oversight HLP-2164
			  16-Sep-2022 Sudarshan  1. Implemented Review comments HLP-2164
			  16-Sep-2022 Sudarshan  1. CR implemented HLP-2648
			  16-NOV-2022 Sudarshan	 1. HLP-2713 moved Column names to config
			  21-NOV-2022 Sudarshan  1. CR implemented: HLP-2837, HLP-2839, HLP-2851, HLP-2852
			  06-DEC-2022 Sudarshan  1. CR implemented: HLP-3029
******************************************************************************/
-- *************************************************** UTILITY CODE ***************************************************
    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end;
-- *************************************************** HELPER FUNCTIONS: CODE TO ID ***************************************************
    function split_n_get_comma_sep_codelist (
        p_source_string in varchar2,
        p_delimiter     in varchar2 default ','
    ) return varchar2 is

        v_result     varchar2(2000);
        v_com_sep_id varchar2(2000) := null;
        v_counter    number := 0;
    begin
        log_debug('SPLIT_N_GET_COMMA_SEP_CODELIST', 'BEGIN');
        if (
            p_source_string is not null
            and p_delimiter is not null
        ) then
            for rec in (
                select
                    lv_charval1 as val,
                    lv_numval1  as id
                from
                    halo.gom_lv
                where
                        lv_refid = 102484
                    and lv_charval1 in (
                        select
                            trim(regexp_substr(p_source_string, '[^'
                                                                || p_delimiter
                                                                || ']+', 1, level))
                        from
                            dual
                        connect by
                            regexp_substr(p_source_string, '[^'
                                                           || p_delimiter
                                                           || ']+', 1, level) is not null
                    )
            ) loop
                if ( v_counter = 0 ) then
                    v_com_sep_id := rec.val;
                else
                    v_com_sep_id := v_com_sep_id
                                    || ','
                                    || rec.val;
                end if;

                v_counter := v_counter + 1;
            end loop;

            v_result := v_com_sep_id;
        else
            v_result := null;
        end if;

        return v_result;
    exception
        when others then
		 -- Log Error
            log_error('SPLIT_N_GET_COMMA_SEP_CODELIST',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end split_n_get_comma_sep_codelist;

    function get_codelist_id (
        p_ref_id       in number,
        p_decode_value in varchar2
    ) return number is
        v_code_value number;
    begin
        log_debug('GET_CODELIST_ID', 'BEGIN');
        begin
            select
                lv_numval1
            into v_code_value
            from
                gom_lv
            where
                    lv_refid = p_ref_id
                and lv_charval1 = p_decode_value
            order by
                lv_numval1 asc;

        exception
            when no_data_found then
                v_code_value := null;
                log_info('GET_CODELIST_ID', 'NO data for REF_ID:'
                                            || p_ref_id
                                            || '. DECODE_VALUE:'
                                            || p_decode_value);
            when others then
                raise;
        end;

        return v_code_value;
    exception
        when no_data_found then
            v_code_value := null;
            log_info('GET_CODELIST_ID', 'NO data for REF_ID:'
                                        || p_ref_id
                                        || '. DECODE_VALUE:'
                                        || p_decode_value);
        when others then
		 -- Log Error
            log_error('GET_CODELIST_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_codelist_id;

    function get_wf_codelist_id (
        p_ref_id       in number,
        p_decode_value in varchar2,
        p_wf_id        number
    ) return number is
        v_code_value number;
    begin
        log_debug('GET_WF_CODELIST_ID', 'BEGIN');
        begin
            select
                lv_numval1
            into v_code_value
            from
                gom_lv
            where
                    lv_refid = p_ref_id
                and lv_charval1 = p_decode_value
                and lv_numval2 = p_wf_id
            order by
                lv_numval1 asc;

        exception
            when no_data_found then
                v_code_value := null;
                log_info('GET_WF_CODELIST_ID', 'NO data for REF_ID:'
                                               || p_ref_id
                                               || '. DECODE_VALUE:'
                                               || p_decode_value
                                               || '. WF_ID:'
                                               || p_wf_id);

            when others then
                raise;
        end;

        return v_code_value;
    exception
        when no_data_found then
            v_code_value := null;
            log_info('GET_WF_CODELIST_ID', 'NO data for REF_ID:'
                                           || p_ref_id
                                           || '. DECODE_VALUE:'
                                           || p_decode_value
                                           || '. WF_ID:'
                                           || p_wf_id);

        when others then
		 -- Log Error
            log_error('GET_WF_CODELIST_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_wf_codelist_id;

    function is_number (
        p_string in varchar2
    ) return int is
        v_new_num number;
    begin
        v_new_num := to_number ( p_string );
        return 1;
    exception
        when value_error then
            return 0;
    end is_number;

    function get_product_id (
        p_product_name in varchar2
    ) return number is
        v_product_id number := null;
        v_count      number := 0;
    begin
        begin
            select
                count(product_id)
            into v_count
            from
                view_products
            where
                    upper(product) = upper(p_product_name)
                and rownum = 1;

            if v_count > 0 then
                select
                    product_id
                into v_product_id
                from
                    view_products
                where
                        upper(product) = upper(p_product_name)
                    and rownum = 1;

            end if;

        exception
            when no_data_found then
                v_product_id := null;
                log_info('GET_PRODUCT_ID', 'NO data for PRODUCT_NAME:' || p_product_name);
            when others then
                log_error('GET_PRODUCT_ID',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        return v_product_id;
    end;

    function get_territory_id (
        p_territory_name in varchar2
    ) return number is
        v_territory_id number := null;
        v_count        number := 0;
    begin
        begin
            select
                count(territory_id)
            into v_count
            from
                view_territories_incl_alt
            where
                    upper(territory) = upper(p_territory_name)
                and rownum = 1;

            if v_count > 0 then
                select
                    territory_id
                into v_territory_id
                from
                    view_territories_incl_alt
                where
                        upper(territory) = upper(p_territory_name)
                    and rownum = 1;

            end if;

        exception
            when no_data_found then
                v_territory_id := null;
                log_info('GET_TERRITORY_ID', 'NO data for TERRITORY_NAME:' || p_territory_name);
            when others then
                log_error('GET_TERRITORY_ID',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());
        end;

        return v_territory_id;
    end;

    function get_user_id (
        p_user_name in varchar2
    ) return varchar2 is
        v_user_id varchar2(300) := null;
        v_count   number := 0;
    begin
        begin
            select
                count(*)
            into v_count
            from
                halo.gom_users
            where
                    user_fullname = p_user_name
                and user_type in ( 1, 3 )
                and nvl(deleted, 0) = 0;

            if v_count > 0 then
                select
                    user_login_id
                into v_user_id
                from
                    halo.gom_users
                where
                        user_fullname = p_user_name
                    and user_type in ( 1, 3 )
                    and nvl(deleted, 0) = 0;

            end if;

        exception
            when no_data_found then
                v_user_id := null;
                log_info('GET_USER_ID', 'NO data for USER_NAME:' || p_user_name);
            when others then
                v_user_id := null;
                log_error('GET_USER_ID',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end;

        return v_user_id;
    end;

    function get_orgentity_id (
        p_orgentity_name in varchar2
    ) return number is
        v_orgentity_id number := null;
        v_count        number := 0;
    begin
        begin
            select
                count(*)
            into v_count
            from
                halo.view_orgentities_all
            where
                upper(orgentity) = upper(p_orgentity_name);

            if v_count > 0 then
                select
                    orgentity_id
                into v_orgentity_id
                from
                    halo.view_orgentities_all
                where
                        upper(orgentity) = upper(p_orgentity_name)
                    and rownum = 1;

            end if;

        exception
            when no_data_found then
                v_orgentity_id := null;
                log_info('GET_ORGENTITY_ID', 'NO data for ORGENTITY_NAME:' || p_orgentity_name);
            when others then
                v_orgentity_id := null;
                log_error('GET_ORGENTITY_ID',
                          'Unhandled exception: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end;

        return v_orgentity_id;
    end;

    procedure update_gom_process_master
	/******************************************************************************************************************
	Purpose       : Update GOM Process MASTER
	Input         : 
	Change Log    : Sudarshan Hegde, 12-OCT-2022 Created Jira ID: HLP-2211
	******************************************************************************************************************/ (
        p_master_id      number,
        p_master_type_id number,
        p_comments       varchar2,
        p_notes          varchar2 default null
    ) as
        v_errorstring varchar2(4000);
    begin
        begin
            update gom_process_master
            set
                master_type = p_master_type_id,
                master_description = master_description
                                     || chr(13)
                                     || chr(10)
                                     || p_comments,
                master_notes = p_notes
            where
                    master_id = p_master_id
                and current_revision = 1;

        exception
            when others then
                v_errorstring := 'Error in UPDATE_GOM_PROCESS_MASTER, while Updating GPM master AGREEMENT record: MASTER_ID:'
                                 || p_master_id
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
                raise;
        end;
    end update_gom_process_master;

    procedure update_gom_agreements
        /******************************************************************************************************************
        Purpose       : Update GOM Process MASTER
        Input         : 
        Change Log    : Sudarshan Hegde, 12-OCT-2022 Created Jira ID: HLP-2211
        ******************************************************************************************************************/ (
        p_master_id         number,
        p_role_group        number := null,
        p_business_relation number,
        p_version           number
    ) as
        v_errorstring varchar2(4000);
    begin
        begin
            update gom_agreements
            set
                agreement_roles_description = p_role_group,
                agreement_status_business_rel = p_business_relation,
                agreement_version = p_version
            where
                    master_id = p_master_id
                and current_revision = 1;

        exception
            when others then
                v_errorstring := 'Error in UPDATE_GOM_AGREEMENTS while Updating GPM master AGREEMENT record: MASTER_ID:'
                                 || p_master_id
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
                raise;
        end;
    end update_gom_agreements;

    procedure update_gom_orgentities
        /******************************************************************************************************************
        Purpose       : Update GOM_ORGENTITIES
        Input         : 
        Change Log    : Sudarshan Hegde, 12-OCT-2022 Created Jira ID: HLP-2211
        ******************************************************************************************************************/ (
        p_master_id  number,
        p_role_group number := null
    ) as
        v_errorstring varchar2(4000);
    begin
        begin
            update gom_orgentities
            set
                orgentities_roles_description = p_role_group
            where
                    orgentities_id = p_master_id
                and current_revision = 1;

        exception
            when others then
                v_errorstring := 'Error in UPDATE_GOM_ORGENTITIES PROC while Updating GOM_ORGENTITIES: master_id:'
                                 || p_master_id
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
                raise;
        end;
    end update_gom_orgentities;
-- *************************************************** MAIN PROCEDURES ***************************************************
    procedure gom_load_qeops_dm 
	/******************************************************************************************************************
	File Name     : GOM_LOAD_QEOPS_DM
	Purpose       : Loading QEOPS data to a given agreement number
	Input         : 
	Change Log    : Sudarshan Hegde, 30-Aug-2022 Created Jira ID: HLP-2163
	******************************************************************************************************************/ (
        p_company_name              in varchar2,
        p_sap_no                    in varchar2,
        p_vendor_id                 in varchar2,
        p_vendor_services           in varchar2,
        p_detail_service_descrip    in varchar2,
        p_exp_start_date            in varchar2,
        p_pre_exist_vendor_det      in varchar2,
        p_exp_exist_vendor          in varchar2,
        p_program_info              in varchar2,
        p_program_no_of_patient     in varchar2,
        p_pva_decision              in varchar2,
        p_pva_decision_comments     in varchar2,
        p_qual_decision             in varchar2,
        p_qual_decision_comment     in varchar2,
        p_type_of_q                 in varchar2,
        p_vendor_risk_score         in number,
        p_qual_statement            in varchar2,
        p_mgmt_plan_comment         in varchar2,
        p_date_q_sent_vendor        in varchar2,
        p_date_completed_q_from_ven in varchar2,
        p_init_assess_result        in varchar2,
        p_assess_activity           in varchar2,
        p_assess_type               in varchar2,
        p_vendor_status             in varchar2
    ) as

        gpm_row_type                gom_process_master%rowtype := null;
        v_errorstring               varchar2(4000);
        v_master_id                 number;
        v_imp_comp_wf_id            integer;
        v_ext_comp_wf_id            integer;
        v_next_task                 number := 0;
        v_create_child_records      number := 0;
        wf_ext_name                 varchar2(300) := '';
        wf_imp_name                 varchar2(300) := '';
        v_qual_decision             varchar2(4000) := '';
        v_company_name              varchar2(500);
        v_sap_no                    varchar2(500);
        v_vendor_id                 varchar2(500);
        v_vendor_services           varchar2(4000);
        v_detail_service_descrip    varchar2(4000);
        v_exp_start_date            date;
        v_pre_exi_vendor_dtls       varchar2(4000);
        v_exp_existing_vendor       varchar2(4000);
        v_program_information       varchar2(4000);
        v_program_no_of_patient     varchar2(4000);
        v_pva_decision              varchar2(4000);
        v_pva_decision_comments     varchar2(4000);
        v_qual_decision_comment     varchar2(4000);
        v_type_of_q                 varchar2(4000);
        v_vendor_risk_score         number;
        v_qual_statement            varchar2(4000);
        v_mgmt_plan_comment         varchar2(4000);
        v_pre_exist_vendor_det      varchar2(4000);
        v_exp_exist_vendor          varchar2(4000);
        v_program_info              varchar2(4000);
        v_date_q_sent_vendor        date;
        v_date_completed_q_from_ven date;
        v_init_assess_result        varchar2(500);
        v_assess_activity           varchar2(500);
        v_assess_type               varchar2(500);
        v_vendor_status             varchar2(500);
    begin
        log_info('GOM_LOAD_QEOPS_DM', p_company_name
                                      || ' ; '
                                      || p_sap_no
                                      || ' ; '
                                      || p_vendor_id
                                      || ' ; '
                                      || p_vendor_services
                                      || ' ; '
                                      || p_detail_service_descrip
                                      || ' ; '
                                      || p_exp_start_date
                                      || ' ; '
                                      || p_program_no_of_patient
                                      || ' ; '
                                      || p_pva_decision
                                      || ' ; '
                                      || p_pva_decision_comments
                                      || ' ; '
                                      || p_qual_decision
                                      || ' ; '
                                      || p_qual_decision_comment
                                      || ' ; '
                                      || p_type_of_q
                                      || ' ; '
                                      || p_vendor_risk_score
                                      || ' ; '
                                      || p_qual_statement
                                      || ' ; '
                                      || p_mgmt_plan_comment
                                      || ' ; '
                                      || p_date_q_sent_vendor
                                      || ' ; '
                                      || p_date_completed_q_from_ven
                                      || ' ; '
                                      || p_init_assess_result
                                      || ' ; '
                                      || p_assess_activity
                                      || ' ; '
                                      || p_assess_type
                                      || ' ; '
                                      || p_vendor_status);

        v_company_name :=
            case
                when p_company_name = 'null' then
                    null
                else
                    p_company_name
            end;
        v_sap_no :=
            case
                when p_sap_no = 'null' then
                    null
                else
                    p_sap_no
            end;
        v_vendor_id :=
            case
                when p_vendor_id = 'null' then
                    null
                else
                    p_vendor_id
            end;
        v_vendor_services :=
            case
                when p_vendor_services = 'null' then
                    null
                else
                    p_vendor_services
            end;
        v_pre_exist_vendor_det :=
            case
                when p_pre_exist_vendor_det = 'null' then
                    null
                else
                    p_pre_exist_vendor_det
            end;
        v_exp_exist_vendor :=
            case
                when p_exp_exist_vendor = 'null' then
                    null
                else
                    p_exp_exist_vendor
            end;
        v_program_info :=
            case
                when p_program_info = 'null' then
                    null
                else
                    p_program_info
            end;
        v_detail_service_descrip :=
            case
                when p_detail_service_descrip = 'null' then
                    null
                else
                    p_detail_service_descrip
            end;
        v_program_no_of_patient :=
            case
                when p_program_no_of_patient = 'null' then
                    null
                else
                    p_program_no_of_patient
            end;
        v_pva_decision :=
            case
                when p_pva_decision = 'null' then
                    null
                else
                    p_pva_decision
            end;
        v_pva_decision_comments :=
            case
                when p_pva_decision_comments = 'null' then
                    null
                else
                    p_pva_decision_comments
            end;
        v_qual_decision :=
            case
                when p_qual_decision = 'null' then
                    null
                else
                    p_qual_decision
            end;
        v_qual_decision_comment :=
            case
                when p_qual_decision_comment = 'null' then
                    null
                else
                    p_qual_decision_comment
            end;
        v_type_of_q :=
            case
                when p_type_of_q = 'null' then
                    null
                else
                    p_type_of_q
            end;
        v_vendor_risk_score :=
            case
                when p_vendor_risk_score = - 99999 then
                    null
                else
                    p_vendor_risk_score
            end;
        v_qual_statement :=
            case
                when p_qual_statement = 'null' then
                    null
                else
                    p_qual_statement
            end;
        v_mgmt_plan_comment :=
            case
                when p_mgmt_plan_comment = 'null' then
                    null
                else
                    p_mgmt_plan_comment
            end;
        v_init_assess_result :=
            case
                when p_init_assess_result = 'null' then
                    null
                else
                    p_init_assess_result
            end;
        v_assess_activity :=
            case
                when p_assess_activity = 'null' then
                    null
                else
                    p_assess_activity
            end;
        v_assess_type :=
            case
                when p_assess_type = 'null' then
                    null
                else
                    p_assess_type
            end;
        v_vendor_status :=
            case
                when p_vendor_status = 'null' then
                    null
                else
                    p_vendor_status
            end;
        if ( p_exp_start_date != 'null' ) then
            begin
                v_exp_start_date := to_date ( p_exp_start_date, 'YYYY-MM-DD HH24:MI:SS' );
            exception
                when others then
                    v_errorstring := 'P_EXP_START_DATE:'
                                     || p_exp_start_date
                                     || '. '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace();

                    log_error('GOM_LOAD_QEOPS_DM', v_errorstring);
                    v_exp_start_date := null;
            end;
        else
            v_exp_start_date := null;
        end if;

        if ( p_date_q_sent_vendor != 'null' ) then
            begin
                v_date_q_sent_vendor := to_date ( p_date_q_sent_vendor, 'YYYY-MM-DD HH24:MI:SS' );
            exception
                when others then
                    v_errorstring := 'P_DATE_Q_SENT_VENDOR:'
                                     || p_date_q_sent_vendor
                                     || '. '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace();

                    log_error('GOM_LOAD_QEOPS_DM', v_errorstring);
                    v_date_q_sent_vendor := null;
            end;
        else
            v_date_q_sent_vendor := null;
        end if;

        if ( p_date_completed_q_from_ven != 'null' ) then
            begin
                v_date_completed_q_from_ven := to_date ( p_date_completed_q_from_ven, 'YYYY-MM-DD HH24:MI:SS' );
            exception
                when others then
                    v_errorstring := 'P_DATE_COMPLETED_Q_FROM_VEN:'
                                     || p_date_completed_q_from_ven
                                     || '. '
                                     || sqlerrm
                                     || chr(13)
                                     || chr(10)
                                     || dbms_utility.format_error_backtrace();

                    log_error('GOM_LOAD_QEOPS_DM', v_errorstring);
                    v_date_completed_q_from_ven := null;
            end;
        else
            v_date_completed_q_from_ven := null;
        end if;

        begin
            wf_ext_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'EXTERNAL_WORKFLOW');
            select
                wf_id
            into v_ext_comp_wf_id
            from
                gom_wf
            where
                upper(wf_name) = upper(wf_ext_name);

        exception
            when others then
                v_errorstring := 'Configuration missing. Could not find value for EXTERNAL_WORKFLOW under parameter ORG_WORKFLOWS. '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_QEOPS_DM', v_errorstring);
                raise;
        end;

        begin
            wf_imp_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'IMPORTED_WORKFLOW');
            select
                wf_id
            into v_imp_comp_wf_id
            from
                gom_wf
            where
                upper(wf_name) = upper(wf_imp_name);

        exception
            when others then
                v_errorstring := 'Configuration missing. Could not find value for IMPORTED_WORKFLOW under parameter ORG_WORKFLOWS. '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_QEOPS_DM', v_errorstring);
                raise;
        end;

        begin
            select
                *
            into gpm_row_type
            from
                gom_process_master
            where
                ( master_title = v_company_name
                  or source_system_ref = v_sap_no )
                and current_revision = 1
                and master_wf_id = v_ext_comp_wf_id;

        exception
            when no_data_found then
                begin
                    select
                        *
                    into gpm_row_type
                    from
                        gom_process_master
                    where
                        ( master_title = v_company_name
                          or source_system_ref = v_sap_no )
                        and current_revision = 1
                        and master_wf_id = v_imp_comp_wf_id;

                exception
                    when others then
                        v_errorstring := 'Master record does not exist for Company Name: '
                                         || v_company_name
                                         || '. Sapno:'
                                         || v_sap_no
                                         || '.'
                                         || sqlerrm
                                         || chr(13)
                                         || chr(10)
                                         || dbms_utility.format_error_backtrace();

                        log_error('GOM_LOAD_QEOPS_DM', v_errorstring);
                        raise;
                end;
            when others then
                v_errorstring := 'Master record does not exist for Company Name: '
                                 || v_company_name
                                 || '. Sapno:'
                                 || v_sap_no
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_QEOPS_DM', v_errorstring);
                raise;
        end;

        if ( gpm_row_type.master_wf_id = v_imp_comp_wf_id ) then
            v_next_task := gom_get_first_wf_task_id(v_ext_comp_wf_id);
            gom_change_workflow(gpm_row_type.master_id, 'Organisation link to argreement, Moving imported companies to external', v_ext_comp_wf_id
            , v_next_task);
            v_create_child_records := 1;
        elsif ( gpm_row_type.master_wf_id = v_ext_comp_wf_id ) then
            v_create_child_records := 1;
        end if;

        if ( v_create_child_records = 1 ) then
            if ( v_detail_service_descrip is not null ) then
                update gom_process_master
                set
                    master_description = v_detail_service_descrip
                where
                        master_id = gpm_row_type.master_id
                    and current_revision = 1;

            end if;

            if ( v_pre_exist_vendor_det is not null ) then
                update gom_process_master
                set
                    master_notes = master_notes
                                   || '. '
                                   || v_pre_exist_vendor_det
                where
                        master_id = gpm_row_type.master_id
                    and current_revision = 1;

            end if;

            if ( v_exp_exist_vendor is not null ) then
                update gom_process_master
                set
                    master_notes = master_notes
                                   || '. '
                                   || v_exp_exist_vendor
                where
                        master_id = gpm_row_type.master_id
                    and current_revision = 1;

            end if;
			-- Entry for Page_id 5111
            gom_create_child_record(
                p_child_id         => gpm_row_type.master_id,
                p_child_revision   => gpm_row_type.revision,
                p_page_id          => '5111',
                p_child_char255_11 => v_vendor_id,
                p_child_char4000_2 => v_qual_decision_comment
                                      || '. '
                                      || v_program_info,
                p_child_num_2      =>
                               case
                                   when is_number(v_qual_decision) = 1 then
                                       v_qual_decision
                                   else
                                       null
                               end,
                p_child_num_16     => get_codelist_id(102565, v_type_of_q),
                p_child_num_13     => v_vendor_risk_score,
                p_child_num_15     => get_codelist_id(101234, v_qual_statement),
                p_child_char4000_4 => v_mgmt_plan_comment,
                p_child_date_1     => v_date_q_sent_vendor,
                p_child_date_2     => v_date_completed_q_from_ven,
                p_child_num_12     => get_codelist_id(101341, v_init_assess_result),
                p_child_num_17     => get_codelist_id(102537, v_assess_activity),
                p_child_num_21     => get_codelist_id(101235, v_assess_type),
                p_child_num_18     => get_codelist_id(102570, v_vendor_status)
            );
			-- entry for page id 5134
            gom_create_child_record(
                p_child_id        => gpm_row_type.master_id,
                p_child_revision  => gpm_row_type.revision,
                p_page_id         => '5134',
                p_child_num_1     =>
                               case
                                   when v_program_no_of_patient is not null then
                                       get_codelist_id(102626, v_program_no_of_patient)
                                   else
                                       null
                               end,
                p_child_char255_1 => split_n_get_comma_sep_codelist(v_vendor_services, k_qeops_vend_serv_delimiter),
                p_child_date_1    => v_exp_start_date
            );
			-- entry for page id 5121
            gom_create_child_record(
                p_child_id         => gpm_row_type.master_id,
                p_child_revision   => gpm_row_type.revision,
                p_page_id          => '5121',
                p_child_num_1      => get_codelist_id(101043, v_pva_decision),
                p_child_char4000_1 => v_pva_decision_comments
            );

        end if;

        log_info('GOM_LOAD_QEOPS_DM', 'Data Insert completed for Company: '
                                      || v_company_name
                                      || '. SAP_NO:'
                                      || v_sap_no);
        commit;
    exception
        when others then
            log_error('GOM_LOAD_QEOPS_DM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            rollback;
    end gom_load_qeops_dm;

    procedure gom_load_pv_oversight_dm
	/******************************************************************************************************************
	Purpose       : Loading PV Oversight data to a given COMPANION number
	Input         : 
	Change Log    : Sudarshan Hegde, 30-Aug-2022 Created Jira ID: HLP-2163
	******************************************************************************************************************/ (
        p_companion_no                in varchar2,
        p_forward_case_rpts           in varchar2,
        p_forward_ser_case_rpts       in number,
        p_forward_ser_case_rpts_type  in varchar2,
        p_forward_non_ser_case_rpts   in number,
        p_forward_non_ser_case_type   in varchar2,
        p_reg_rpts                    in varchar2,
        p_reg_rpts_days               in number,
        p_reg_rpts_type               in varchar2,
        p_reconciliation              in varchar2,
        p_lit_surveillance            in varchar2,
        p_lit_surveillance_days       in number,
        p_lit_surveillance_type       in varchar2,
        p_lit_surveillance_trans      in number,
        p_lit_surveillance_trans_type in varchar2,
        p_submission_agg_rpt          in varchar2,
        p_submission_agg_rpt_days     in number,
        p_submission_agg_rpt_type     in varchar2,
        p_notify_signi_sfty_issue     in varchar2,
        p_notify_urg_sfty_info_days   in number,
        p_notify_urg_sfty_info_type   in varchar2,
        p_submit_urg_sfty_info        in varchar2,
        p_submit_urg_sfty_info_days   in number,
        p_submit_urg_sfty_info_type   in varchar2,
        p_comm_local_auth             in varchar2,
        p_comm_local_auth_days        in number,
        p_comm_local_auth_type        in varchar2,
        p_sub_rmp_loc_auth            in varchar2,
        p_comm_sfty_signal            in varchar2,
        p_sub_final_study_rpt         in varchar2,
        p_sub_final_study_rpt_days    in number,
        p_sub_final_study_rpt_type    in varchar2,
        p_quality_system              in varchar2,
        p_quality_sys_anual_ret       in varchar2,
        p_quality_sys_src_verify      in varchar2
    ) as

        gpm_row_type           gom_process_master%rowtype := null;
        v_errorstring          varchar2(4000);
        v_agr_wf_id            integer;
        v_create_child_records number := 0;
        v_wf_name              varchar2(300) := '';
    begin
        log_info('GOM_LOAD_PV_OVERSIGHT_DM', p_companion_no
                                             || ' ; '
                                             || p_forward_case_rpts
                                             || ' ; '
                                             || p_forward_ser_case_rpts
                                             || ' ; '
                                             || p_forward_ser_case_rpts_type
                                             || ' ; '
                                             || p_forward_non_ser_case_rpts
                                             || ' ; '
                                             || p_forward_non_ser_case_type
                                             || ' ; '
                                             || p_reg_rpts
                                             || ' ; '
                                             || p_reg_rpts_days
                                             || ' ; '
                                             || p_reg_rpts_type
                                             || ' ; '
                                             || p_reconciliation
                                             || ' ; '
                                             || p_lit_surveillance
                                             || ' ; '
                                             || p_lit_surveillance_days
                                             || ' ; '
                                             || p_lit_surveillance_type
                                             || ' ; '
                                             || p_lit_surveillance_trans
                                             || ' ; '
                                             || p_lit_surveillance_trans_type
                                             || ' ; '
                                             || p_submission_agg_rpt
                                             || ' ; '
                                             || p_submission_agg_rpt_days
                                             || ' ; '
                                             || p_submission_agg_rpt_type
                                             || ' ; '
                                             || p_notify_signi_sfty_issue
                                             || ' ; '
                                             || p_notify_urg_sfty_info_days
                                             || ' ; '
                                             || p_notify_urg_sfty_info_type
                                             || ' ; '
                                             || p_submit_urg_sfty_info
                                             || ' ; '
                                             || p_submit_urg_sfty_info_days
                                             || ' ; '
                                             || p_submit_urg_sfty_info_type
                                             || ' ; '
                                             || p_comm_local_auth
                                             || ' ; '
                                             || p_comm_local_auth_days
                                             || ' ; '
                                             || p_comm_local_auth_type
                                             || ' ; '
                                             || p_sub_rmp_loc_auth
                                             || ' ; '
                                             || p_comm_sfty_signal
                                             || ' ; '
                                             || p_sub_final_study_rpt
                                             || ' ; '
                                             || p_sub_final_study_rpt_days
                                             || ' ; '
                                             || p_sub_final_study_rpt_type
                                             || ' ; '
                                             || p_quality_system
                                             || ' ; '
                                             || p_quality_sys_anual_ret
                                             || ' ; '
                                             || p_quality_sys_src_verify);

        begin
            v_wf_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'AGREEMENT_WORKFLOW');
            select
                wf_id
            into v_agr_wf_id
            from
                gom_wf
            where
                upper(wf_name) = upper(v_wf_name);

        exception
            when others then
                v_errorstring := 'Configuration missing. Could not find value for AGREEMENT_WORKFLOW under parameter ORG_WORKFLOWS. '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PV_OVERSIGHT_DM', v_errorstring);
                raise;
        end;

        begin
            select
                *
            into gpm_row_type
            from
                gom_process_master
            where
                    master_wf_id = v_agr_wf_id
                and source_system_ref = p_companion_no
                and current_revision = 1;

            v_create_child_records := 1;
        exception
            when others then
                v_errorstring := 'Master record does not exist for Workflow Id: '
                                 || v_agr_wf_id
                                 || ', COMPANION_NO:'
                                 || p_companion_no
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PV_OVERSIGHT_DM', v_errorstring);
                raise;
        end;

        if ( v_create_child_records = 1 ) then
			-- Entry for Page_id 5114
            gom_create_child_record(
                p_child_id         => gpm_row_type.master_id,
                p_child_revision   => gpm_row_type.revision,
                p_page_id          => '5114',
                p_child_num_1      =>
                               case
                                   when is_number(p_forward_case_rpts) = 1 then
                                       p_forward_case_rpts
                                   else
                                       null
                               end,
                p_child_num_2      =>
                               case
                                   when p_forward_ser_case_rpts = - 99999 then
                                       null
                                   else
                                       p_forward_ser_case_rpts
                               end,
                p_child_char255_2  => get_codelist_id(102452, p_forward_ser_case_rpts_type),
                p_child_num_3      =>
                               case
                                   when p_forward_non_ser_case_rpts = - 99999 then
                                       null
                                   else
                                       p_forward_non_ser_case_rpts
                               end,
                p_child_char255_3  => get_codelist_id(102452, p_forward_non_ser_case_type),
                p_child_num_4      =>
                               case
                                   when is_number(p_reg_rpts) = 1 then
                                       p_reg_rpts
                                   else
                                       null
                               end,
                p_child_num_5      =>
                               case
                                   when p_reg_rpts_days = - 99999 then
                                       null
                                   else
                                       p_reg_rpts_days
                               end,
                p_child_char255_5  => get_codelist_id(102452, p_reg_rpts_type),
                p_child_num_6      =>
                               case
                                   when is_number(p_reconciliation) = 1 then
                                       p_reconciliation
                                   else
                                       null
                               end,
                p_child_num_8      =>
                               case
                                   when is_number(p_lit_surveillance) = 1 then
                                       p_lit_surveillance
                                   else
                                       null
                               end,
                p_child_num_9      =>
                               case
                                   when p_lit_surveillance_days = - 99999 then
                                       null
                                   else
                                       p_lit_surveillance_days
                               end,
                p_child_char255_9  => get_codelist_id(102452, p_lit_surveillance_type),
                p_child_num_10     =>
                                case
                                    when p_lit_surveillance_trans = - 99999 then
                                        null
                                    else
                                        p_lit_surveillance_trans
                                end,
                p_child_char255_10 => get_codelist_id(102452, p_lit_surveillance_trans_type),
                p_child_num_11     =>
                                case
                                    when is_number(p_submission_agg_rpt) = 1 then
                                        p_submission_agg_rpt
                                    else
                                        null
                                end,
                p_child_num_12     =>
                                case
                                    when p_submission_agg_rpt_days = - 99999 then
                                        null
                                    else
                                        p_submission_agg_rpt_days
                                end,
                p_child_char255_12 => get_codelist_id(102452, p_submission_agg_rpt_type),
                p_child_num_13     =>
                                case
                                    when is_number(p_notify_signi_sfty_issue) = 1 then
                                        p_notify_signi_sfty_issue
                                    else
                                        null
                                end,
                p_child_num_14     =>
                                case
                                    when p_notify_urg_sfty_info_days = - 99999 then
                                        null
                                    else
                                        p_notify_urg_sfty_info_days
                                end,
                p_child_char255_14 => get_codelist_id(102452, p_notify_urg_sfty_info_type),
                p_child_num_20     =>
                                case
                                    when is_number(p_submit_urg_sfty_info) = 1 then
                                        p_submit_urg_sfty_info
                                    else
                                        null
                                end,
                p_child_num_21     =>
                                case
                                    when p_submit_urg_sfty_info_days = - 99999 then
                                        null
                                    else
                                        p_submit_urg_sfty_info_days
                                end,
                p_child_char255_21 => get_codelist_id(102452, p_submit_urg_sfty_info_type),
                p_child_num_15     =>
                                case
                                    when is_number(p_comm_local_auth) = 1 then
                                        p_comm_local_auth
                                    else
                                        null
                                end,
                p_child_num_16     =>
                                case
                                    when p_comm_local_auth_days = - 99999 then
                                        null
                                    else
                                        p_comm_local_auth_days
                                end,
                p_child_char255_16 => get_codelist_id(102452, p_comm_local_auth_type),
                p_child_num_22     =>
                                case
                                    when is_number(p_sub_rmp_loc_auth) = 1 then
                                        p_sub_rmp_loc_auth
                                    else
                                        null
                                end,
                p_child_num_23     =>
                                case
                                    when is_number(p_comm_sfty_signal) = 1 then
                                        p_comm_sfty_signal
                                    else
                                        null
                                end,
                p_child_num_24     =>
                                case
                                    when is_number(p_sub_final_study_rpt) = 1 then
                                        p_sub_final_study_rpt
                                    else
                                        null
                                end,
                p_child_num_25     =>
                                case
                                    when p_sub_final_study_rpt_days = - 99999 then
                                        null
                                    else
                                        p_sub_final_study_rpt_days
                                end,
                p_child_char255_25 => get_codelist_id(102452, p_sub_final_study_rpt_type),
                p_child_num_17     =>
                                case
                                    when is_number(p_quality_system) = 1 then
                                        p_quality_system
                                    else
                                        null
                                end,
                p_child_num_18     =>
                                case
                                    when is_number(p_quality_sys_anual_ret) = 1 then
                                        p_quality_sys_anual_ret
                                    else
                                        null
                                end,
                p_child_num_19     =>
                                case
                                    when is_number(p_quality_sys_src_verify) = 1 then
                                        p_quality_sys_src_verify
                                    else
                                        null
                                end
            );
        end if;

        log_info('GOM_LOAD_PV_OVERSIGHT_DM', 'Data Insert completed for COMPANION_NO: '
                                             || p_companion_no
                                             || '.');
        commit;
    exception
        when others then
            log_error('GOM_LOAD_PV_OVERSIGHT_DM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            rollback;
    end gom_load_pv_oversight_dm;

    procedure gom_load_pva_tracker_dm 
	/******************************************************************************************************************
	Purpose       : Loading PVA TRACKER data to a given AGREEMENT number
	Input         : 
	Change Log    : Sudarshan Hegde, 12-OCT-2022 Created Jira ID: HLP-2211
	******************************************************************************************************************/ (
        p_agreement_number      in varchar2,
        p_master_type           in varchar2,
        p_role_group            in varchar2,
        p_comments              in varchar2,
        p_product_name          in varchar2,
        p_territories           in varchar2,
        p_business_relation     in varchar2,
        p_old_pva_repo          in varchar2,
        p_version               in varchar2,
        p_old_pva_repo_comments in varchar2,
        p_pva_temp_version      in varchar2,
        p_sp_requirement        in varchar2,
        p_unlic_comments        in varchar2,
        p_outlic_comments       in varchar2
    ) as

        gpm_row_type           gom_process_master%rowtype := null;
        gpm_master_row_type    gom_process_master%rowtype := null;
        v_errorstring          varchar2(4000);
        v_agr_wf_id            integer;
        v_create_child_records number := 0;
        v_wf_name              varchar2(300) := '';
        l_pv_clause_wf_id      integer;
        wf_pv_clause_name      varchar2(300) := '';
        v_termination_wf_id    number := 2028;
        v_master_type_id       number := 0;
        v_role_group           number := 0;
        wf_ext_name            varchar2(300) := '';
        v_ext_comp_wf_id       integer;
        v_parent_master_count  integer := 0;
        v_product_id           number := null;
        v_territory_id         number := null;
        v_business_relation    number := 0;
        v_master_notes         varchar2(4000);
        v_comments             varchar2(4000);
        v_version              number := null;
    begin
        log_info('GOM_LOAD_PVA_TRACKER_DM:', p_agreement_number
                                             || ' ; '
                                             || p_master_type
                                             || ' ; '
                                             || p_role_group
                                             || ' ; '
                                             || p_comments
                                             || ' ; '
                                             || p_product_name
                                             || ' ; '
                                             || p_territories
                                             || ' ; '
                                             || p_business_relation
                                             || ' ; '
                                             || p_old_pva_repo
                                             || ' ; '
                                             || p_version
                                             || ' ; '
                                             || p_old_pva_repo_comments
                                             || ' ; '
                                             || p_pva_temp_version
                                             || ' ; '
                                             || p_sp_requirement
                                             || ' ; '
                                             || p_unlic_comments
                                             || ' ; '
                                             || p_outlic_comments
                                             || ' ; ');

        begin
            v_wf_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'AGREEMENT_WORKFLOW');
            select
                wf_id
            into v_agr_wf_id
            from
                gom_wf
            where
                upper(wf_name) = upper(v_wf_name);

        exception
            when others then
                v_errorstring := 'Configuration missing. Could not find value for AGREEMENT_WORKFLOW under parameter ORG_WORKFLOWS. '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
                raise;
        end;

        begin
            wf_pv_clause_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'PV_CLAUSE_WORKFLOW');
            select
                wf_id
            into l_pv_clause_wf_id
            from
                gom_wf
            where
                upper(wf_name) = upper(wf_pv_clause_name);

        exception
            when others then
                v_errorstring := 'Configuration missing. Could not find value for PV_CLAUSE_WORKFLOW under parameter ORG_WORKFLOWS. '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
                raise;
        end;

        begin
            wf_ext_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'EXTERNAL_WORKFLOW');
            select
                wf_id
            into v_ext_comp_wf_id
            from
                gom_wf
            where
                upper(wf_name) = upper(wf_ext_name);

        exception
            when others then
                v_errorstring := 'Configuration missing. Could not find value for EXTERNAL_WORKFLOW under parameter ORG_WORKFLOWS. '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
                return;
        end;

        begin
            select
                *
            into gpm_row_type
            from
                gom_process_master
            where
                master_wf_id in ( v_agr_wf_id, l_pv_clause_wf_id, v_termination_wf_id )
                and source_system_ref = p_agreement_number
                and current_revision = 1;

            v_create_child_records := 1;
        exception
            when no_data_found then
                v_errorstring := 'No Agreement record found for, AGREEMENT_NUMBER:'
                                 || p_agreement_number
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
                return;
            when others then
                v_errorstring := 'Error occured while fetching agreement record , AGREEMENT_NUMBER:'
                                 || p_agreement_number
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
                raise;
        end;

        begin
            if ( gpm_row_type.master_parent_id is not null ) then
                select
                    count(*)
                into v_parent_master_count
                from
                    gom_process_master
                where
                        master_id = gpm_row_type.master_parent_id
                    and master_wf_id = v_ext_comp_wf_id
                    and current_revision = 1;

                if v_parent_master_count > 0 then
                    select
                        *
                    into gpm_master_row_type
                    from
                        gom_process_master
                    where
                            master_id = gpm_row_type.master_parent_id
                        and master_wf_id = v_ext_comp_wf_id
                        and current_revision = 1;

                else
                    log_info('GOM_LOAD_PVA_TRACKER_DM', 'MASTER_PARENT_ID do not exists for : '
                                                        || gpm_row_type.master_parent_id
                                                        || '. AGREEMENT_NUMBER:'
                                                        || p_agreement_number);
                end if;

            else
                raise no_data_found;
            end if;
        exception
            when no_data_found then
                v_errorstring := 'Parent Master record do not exists for : AGREEMENT_NUMBER:'
                                 || p_agreement_number
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
            when others then
                v_errorstring := 'Error occured while fetching PARENT Master record: '
                                 || v_agr_wf_id
                                 || ', AGREEMENT_NUMBER:'
                                 || p_agreement_number
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
        end;

        v_master_type_id := get_wf_codelist_id(10, p_master_type, gpm_row_type.master_wf_id);
        v_role_group := get_codelist_id(95, p_role_group);
        log_error('GOM_LOAD_PVA_TRACKER_DM', 'V_ROLE_GROUP:' || v_role_group);
        v_business_relation := get_codelist_id(210, p_business_relation);
        v_version :=
            case
                when is_number(p_version) = 1 then
                    p_version
                else
                    null
            end;
        if ( p_old_pva_repo != 'null' ) then
            v_master_notes := 'Old PVA# Repository:<'
                              || p_old_pva_repo
                              || '>. ';
        end if;

        if ( p_old_pva_repo_comments != 'null' ) then
            v_master_notes := v_master_notes
                              || chr(13)
                              || chr(10)
                              || p_old_pva_repo_comments
                              || '. ';
        end if;

        if ( p_pva_temp_version != 'null' ) then
            v_master_notes := v_master_notes
                              || chr(13)
                              || chr(10)
                              || 'PVA Template Version:<'
                              || p_pva_temp_version
                              || '>. ';
        end if;

        if ( p_sp_requirement != 'null' ) then
            v_master_notes := v_master_notes
                              || chr(13)
                              || chr(10)
                              || 'Special Requirements:<'
                              || p_sp_requirement
                              || '>. ';
        end if;

        if ( p_unlic_comments != 'null' ) then
            v_master_notes := v_master_notes
                              || chr(13)
                              || chr(10)
                              || 'Comment (Inlicensed):<'
                              || p_unlic_comments
                              || '>. ';
        end if;

        if ( p_outlic_comments != 'null' ) then
            v_master_notes := v_master_notes
                              || chr(13)
                              || chr(10)
                              || 'Comment (Outlicensed):<'
                              || p_outlic_comments
                              || '>. ';
        end if;

        if ( p_comments = null
        or p_comments = 'null' ) then
            v_comments := null;
        else
            v_comments := p_comments;
        end if;

        begin
			--Update Agreement master records
            update_gom_process_master(gpm_row_type.master_id, v_master_type_id, v_comments, v_master_notes);
        exception
            when others then
                v_errorstring := 'Error occured while Updating GPM master AGREEMENT record: AGREEMENT_NUMBER:'
                                 || p_agreement_number
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
        end;

        begin
			-- Update the agreement parent master record
            update_gom_process_master(gpm_master_row_type.master_id, v_master_type_id, null);
        exception
            when others then
                v_errorstring := 'Error occured while Updating AGREEMENT parent master record record: AGREEMENT_NUMBER:'
                                 || p_agreement_number
                                 || ', ORGENTITIES_ID:'
                                 || gpm_master_row_type.master_id
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
        end;

        begin
			-- Update the agreement record
            update_gom_agreements(gpm_row_type.master_id, v_role_group, v_business_relation, v_version);
        exception
            when others then
                v_errorstring := 'Error occured while Updating GPM master AGREEMENT record: AGREEMENT_NUMBER:'
                                 || p_agreement_number
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
        end;

        begin
			-- Update the ORGENTITIES record
            update_gom_orgentities(gpm_master_row_type.master_id, v_role_group);
        exception
            when others then
                v_errorstring := 'Error occured while Updating AGREEMENT parent master record in ORGENTITIES: AGREEMENT_NUMBER:'
                                 || p_agreement_number
                                 || ', ORGENTITIES_ID:'
                                 || gpm_master_row_type.master_id
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
        end;

        begin
			-- Update the GOM_PROCESS_MASTER_X_PRODUCT record
            log_info('GOM_LOAD_PVA_TRACKER_DM', 'P_PRODUCT_NAME:' || p_product_name);
            if ( p_product_name != 'null' ) then
                for prod_name in (
                    select
                        trim(regexp_substr(
                            replace(p_product_name,
                                    chr(10),
                                    ''),
                            '[^;]+',
                            1,
                            level
                        )) value
                    from
                        dual
                    connect by
                        regexp_substr(
                            replace(p_product_name,
                                    chr(10),
                                    ''),
                            '[^;]+',
                            1,
                            level
                        ) is not null
                ) loop
                    v_product_id := get_product_id(prod_name.value);
                    log_info('GOM_LOAD_PVA_TRACKER_DM', 'Product Name:'
                                                        || prod_name.value
                                                        || '. ProductId:'
                                                        || v_product_id);
                    begin
                        gom_process_master_x_product_add(v_product_id, gpm_row_type.master_id);
                    exception
                        when others then
                            v_errorstring := 'Error occured while Updating GOM_PROCESS_MASTER_X_PRODUCT_ADD: AGREEMENT_NUMBER:'
                                             || p_agreement_number
                                             || ', Product Name:'
                                             || prod_name.value
                                             || ',Product Id: '
                                             || v_product_id
                                             || '.AGREEMENT MASTER ID:'
                                             || gpm_row_type.master_id
                                             || '.'
                                             || sqlerrm
                                             || chr(13)
                                             || chr(10)
                                             || dbms_utility.format_error_backtrace();

                            log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
                    end;

                    begin
                        gom_process_master_x_product_add(v_product_id, gpm_master_row_type.master_id);
                    exception
                        when others then
                            v_errorstring := 'Error occured while Updating GOM_PROCESS_MASTER_X_PRODUCT_ADD: AGREEMENT_NUMBER:'
                                             || p_agreement_number
                                             || ', Product Name:'
                                             || prod_name.value
                                             || ',Product Id: '
                                             || v_product_id
                                             || '.ORGENTITIES MASTER ID:'
                                             || gpm_master_row_type.master_id
                                             || '.'
                                             || sqlerrm
                                             || chr(13)
                                             || chr(10)
                                             || dbms_utility.format_error_backtrace();

                            log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
                    end;

                end loop;

            end if;

        exception
            when others then
                v_errorstring := 'Error occured while Updating GOM_PROCESS_MASTER_X_PRODUCT_ADD: AGREEMENT_NUMBER:'
                                 || p_agreement_number
                                 || ', MASTER ORGENTITIES_ID:'
                                 || gpm_master_row_type.master_id
                                 || ',AGREEMENT MASTER ID:'
                                 || gpm_row_type.master_id
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
        end;

        begin
			-- Update the GOM_PROCESS_MASTER_X_TERRITORY record
            if ( p_territories != 'null' ) then
                log_info('GOM_LOAD_PVA_TRACKER_DM', 'P_TERRITORIES:' || p_territories);
                for territory in (
                    select
                        trim(regexp_substr(
                            replace(p_territories,
                                    chr(10),
                                    ''),
                            '[^;]+',
                            1,
                            level
                        )) value
                    from
                        dual
                    connect by
                        regexp_substr(
                            replace(p_territories,
                                    chr(10),
                                    ''),
                            '[^;]+',
                            1,
                            level
                        ) is not null
                ) loop
                    v_territory_id := get_territory_id(territory.value);
                    log_info('GOM_LOAD_PVA_TRACKER_DM', 'TERRITORY Name:'
                                                        || territory.value
                                                        || '. TERRITORY ID:'
                                                        || v_territory_id);
                    begin
                        gom_process_master_x_territory_add(v_territory_id, gpm_row_type.master_id);
                    exception
                        when others then
                            v_errorstring := 'Error occured while Updating GOM_PROCESS_MASTER_X_TERRITORY_ADD: AGREEMENT_NUMBER:'
                                             || p_agreement_number
                                             || ', TERRITORY Name:'
                                             || territory.value
                                             || ',TERRITORY Id: '
                                             || v_territory_id
                                             || '.AGREEMENT MASTER ID:'
                                             || gpm_row_type.master_id
                                             || '.'
                                             || sqlerrm
                                             || chr(13)
                                             || chr(10)
                                             || dbms_utility.format_error_backtrace();

                            log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
                    end;

                    begin
                        gom_process_master_x_territory_add(v_territory_id, gpm_master_row_type.master_id);
                    exception
                        when others then
                            v_errorstring := 'Error occured while Updating GOM_PROCESS_MASTER_X_TERRITORY_ADD: AGREEMENT_NUMBER:'
                                             || p_agreement_number
                                             || ', TERRITORY Name:'
                                             || territory.value
                                             || ',TERRITORY Id: '
                                             || v_territory_id
                                             || '.AGREEMENT MASTER ID:'
                                             || gpm_master_row_type.master_id
                                             || '.'
                                             || sqlerrm
                                             || chr(13)
                                             || chr(10)
                                             || dbms_utility.format_error_backtrace();

                            log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
                    end;

                end loop;

            end if;
        exception
            when others then
                v_errorstring := 'Error occured while Updating GOM_PROCESS_MASTER_X_TERRITORY_ADD: AGREEMENT_NUMBER:'
                                 || p_agreement_number
                                 || ', MASTER ORGENTITIES_ID:'
                                 || gpm_master_row_type.master_id
                                 || ',AGREEMENT MASTER ID:'
                                 || gpm_row_type.master_id
                                 || '.'
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                log_error('GOM_LOAD_PVA_TRACKER_DM', v_errorstring);
        end;

        log_info('GOM_LOAD_PVA_TRACKER_DM', 'Data Insert completed for AGREEMENT_NUMBER: '
                                            || p_agreement_number
                                            || '.');
        commit;
    exception
        when others then
            rollback;
            log_error('GOM_LOAD_PVA_TRACKER_DM',
                      'Unhandled exception: for AGREEMENT_NUMBER: '
                      || p_agreement_number
                      || '.'
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

    end gom_load_pva_tracker_dm;

    procedure gom_load_recon_schedule_dm (
        p_recon_title           in varchar2,
        p_respon_org            in varchar2,
        p_respon_person         in varchar2,
        p_recon_freq            in varchar2,
        p_recon_partner_name    in varchar2,
        p_recon_partner_email   in varchar2,
        p_country               in varchar2,
        p_recon_partner_pva_no  in varchar2,
        p_recon_respon          in varchar2,
        p_comments              in varchar2,
        p_recon_int_grp_mailbox in varchar2
    ) as

        v_recon_type       varchar2(100) := 'Reconciliation Schedule';
        v_recon_period     number := null;
        v_wf_id            number := 2047;
        v_organisation     varchar2(1000) := 'CSL Behring';
        v_orgentity_id     number := null;
        v_respon_org_id    number := null;
        v_user_id          varchar2(300) := null;
        v_master_id        number;
        v_agr_count        number := 0;
        v_agr_master_id    number;
        v_agr_revision     number;
        v_pvc_count        number := 0;
        v_pvc_master_id    number;
        v_pvc_revision     number;
        v_int_count        number := 0;
        v_int_master_id    number;
        v_int_revision     number;
        v_recon_partner_id number := null;
        v_territory_id     number := null;
        v_recon_respon_id  number := null;
    begin
        begin
            v_user_id := get_user_id(p_respon_person);
            v_recon_period := get_codelist_id(100911, p_recon_freq);
            v_orgentity_id := get_orgentity_id(v_organisation);
            v_respon_org_id := get_orgentity_id(p_respon_org);
            v_recon_partner_id := get_orgentity_id(p_recon_partner_name);
            v_territory_id := get_territory_id(p_country);
            v_recon_respon_id := get_codelist_id(101345, p_recon_respon);
            gom_create_new_record(
                p_parent_id      => null,
                p_wf_coreprocess => 2,
                p_org_dest_id    => null, --l_destination_master_id,   
                p_orgentity_id   => v_orgentity_id,
                p_territory_id   => v_territory_id,
                p_product_id     => null,
                p_title          =>
                         case
                             when p_recon_title = 'NULL' then
                                 null
                             else
                                 p_recon_title
                         end,
                p_master_url     => null,
                p_wf_id          => v_wf_id,
                p_description    => null,
                p_type           => null,--AGR_REC.PVASUBTYPE, -- Needs to update
                p_comments       => null,
                p_new_record     => v_master_id,
                p_schedule       => 1,
                p_contents       => null,
                p_wf_task_id     => null,
                p_source_id      => null,
                p_source_notes   => p_comments
            );

            if ( p_recon_partner_pva_no != 'null' ) then
                select
                    count(*)
                into v_agr_count
                from
                    gom_process_master gpm
                where
                        gpm.master_wf_id = 1221
                    and gpm.source_system_ref = p_recon_partner_pva_no
                    and current_revision = 1;

                if ( v_agr_count > 0 ) then
                    select
                        gpm.master_id,
                        gpm.revision
                    into
                        v_agr_master_id,
                        v_agr_revision
                    from
                        gom_process_master gpm
                    where
                            gpm.master_wf_id = 1221
                        and gpm.source_system_ref = p_recon_partner_pva_no
                        and current_revision = 1;

                    master.link_record(
                        p_master_id        => v_agr_master_id,
                        p_revision         => v_agr_revision,
                        p_linked_master_id => v_master_id,
                        p_link_type_id     => 4,
                        p_reason           => 'Reconciliation Schedule link'
                    );

                    update gom_process_master
                    set
                        master_parent_id = v_agr_master_id
                    where
                        master_id = v_master_id;

                else
                    select
                        count(*)
                    into v_pvc_count
                    from
                        gom_process_master gpm
                    where
                            gpm.master_wf_id = 2127
                        and gpm.source_system_ref = p_recon_partner_pva_no
                        and current_revision = 1;

                    if ( v_pvc_count > 0 ) then
                        select
                            gpm.master_id,
                            gpm.revision
                        into
                            v_pvc_master_id,
                            v_pvc_revision
                        from
                            gom_process_master gpm
                        where
                                gpm.master_wf_id = 2127
                            and gpm.source_system_ref = p_recon_partner_pva_no
                            and current_revision = 1;

                        master.link_record(
                            p_master_id        => v_pvc_master_id,
                            p_revision         => v_pvc_revision,
                            p_linked_master_id => v_master_id,
                            p_link_type_id     => 4,
                            p_reason           => 'Reconciliation Schedule link'
                        );

                        update gom_process_master
                        set
                            master_parent_id = v_pvc_master_id
                        where
                            master_id = v_master_id;

                    end if;

                end if;

            else
                select
                    count(*)
                into v_int_count
                from
                    gom_process_master gpm
                where
                        gpm.master_wf_id = 83
                    and gpm.master_title = p_recon_title
                    and current_revision = 1;

                if ( v_int_count > 0 ) then
                    select
                        gpm.master_id,
                        gpm.revision
                    into
                        v_int_master_id,
                        v_int_revision
                    from
                        gom_process_master gpm
                    where
                            gpm.master_wf_id = 83
                        and gpm.master_title = p_recon_title
                        and current_revision = 1;

                    master.link_record(
                        p_master_id        => v_int_master_id,
                        p_revision         => v_int_revision,
                        p_linked_master_id => v_master_id,
                        p_link_type_id     => 4,
                        p_reason           => 'Reconciliation Schedule link'
                    );

                    update gom_process_master
                    set
                        master_parent_id = v_int_master_id
                    where
                        master_id = v_master_id;

                end if;

            end if;

            gom_create_child_record(
                p_child_id         => v_master_id,
                p_child_revision   => 1,
                p_page_id          => '5110',
                p_child_num_1      => v_recon_respon_id,
                p_child_num_4      => v_recon_period,
                p_child_char255_2  =>
                                   case
                                       when v_user_id is not null then
                                           v_user_id
                                       else
                                           null
                                   end,
                p_child_num_2      => v_recon_partner_id,
                p_child_num_3      => v_respon_org_id,
                p_child_char255_1  =>
                                   case
                                       when p_recon_partner_email = 'null' then
                                           null
                                       else
                                           p_recon_partner_email
                                   end,
                p_child_char4000_1 =>
                                    case
                                        when p_comments = 'null' then
                                            null
                                        else
                                            p_comments
                                    end,
                p_child_char255_3  =>
                                   case
                                       when p_recon_int_grp_mailbox = 'null' then
                                           null
                                       else
                                           p_recon_int_grp_mailbox
                                   end
            );

            log_info('GOM_LOAD_RECON_SCHEDULE_DM', 'Data Insert completed for Reconciliation Schedule with PVA number: '
                                                   || p_recon_partner_pva_no
                                                   || '. For with Master Id:'
                                                   || v_master_id);
            commit;
        exception
            when others then
                rollback;
                log_error('GOM_LOAD_RECON_SCHEDULE_DM',
                          'Unhandled exception: for Reconciliation Schedule with PVA number: '
                          || p_recon_partner_pva_no
                          || '.'
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

        end;
    end gom_load_recon_schedule_dm;

end;
/

