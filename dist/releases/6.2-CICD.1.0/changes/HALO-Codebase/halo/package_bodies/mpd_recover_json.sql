-- liquibase formatted sql
-- changeset HALO:1764246382472 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\mpd_recover_json.sql
-- sqlcl_snapshot src/database/halo/package_bodies/mpd_recover_json.sql:null:d27a760a6bf7a60c96d03bc0bcf58f41b566d053:create

create or replace package body halo.mpd_recover_json as
/******************************************************************************
   NAME:       MPD_RECOVER_JSON
   PURPOSE:    Import of Products + Entities in JSON format
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.31       2023/11/14  lomaxd     5. Synchronized updated constants with new MPD_PI_SP. 
   1.3        2023/09/14  lomaxd     4. Fixed for compatibility with new Halo 5 changes to MPD_IMPORT.
   1.2        2023/07/03  lomaxd     3. Added functionality to be able to restore/reprocess/reload Organisations and their original codes.
   1.1        2023/04/17  lomaxd     2. Updated to compile against Halo 4.2.1.
   1.0        2022/10/03  lomaxd     1. Created this package cloned from MPD_IMPORT_JSON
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

-- *************************************************** HELPER FUNCTIONS ***************************************************

   
-- *************************************************** MAIN CODE TO IMPORT ENTITIES + PRODUCTS  ***************************************************

    function build_msg_results_ack (
        p_msg_pk           in number,
        p_entity_type_code in varchar2
    ) return clob is
        v_count number;
        v_ack   clob;
    begin

      -- See if there are any results
        select
            count(1)
        into v_count
        from
            mpd_message_result m
        where
                m.mpd_message_id = p_msg_pk
            and m.entity_type_code = p_entity_type_code;

      -- Build Acknowledgement
        if v_count > 0 then
            select
                json_object(
                    'RESULTS' value json_arrayagg(
                        json_object(
                            'SENDER_LOCAL_CODE' value m.sender_local_code,
                            'OPERATION_RESULT_STATUS' value m.result_status,
                            'OPERATION_RESULT_CODE' value m.result_code,
                            'OPERATION_RESULT_TEXT' value m.result_text,
                            'HALO_CODE' value
                                case m.result_status
                                    when k_result_status_fail then
                                        m.halo_code_in
                                    else
                                        m.halo_code_out
                                end
                     --'BAD_FIELD' VALUE M.BAD_FIELD,
                     --'BAD_VALUE' VALUE M.BAD_VALUE
                        returning clob)
                    format json returning clob)
                format json returning clob)
            into v_ack
            from
                mpd_message_result m
            where
                    m.mpd_message_id = p_msg_pk
                and m.entity_type_code = p_entity_type_code;

        end if;

        return v_ack;
    end build_msg_results_ack;

    function build_msg_ack (
        p_msg_pk in number
    ) return clob is

        v_ack_org    clob;
        v_ack_src    clob;
        v_ack_adm    clob;
        v_ack_phf    clob;
        v_ack_atc    clob;
        v_ack_mfl    clob;
        v_ack_sub    clob;
        v_ack_mps    clob;
        v_ack_dev    clob;
        v_ack_sps    clob;
        v_ack_pis    clob;
        v_ack_sig    clob;
        v_ack_mpg    clob;
        v_ack_lic    clob;
        v_ack_mp_lic clob;
        v_ack_mp_grp clob;
        v_ack        clob;
    begin
   
      -- Build ack results per Entity
        v_ack_org := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_organisation
        );
        v_ack_src := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_source
        );
        v_ack_adm := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_admin_route
        );
        v_ack_phf := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_pharm_form
        );
        v_ack_atc := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_atc
        );
        v_ack_mfl := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_mfl
        );
        v_ack_sub := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_substance
        );
        v_ack_mps := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_product
        );
        v_ack_dev := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_device
        );
        v_ack_sps := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_internal_sp
        );
        v_ack_pis := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_internal_pi
        );
        v_ack_sig := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_sci_ing_grp
        );
        v_ack_mpg := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_mp_grp
        );
        v_ack_lic := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_license
        );
        v_ack_mp_lic := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_link_mp_license
        );
        v_ack_mp_grp := build_msg_results_ack(
            p_msg_pk           => p_msg_pk,
            p_entity_type_code => k_entity_type_link_mp_grp
        );

      -- Build Acknowledgement message
        select
            json_object(
                'HALO_message' value
                    json_object(
                        'MPD_entities' value
                            json_object(
                                'ORGANISATIONS' value nvl(v_ack_org, '[ ]')
                            format json,
                                        'SOURCES' value nvl(v_ack_src, '[ ]')
                            format json,
                                        'ADMIN_ROUTES' value nvl(v_ack_adm, '[ ]')
                            format json,
                                        'PHARM_FORMS' value nvl(v_ack_phf, '[ ]')
                            format json,
                                        'ATCS' value nvl(v_ack_atc, '[ ]')
                            format json,
                                        'MFLS' value nvl(v_ack_mfl, '[ ]')
                            format json,
                                        'SUBSTANCES' value nvl(v_ack_sub, '[ ]')
                            format json,
                                        'MPS' value nvl(v_ack_mps, '[ ]')
                            format json,
                                        'DEVICES' value nvl(v_ack_dev, '[ ]')
                            format json,
                                        'SPS' value nvl(v_ack_sps, '[ ]')
                            format json,
                                        'PIS' value nvl(v_ack_pis, '[ ]')
                            format json,
                                        'SCI_ING_GROUPS' value nvl(v_ack_sig, '[ ]')
                            format json,
                                        'MP_GROUPS' value nvl(v_ack_mpg, '[ ]')
                            format json,
                                        'LICENSE' value nvl(v_ack_lic, '[ ]')
                            format json,
                                        'LINK_MP_LICENSE' value nvl(v_ack_mp_lic, '[ ]')
                            format json,   -- Links
                                        'LINK_GRP_MP' value nvl(v_ack_mp_grp, '[ ]')
                            format json    -- Links
                             returning clob)
                        format json
                    returning clob)
                format json
            returning clob)
        into v_ack
        from
            mpd_message m
        where
            mpd_message_id = p_msg_pk;

        return v_ack;
    end build_msg_ack;

    procedure write_msg_result (
        p_msg_pk            in number,
        p_entity_type_code  in varchar2,
        p_operation_type    in number,
        p_sender_local_code in varchar2,
        p_halo_code_in      in varchar2,
        p_halo_code_out     in varchar2,
        p_result_status     in varchar2,
        p_result_code       in varchar2,
        p_result_text       in varchar2,
        p_bad_field         in varchar2,
        p_bad_value         in varchar2
    ) is
        pragma autonomous_transaction;
    begin
        insert /*+ NOPARALLEL NO_CPU_COSTING NO_STATEMENT_QUEUING */ into mpd_message_result tgt (
            mpd_message_result_id,
            mpd_message_id,
            entity_type_code,
            operation_type,
            sender_local_code,
            halo_code_in,
            halo_code_out,
            result_status,
            result_code,
            result_text,
            result_timestamp,
            bad_field,
            bad_value
        ) values ( seq_mpd_message_result_pk.nextval,        -- MPD_MESSAGE_RESULT_ID,
                   p_msg_pk,                                 -- MPD_MESSAGE_ID,
                   upper(trim(p_entity_type_code)),          -- ENTITY_TYPE_CODE,
                   p_operation_type,                         -- OPERATION_TYPE
                   trim(p_sender_local_code),                -- SENDER_LOCAL_CODE,
                   upper(trim(p_halo_code_in)),              -- HALO_CODE_IN,
                   upper(trim(p_halo_code_out)),             -- HALO_CODE_OUT,
                   trim(p_result_status),                    -- RESULT_STATUS,
                   trim(p_result_code),                      -- RESULT_CODE,
                   trim(p_result_text),                      -- RESULT_TEXT,
                   current_timestamp,                        -- RESULT_TIMESTAMP
                   trim(p_bad_field),                        -- BAD_FIELD,
                   trim(p_bad_value)                         -- BAD_VALUE
                    );

        commit;
    exception
        when others then
         -- Log Unexpected error
            log_error('WRITE_MSG_RESULT',
                      'Unexpected error in WRITE_MSG_RESULT, SQLCODE='
                      || sqlcode
                      || ', SQLERRM='
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end;

    procedure log_msg_result (
        p_msg_pk            in number,
        p_entity_type_code  in varchar2,
        p_operation_type    in number,
        p_sender_local_code in varchar2,
        p_halo_code_in      in varchar2,
        p_halo_code_out     in varchar2,
        p_result_status     in varchar2,
        p_result_code       in varchar2,
        p_result_text       in varchar2,
        p_bad_field         in varchar2,
        p_bad_value         in varchar2
    ) is
        v_err_msg varchar2(4000 char);
    begin
      -- Write to table
        write_msg_result(
            p_msg_pk            => p_msg_pk,
            p_entity_type_code  => p_entity_type_code,
            p_operation_type    => p_operation_type,
            p_sender_local_code => p_sender_local_code,
            p_halo_code_in      => p_halo_code_in,
            p_halo_code_out     => p_halo_code_out,
            p_result_status     => p_result_status,
            p_result_code       => p_result_code,
            p_result_text       => p_result_text,
            p_bad_field         => p_bad_field,
            p_bad_value         => p_bad_value
        );

        case p_result_status
            when k_result_status_pass then
                v_err_msg := 'MPD Operation successful ('
                             || p_result_status
                             || '): p_Entity_Type_Code='
                             || p_entity_type_code
                             || ', p_Operation_Type='
                             || to_char(p_operation_type)
                             || ', p_Sender_Local_Code='
                             || p_sender_local_code
                             || ', p_HALO_CODE_In='
                             || p_halo_code_in
                             || ', p_HALO_CODE_Out='
                             || p_halo_code_out
                             || ', p_Result_Code='
                             || to_char(p_result_code)
                             || ', p_Result_Text='
                             || p_result_text;

                log_debug('LOG_MSG_RESULT', v_err_msg);
            when k_result_status_warn then
                v_err_msg := 'MPD Operation warning Business Rule violation ('
                             || p_result_status
                             || '): p_Entity_Type_Code='
                             || p_entity_type_code
                             || ', p_Operation_Type='
                             || to_char(p_operation_type)
                             || ', p_Sender_Local_Code='
                             || p_sender_local_code
                             || ', p_HALO_CODE_In='
                             || p_halo_code_in
                             || ', p_HALO_CODE_Out='
                             || p_halo_code_out
                             || ', p_Result_Code='
                             || to_char(p_result_code)
                             || ', p_Result_Text='
                             || p_result_text;

                log_warn('LOG_MSG_RESULT', v_err_msg);
            when k_result_status_fail then
                v_err_msg := 'MPD Operation failure Business Rule violation ('
                             || p_result_status
                             || '): p_Entity_Type_Code='
                             || p_entity_type_code
                             || ', p_Operation_Type='
                             || to_char(p_operation_type)
                             || ', p_Sender_Local_Code='
                             || p_sender_local_code
                             || ', p_HALO_CODE_In='
                             || p_halo_code_in
                             || ', p_HALO_CODE_Out='
                             || p_halo_code_out
                             || ', p_Result_Code='
                             || to_char(p_result_code)
                             || ', p_Result_Text='
                             || p_result_text;

                log_error('LOG_MSG_RESULT', v_err_msg);

            -- Throw exception to stop processing
                raise_application_error(k_ex_business_rule_violation, v_err_msg);
            when k_result_status_error then
                v_err_msg := 'MPD Operation Unexpeced Error: p_Entity_Type_Code='
                             || p_entity_type_code
                             || ', p_Operation_Type='
                             || to_char(p_operation_type)
                             || ', p_Sender_Local_Code='
                             || p_sender_local_code
                             || ', p_HALO_CODE_In='
                             || p_halo_code_in
                             || ', p_HALO_CODE_Out='
                             || p_halo_code_out
                             || ', p_Result_Code='
                             || to_char(p_result_code)
                             || ', p_Result_Text='
                             || p_result_text;

                log_error('LOG_MSG_RESULT', v_err_msg);

            -- Caller with raise exception already thrown
            --RAISE;  -- Can't raise here
            else
                log_error('LOG_MSG_RESULT', 'Unexpected Result Status=' || p_result_status);
        end case;

      -- Raise any exception
    end log_msg_result;

    procedure import_organisation (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_master_id         gom_orgentities.orgentities_id%type;
        v_revision          gom_orgentities.revision%type;
      --v_prev_revision           GOM_ORGENTITIES.REVISION%TYPE;
        v_parent_org_id     number;
        v_halo_code         gom_orgentities.e2b_identifier%type;
        v_org_type_id       gom_orgentities.orgentities_type%type;
        v_created_date      timestamp := current_timestamp;
      --v_created_by              VARCHAR2(60 CHAR) := 'CURRENT_USER TO DO';
        v_nullified_date    timestamp;
        v_nullified_by      varchar2(60 char);
        v_operation_type    number;
        v_sender_local_code varchar2(60 char);
    begin
        log_debug('IMPORT_ORGANISATION', 'BEGIN');
        for c_rec in (
            select
                j.seq_num1                       seq_num1,
                j.operation_type                 operation_type,
                upper(trim(j.halo_code))         halo_code,
                upper(trim(j.halo_code_parent))  halo_code_parent,
                upper(trim(j.organisation_type)) organisation_type,
                trim(j.routing_id)               routing_id,
                trim(j.organisation_name)        organisation_name,
                trim(j.department)               department,
                trim(j.title)                    title,
                trim(j.givenname)                givenname,
                trim(j.middlename)               middlename,
                trim(j.familyname)               familyname,
                trim(j.streetaddress)            streetaddress,
                trim(j.city)                     city,
                trim(j.state)                    state,
                trim(j.postcode)                 postcode,
                trim(j.countrycode)              countrycode,
                trim(j.tel)                      tel,
                trim(j.telextension)             telextension,
                trim(j.telcountrycode)           telcountrycode,
                trim(j.fax)                      fax,
                trim(j.faxextension)             faxextension,
                trim(j.faxcountrycode)           faxcountrycode,
                trim(j.emailaddress)             emailaddress,
                trim(j.comment_org)              comment_org,
                trim(j.sender_local_code)        sender_local_code
            from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities.ORGANISATION[*]'
                        columns (
                            seq_num1 for ordinality,
                            operation_type number path '$.OPERATION_TYPE',
                            halo_code varchar2 path '$.HALO_CODE',
                            halo_code_parent varchar2 path '$.HALO_CODE_PARENT',    -- Added
                            organisation_type varchar2 path '$.ORGANISATION_TYPE',   -- Supplied by dynamic name;  will decode to ID
                            routing_id varchar2 path '$.IDENTIFIER',          -- ROUTING_ID     
                            organisation_name varchar2 path '$.ORGANISATION_NAME',   -- ORGANISATION_NAME   
                            department varchar2 path '$.DEPARTMENT',          -- DEPARTMENT     
                            title varchar2 path '$.TITLE',               -- TITLE          
                            givenname varchar2 path '$.GIVENNAME',           -- GIVENNAME      
                            middlename varchar2 path '$.MIDDLENAME',          -- MIDDLENAME     
                            familyname varchar2 path '$.FAMILYNAME',          -- FAMILYNAME     
                            streetaddress varchar2 path '$.STREETADDRESS',       -- STREETADDRESS  
                            city varchar2 path '$.CITY',                -- CITY           
                            state varchar2 path '$.STATE',               -- STATE          
                            postcode varchar2 path '$.POSTCODE',            -- POSTCODE       
                            countrycode varchar2 path '$.COUNTRYCODE',         -- COUNTRYCODE    
                            tel varchar2 path '$.TEL',                 -- TEL            
                            telextension varchar2 path '$.TELEXTENSION',        -- TELEXTENSION   
                            telcountrycode varchar2 path '$.TELCOUNTRYCODE',      -- TELCOUNTRYCODE 
                            fax varchar2 path '$.FAX',                 -- FAX            
                            faxextension varchar2 path '$.FAXEXTENSION',        -- FAXEXTENSION   
                            faxcountrycode varchar2 path '$.FAXCOUNTRYCODE',      -- FAXCOUNTRYCODE 
                            emailaddress varchar2 path '$.EMAILADDRESS',        -- EMAILADDRESS   
                            comment_org varchar2 path '$.COMMENT',             -- COMMENT   
                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'    -- SENDER_LOCAL_CODE
                        )
                    )
                j
        ) loop
            log_debug('IMPORT_ORGANISATION', 'Org: Processing record, OPERATION_TYPE=' || c_rec.operation_type);
         
         -- Reset variables
            v_master_id := null;
            v_revision := null;
            v_parent_org_id := mpd_lookups.get_org_master_id_cnn(c_rec.halo_code_parent);
            v_halo_code := c_rec.halo_code;
            v_nullified_date := null;
            v_nullified_by := null;
            v_operation_type := c_rec.operation_type;
            v_org_type_id := mpd_lookups.get_org_type_id(
                p_org_type_name => c_rec.organisation_type,
                p_wf_id         => master.k_wf_org_ext_id
            );

            v_sender_local_code := c_rec.sender_local_code;         

         -- Business Rule:  Check the OPERATION_TYPE was specified
            if c_rec.operation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_organisation,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_operation_type,
                    p_result_text       => 'OPERATION_TYPE is missing!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update, mpd_import_json.k_operation_type_nullify
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_organisation,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_operation_type,
                    p_result_text       => 'OPERATION_TYPE is invalid!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule: Check the HALO_CODE was specified
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is null )
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_organisation,
                    p_operation_type    => v_operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_halo_code,
                    p_result_text       => 'HALO_CODE is mandatory for all Operation Types except Create!',
                    p_bad_field         => 'HALO_CODE',
                    p_bad_value         => c_rec.halo_code
                );
            end if;
   
         -- Business Rule:  Validate the HALO_CODE.  Find the existing Organisation for update/nullify, by specified HALO_CODE
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is not null )
            then
                v_master_id := nvl(v_master_id,
                                   mpd_lookups.get_org_master_id_cnn(v_halo_code));
                if v_master_id is not null then
                    log_debug('IMPORT_ORGANISATION',
                              'Found existing Organisation (Master ID='
                              || to_char(v_master_id)
                              || ') for Other operation (having HALO_CODE='
                              || v_halo_code
                              || ')');

                else
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_organisation,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_invalid_halo_code,
                        p_result_text       => 'HALO_CODE is invalid!',
                        p_bad_field         => 'HALO_CODE',
                        p_bad_value         => c_rec.halo_code
                    );
                end if;

            end if;

         -- Business Rule:  Check the ORGANISATION_TYPE was specified
            if c_rec.organisation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_organisation,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_org_type,
                    p_result_text       => 'ORGANISATION_TYPE is missing!',
                    p_bad_field         => 'ORGANISATION_TYPE',
                    p_bad_value         => c_rec.organisation_type
                );
            end if;

         -- Business Rule:  Check the ORGANISATION_TYPE is valid
            if v_org_type_id is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_organisation,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_org_type,
                    p_result_text       => 'ORGANISATION_TYPE is invalid!',
                    p_bad_field         => 'ORGANISATION_TYPE',
                    p_bad_value         => c_rec.organisation_type
                );
            end if;

         -- Business Rule:  Check the IDENTIFIER (E2B_IDENTIFIER / ROUTING_ID) is present
            if c_rec.routing_id is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_organisation,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'IDENTIFIER is missing!',
                    p_bad_field         => 'IDENTIFIER',
                    p_bad_value         => c_rec.routing_id
                );
            end if;

         -- For Update/Nullify, find existing Master ID
            case v_operation_type

            -- For Create, check anyway for existing Master ID
                when mpd_import_json.k_operation_type_create then

               -- Try to find any existing organisation having the same E2B Routing Identifier (to avoid creating duplicates)
                    if k_org_deduplicate then
                  -- Deduplicate ON
                        v_master_id := mpd_lookups.get_org_master_id_by_e2bid_code(c_rec.routing_id);
                    end if;
                    if ( v_master_id is null )
                    or ( not k_org_deduplicate ) then
                  -- Create new Master record (expected) / No Dup found / Deduplicate is off
                        v_master_id := master.create_initial_revision_org(
                            p_title       => c_rec.organisation_name,
                            p_description => c_rec.organisation_name,
                            p_source_key  => v_sender_local_code
                        );

                        v_revision := 1;
                        log_debug('IMPORT_ORGANISATION',
                                  'Org insert: created Initial Revision Master_ID='
                                  || to_char(v_master_id)
                                  || ', Revision='
                                  || to_char(v_revision)
                                  || ' for Insert of Organisation (having specified ROUTING_ID='
                                  || to_char(c_rec.routing_id)
                                  || ')');

                    else
                  -- Update existing
                        log_debug('IMPORT_ORGANISATION',
                                  'Org Insert:  Found existing Organisation (Master_ID='
                                  || to_char(v_master_id)
                                  || ') for Insert of Organisation (having specified ROUTING_ID='
                                  || to_char(c_rec.routing_id)
                                  || '), changing Operation Type from Insert to Update!');

                        v_operation_type := mpd_import_json.k_operation_type_update;
                        v_revision := master.create_new_revision(v_master_id);
                        log_debug('IMPORT_ORGANISATION',
                                  'Org insert: created new Revision Master_ID='
                                  || to_char(v_master_id)
                                  || ', Revision='
                                  || to_char(v_revision)
                                  || ' for Insert of Organisation (having specified ROUTING_ID='
                                  || to_char(c_rec.routing_id)
                                  || ')');

                    end if;
               
               -- Always assign new HALO_CODE
                    v_halo_code := 'ORG' || trim(to_char(v_master_id));
         
            -- For Update/Nullify, find existing Master ID
                else
               
               -- By Operation Type
                    case v_operation_type
                        when mpd_import_json.k_operation_type_update then   -- Update
                  
                     -- Update the Master
                            v_revision := master.create_new_revision(v_master_id);
                            log_debug('IMPORT_ORGANISATION',
                                      'Org insert: created new Revision='
                                      || to_char(v_revision)
                                      || ' for Update of Organisation (having specified ROUTING_ID='
                                      || to_char(c_rec.routing_id)
                                      || ')');

                        when mpd_import_json.k_operation_type_nullify then   -- Nullify
                  
                     -- Nullify the Master
                            v_revision := master.nullify_master(p_master_id => v_master_id);
                            log_debug('IMPORT_ORGANISATION',
                                      'Org insert: nullified Master_ID='
                                      || to_char(v_master_id)
                                      || ' for Nullification of Organisation (having specified ROUTING_ID='
                                      || to_char(c_rec.routing_id)
                                      || ')');

                    end case;
            end case;

         -- Insert Organisation record
         -- GOM_CREATE_NEW_RECORD already inserts it, so we should update this version
            log_debug('IMPORT_ORGANISATION', 'Inserting record in GOM_ORGENTITIES for Master_ID='
                                             || v_master_id
                                             || ', Revision='
                                             || v_revision);
            insert into gom_orgentities tgt (
                tgt.orgentities_id,
                tgt.revision,
                tgt.parent_id,
                tgt.current_revision,
                tgt.orgentities_type,
                tgt.e2b_identifier,
                tgt.orgentities_rep_destination,
                tgt.orgentities_name,
                tgt.e2b_department,
                tgt.e2b_title,
                tgt.e2b_givenname,
                tgt.e2b_middlename,
                tgt.e2b_familyname,
                tgt.orgentities_address,
                tgt.orgentities_city,
                tgt.e2b_state,
                tgt.e2b_postcode,
                tgt.e2b_countrycode,
                tgt.orgentities_phone,
                tgt.e2b_telextension,
                tgt.e2b_telcountrycode,
                tgt.orgentities_fax,
                tgt.e2b_faxextension,
                tgt.e2b_faxcountrycode,
                tgt.e2b_emailaddress,
                tgt.comment_org,
                tgt.orgentities_createtime,
                tgt.orgentities_lastchanged,
                tgt.sender_local_code
            ) values ( v_master_id,                     -- ORGENTITIES_ID,    -- MASTER_ID
                       v_revision,                      -- REVISION,
                       v_parent_org_id,                 -- PARENT_ID,
                       1,                               -- CURRENT_REVISION,  -- Should it be set by workflow?
                       v_org_type_id,                   -- ORGENTITIES_TYPE,
                       c_rec.routing_id,                -- ROUTING_ID,
                       1,                               -- ORGENTITIES_REP_DESTINATION,
                       c_rec.organisation_name,         -- ORGANISATION_NAME,
                       c_rec.department,                -- DEPARTMENT,
                       c_rec.title,                     -- TITLE,
                       c_rec.givenname,                 -- GIVENNAME,
                       c_rec.middlename,                -- MIDDLENAME,
                       c_rec.familyname,                -- FAMILYNAME,
                       c_rec.streetaddress,             -- STREETADDRESS,
                       c_rec.city,                      -- CITY,
                       c_rec.state,                     -- STATE,
                       c_rec.postcode,                  -- POSTCODE,
                       c_rec.countrycode,               -- COUNTRYCODE,
                       c_rec.tel,                       -- TEL,
                       c_rec.telextension,              -- TELEXTENSION,
                       c_rec.telcountrycode,            -- TELCOUNTRYCODE,
                       c_rec.fax,                       -- FAX, 
                       c_rec.faxextension,              -- FAXEXTENSION,
                       c_rec.faxcountrycode,            -- FAXCOUNTRYCODE,
                       c_rec.emailaddress,              -- EMAILADDRESS,
                       c_rec.comment_org,               -- COMMENT_ORG,
                       v_created_date,                  -- ORGENTITIES_CREATETIME,
                       v_created_date,                  -- ORGENTITIES_LASTCHANGED,
                       c_rec.sender_local_code          -- SENDER_LOCAL_CODE
                        );
         
         --  Update CURRENT_REVISION of prior records
            update gom_orgentities tgt
            set
                tgt.current_revision = 0
            where
                    tgt.orgentities_id = v_master_id  -- MASTER_ID
                and tgt.revision < v_revision
                and tgt.current_revision = 1;

         -- Update the MASTER_TITLE in GPM
            update gom_process_master tgt
            set
                tgt.master_title = c_rec.organisation_name
            where
                    tgt.master_id = v_master_id
                and tgt.revision = v_revision;

         -- TO DO:  Set org type to MAH (for Authorised) / Sponsor (for Investigational)

         -- Allow root to access this Org
         -- ORA-02291: integrity constraint (HALO.GOM_ORGENTITY_X_ORGENTITY_FK) violated - parent key not found
         -- ORA-06512: at \"HALO.MPD_RECOVER_JSON\", line 538
            if true then
                insert into gom_orgentity_x_orgentity tgt (
                    tgt.oxo_id,
                    tgt.oxo_orgentity_id,
                    tgt.oxo_orgentity_revision,
                    tgt.oxo_orgentity_linked_id
                ) values ( gom_orgentity_x_orgentity_seq.nextval,
                           1,
                           master.get_current_revision(p_master_id => v_parent_org_id),
                           v_master_id );

            end if;

         -- Populate GOM_ORGENTITY_X_ORGENTITY with parent/child relationship with linked_id as child
            if v_parent_org_id is not null then
                insert into gom_orgentity_x_orgentity tgt (
                    tgt.oxo_id,
                    tgt.oxo_orgentity_id,
                    tgt.oxo_orgentity_revision,
                    tgt.oxo_orgentity_linked_id
                ) values ( gom_orgentity_x_orgentity_seq.nextval,
                           v_parent_org_id,
                           master.get_current_revision(p_master_id => v_parent_org_id),
                           v_master_id );

            end if;

         -- Trigger event for new/updated/nullified Organisation
            case c_rec.operation_type
                when mpd_import_json.k_operation_type_create then

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_organisation,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Organisation Inserted successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling Event Update (ORGANISATION_CREATED)...');
                    event_management.organisation_created(
                        p_organisation_id => v_master_id,
                        p_revision        => v_revision,
                        p_mpd_message_id  => p_msg_pk
                    );

                when mpd_import_json.k_operation_type_update then

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_organisation,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Organisation Updated successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling Event Update (ORGANISATION_UPDATED)...');
                    event_management.organisation_updated(
                        p_organisation_id => v_master_id,
                        p_revision        => v_revision,
                        p_mpd_message_id  => p_msg_pk
                    );

                when mpd_import_json.k_operation_type_nullify then

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_organisation,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Organisation Nullified successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling Event Update (ORGANISATION_NULLIFIED)...');
                    event_management.organisation_nullified(
                        p_organisation_id => v_master_id,
                        p_revision        => v_revision,
                        p_mpd_message_id  => p_msg_pk
                    );

            end case;

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_organisation,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code,
                p_halo_code_out     => v_halo_code,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_organisation;

    procedure import_substance_name_misspellings (
        p_json_text              in clob,
        p_msg_pk                 in number,
        p_standard_name          in varchar2,
        p_substance_seq_num      in number,
        p_substance_name_seq_num in number
    ) is

        v_standard_name         varchar2(2000 char) := upper(trim(p_standard_name));
        v_sub_operation_type    number;
        v_sub_halo_code         mpd_substance.halo_code%type;
        v_sub_sender_local_code mpd_substance.sender_local_code%type;
    begin
        log_debug('IMPORT_SUBSTANCE_NAME_MISSPELLINGS', 'BEGIN Processing Misspellings for Substance with p_standard_name=' || p_standard_name
        );
        for c_rec in (
            select distinct
                j.seq_num1,
                j.seq_num2,
                j.seq_num3,
                upper(trim(j.misspelling_name)) misspelling_name,
                trim(j.sender_local_code)       sender_local_code,
                j.sub_operation_type            sub_operation_type,
                upper(trim(j.sub_halo_code))    sub_halo_code,
                trim(j.sub_sender_local_code)   sub_sender_local_code
            from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities.SUBSTANCE[*]'
                        columns (
                            seq_num1 for ordinality,
                            sub_operation_type number path '$.OPERATION_TYPE',
                            sub_halo_code varchar2 path '$.HALO_CODE',
                            sub_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                            nested path '$.NAMES[*]'
                                columns (
                                    seq_num2 for ordinality,
                                    nested path '$.MISSPELLINGS[*]'
                                        columns (
                                            seq_num3 for ordinality,
                                            misspelling_name varchar2 path '$.MISSPELLING_NAME',
                                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                        )
                                )
                        )
                    )
                j
            where
                    seq_num1 = p_substance_seq_num
                and seq_num2 = p_substance_name_seq_num
                and misspelling_name is not null
        ) loop
            log_debug('IMPORT_SUBSTANCE_NAME_MISSPELLINGS', 'Processing Misspelling Name=' || c_rec.misspelling_name);
         
         -- Grab Substance level vars for log
            v_sub_operation_type := c_rec.sub_operation_type;
            v_sub_halo_code := c_rec.sub_halo_code;
            v_sub_sender_local_code := c_rec.sub_sender_local_code;

         -- Merge the record into our Misspellings table
         -- Need to keep user Misspellings
         -- N.B. These are at the level of a versionless Substance
            merge into mpd_substance_name_misspelling tgt
            using (
                select
                    v_standard_name         standard_name,
                    c_rec.misspelling_name  misspelling_name,
                    current_date            created_date,
                    'CURRENT_USER TO DO'    created_by,
                    c_rec.sender_local_code sender_local_code
                from
                    dual
            ) src on ( ( src.standard_name = tgt.standard_name )
                       and ( src.misspelling_name = tgt.misspelling_name ) )
            when not matched then
            insert (
                tgt.mpd_substance_name_misspelling_id,
                tgt.standard_name,
                tgt.misspelling_name,
                tgt.created_date,
                tgt.created_by,
                tgt.sender_local_code )
            values
                ( seq_mpd_substance_name_misspelling_pk.nextval,
                  src.standard_name,
                  src.misspelling_name,
                  src.created_date,
                  src.created_by,
                  src.sender_local_code )
            when matched then update
            set tgt.updated_date = src.created_date,
                tgt.updated_by = src.created_by,
                tgt.sender_local_code = nvl(tgt.sender_local_code, src.sender_local_code);

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_substance,
                p_operation_type    => v_sub_operation_type,
                p_sender_local_code => v_sub_sender_local_code,
                p_halo_code_in      => v_sub_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_substance_name_misspellings;

    procedure import_substance_subids (
        p_json_text         in clob,
        p_msg_pk            in number,
        p_substance_pk      in number,
        p_substance_seq_num in number
    ) is
        v_mpd_st_source_id      number;
        v_sub_operation_type    number;
        v_sub_halo_code         mpd_substance.halo_code%type;
        v_sub_sender_local_code mpd_substance.sender_local_code%type;
    begin
        log_debug('IMPORT_SUBSTANCE_SUBIDS', 'BEGIN Processing Substance=' || p_substance_pk);
        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.halo_code_source,
                src.subid,
                src.sender_local_code,
                src.rn,
                src.sub_operation_type,
                src.sub_halo_code,
                src.sub_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        upper(trim(j.halo_code_source)) halo_code_source,
                        trim(j.subid)                   subid,
                        trim(j.sender_local_code)       sender_local_code,
                        row_number()
                        over(partition by j.seq_num1, j.halo_code_source, j.subid
                             order by
                                 j.sender_local_code nulls last
                        )                               rn,  -- No duplicate SUBIDs
                        j.sub_operation_type            sub_operation_type,
                        upper(trim(j.sub_halo_code))    sub_halo_code,
                        trim(j.sub_sender_local_code)   sub_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.SUBSTANCE[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    sub_operation_type number path '$.OPERATION_TYPE',
                                    sub_halo_code varchar2 path '$.HALO_CODE',
                                    sub_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.SUBIDS[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            subid varchar2 path '$.SUBID',
                                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                        )
                                )
                            )
                        j
                    where
                            j.seq_num1 = p_substance_seq_num
                        and j.subid is not null
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_SUBSTANCE_SUBIDS', 'Processing SUBID=' || c_rec.subid);
         
         -- Grab Substance level vars for log
            v_sub_operation_type := c_rec.sub_operation_type;
            v_sub_halo_code := c_rec.sub_halo_code;
            v_sub_sender_local_code := c_rec.sub_sender_local_code;
            v_mpd_st_source_id := null;

         -- Translations: source lookup
            if c_rec.halo_code_source is not null then
                v_mpd_st_source_id := mpd_lookups.get_source_id(c_rec.halo_code_source);
            else
            -- Business Rule:  Check the HALO_CODE_SOURCE is present (if not, warn only)
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_substance,
                    p_operation_type    => c_rec.sub_operation_type,
                    p_sender_local_code => v_sub_sender_local_code,
                    p_halo_code_in      => v_sub_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_mpd_st_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_substance,
                    p_operation_type    => c_rec.sub_operation_type,
                    p_sender_local_code => v_sub_sender_local_code,
                    p_halo_code_in      => v_sub_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         
         -- Insert the record
            insert into mpd_substance_subid tgt (
                mpd_substance_subid_id,
                mpd_substance_id,
                mpd_st_source_id,
                public_subid,
                sender_local_code
            ) values ( seq_mpd_substance_subid_pk.nextval,  -- MPD_SUBSTANCE_SUBID_ID,
                       p_substance_pk,                      -- MPD_SUBSTANCE_ID,
                       v_mpd_st_source_id,                  -- MPD_ST_SOURCE_ID,
                       c_rec.subid,                         -- PUBLIC_SUBID,
                       c_rec.sender_local_code              -- SENDER_LOCAL_CODE
                        );

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_substance,
                p_operation_type    => v_sub_operation_type,
                p_sender_local_code => v_sub_sender_local_code,
                p_halo_code_in      => v_sub_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_substance_subids;

    procedure import_substance_sub_grps (
        p_json_text         in clob,
        p_msg_pk            in number,
        p_substance_pk      in number,
        p_substance_seq_num in number
    ) is

        v_substance_group_id    mpd_substance_group.substance_group_type_id%type;
        v_sender_local_code     varchar2(2000 char);
        v_sub_operation_type    number;
        v_sub_halo_code         mpd_substance.halo_code%type;
        v_sub_sender_local_code mpd_substance.sender_local_code%type;
    begin
        log_debug('IMPORT_SUBSTANCE_SUB_GRPS', 'BEGIN Processing Substance=' || p_substance_pk);
        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.halo_code_sub_grp,
                src.rn,
                src.sub_operation_type,
                src.sub_halo_code,
                src.sub_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        trim(j.halo_code_sub_grp)     halo_code_sub_grp,
                        row_number()
                        over(partition by j.seq_num1, j.halo_code_sub_grp
                             order by
                                 1 nulls last
                        )                             rn,  -- No duplicate SUBIDs
                        j.sub_operation_type          sub_operation_type,
                        upper(trim(j.sub_halo_code))  sub_halo_code,
                        trim(j.sub_sender_local_code) sub_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.SUBSTANCE[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    sub_operation_type number path '$.OPERATION_TYPE',
                                    sub_halo_code varchar2 path '$.HALO_CODE',
                                    sub_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.HALO_CODE_SUB_GRP[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            halo_code_sub_grp varchar2 path '$'
                                        )
                                )
                            )
                        j
                    where
                            j.seq_num1 = p_substance_seq_num
                        and j.halo_code_sub_grp is not null
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_SUBSTANCE_SUB_GRPS', 'Processing HALO_CODE_SUB_GRP=' || c_rec.halo_code_sub_grp);
         
         -- Grab Substance level vars for log
            v_sub_operation_type := c_rec.sub_operation_type;
            v_sub_halo_code := c_rec.sub_halo_code;
            v_sub_sender_local_code := c_rec.sub_sender_local_code;
            v_sender_local_code := c_rec.halo_code_sub_grp;

         -- Business Rule: Validate the OPTIONAL Substance Group Code
            if c_rec.halo_code_sub_grp is not null then
            -- Substance Group is present (mutually exclusive with Parent Substance code)
            
            -- Business Rule: Validate Substance Group ID
                v_substance_group_id := mpd_lookups.get_substance_group_id(p_halo_code => c_rec.halo_code_sub_grp);
                if v_substance_group_id is null then
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_sub_grp,
                        p_operation_type    => c_rec.sub_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => c_rec.sub_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_invalid_halo_code_source,
                        p_result_text       => 'HALO_CODE_SUB_GRP is invalid!',
                        p_bad_field         => 'HALO_CODE_SUB_GRP',
                        p_bad_value         => c_rec.halo_code_sub_grp
                    );

                end if;

            end if;
         
         -- Insert the record
            mpd_lookups.add_sub_group_member(
                p_sub_grp_id => v_substance_group_id,
                p_sub_id     => p_substance_pk
            );

         ---- TODO 
         --IF v_operation_type = MPD_IMPORT_JSON.k_OPERATION_TYPE_NULLIFY THEN
         --   -- Nullify the Master
         --   MASTER.NULLIFY_MASTER (p_Master_ID => v_master_id);             
         --END IF;
        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_substance,
                p_operation_type    => v_sub_operation_type,
                p_sender_local_code => v_sub_sender_local_code,
                p_halo_code_in      => v_sub_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_substance_sub_grps;

    function import_substance_names (
        p_json_text         in clob,
        p_msg_pk            in number,
        p_substance_pk      in number,
        p_substance_seq_num in number
    ) return varchar2 is

        v_substance_name_id      number;
        v_mpd_st_source_id       number;
        v_substance_name_type_id number;
        v_deprecated_flag        number;
        v_preferred_name_count   number := 0;
        v_substance_name_count   number := 0;
        v_sub_last_name          mpd_substance.substance_preferred_name%type;
        v_sub_preferred_name     mpd_substance.substance_preferred_name%type;
        v_sub_operation_type     number;
        v_sub_halo_code          mpd_substance.halo_code%type;
        v_sub_sender_local_code  mpd_substance.sender_local_code%type;
    begin
        log_debug('IMPORT_SUBSTANCE_NAMES',
                  'BEGIN Processing Substance=' || to_char(p_substance_pk));
        for c_rec in (
            select
            -- We can't use distinct, because these name records potentially have misspellings hanging off them too
                j.seq_num1,   -- Substance seq.
                j.seq_num2,   -- Substance Name seq.
                trim(j.substance_name)           substance_name,
                upper(trim(j.halo_code_source))  halo_code_source,
                trim(j.language_code)            language_code,
                trim(j.substance_name_type_code) substance_name_type_code,
                trim(j.deprecated_flag)          deprecated_flag,
                trim(j.sender_local_code)        sender_local_code,
                j.sub_operation_type             sub_operation_type,
                upper(trim(j.sub_halo_code))     sub_halo_code,
                trim(j.sub_sender_local_code)    sub_sender_local_code
            from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities.SUBSTANCE[*]'
                        columns (
                            seq_num1 for ordinality,
                            sub_operation_type number path '$.OPERATION_TYPE',
                            sub_halo_code varchar2 path '$.HALO_CODE',
                            sub_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                            nested path '$.NAMES[*]'
                                columns (
                                    seq_num2 for ordinality,
                                    substance_name varchar2 path '$.SUBSTANCE_NAME',
                                    halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                                    language_code varchar2 path '$.LANGUAGE_CODE',
                                    substance_name_type_code varchar2 path '$.SUBSTANCE_NAME_TYPE_CODE',
                                    deprecated_flag varchar2 path '$.DEPRECATED_FLAG',
                                    sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                )
                        )
                    )
                j
            where
                seq_num1 = p_substance_seq_num
        ) loop
            v_substance_name_count := v_substance_name_count + 1;
            log_debug('IMPORT_SUBSTANCE_NAMES', 'Processing Substance Name=' || c_rec.substance_name);
         
         -- Grab Substance level vars for log
            v_sub_operation_type := c_rec.sub_operation_type;
            v_sub_halo_code := c_rec.sub_halo_code;
            v_sub_sender_local_code := c_rec.sub_sender_local_code;
            v_deprecated_flag := nvl(
                mpd_lookups.get_boolean_id(c_rec.deprecated_flag),
                0
            );
            v_substance_name_type_id := mpd_lookups.get_sub_name_type_id(c_rec.substance_name_type_code);

         -- Translations: source lookup
            if c_rec.halo_code_source is not null then
                v_mpd_st_source_id := mpd_lookups.get_source_id(c_rec.halo_code_source);
            else
            -- Business Rule:  Check the HALO_CODE_SOURCE is present (if not, warn only)
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_substance,
                    p_operation_type    => c_rec.sub_operation_type,
                    p_sender_local_code => c_rec.sender_local_code,
                    p_halo_code_in      => v_sub_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing for Substance name: ' || c_rec.substance_name,
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                ( c_rec.halo_code_source is not null )
                and ( v_mpd_st_source_id is null )
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_substance,
                    p_operation_type    => c_rec.sub_operation_type,
                    p_sender_local_code => c_rec.sender_local_code,
                    p_halo_code_in      => v_sub_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is invalid for Substance name: ' || c_rec.substance_name,
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check there is not >1 non-deprecated Preferred Name!
            if
                ( v_substance_name_type_id = mpd_lookups.k_snt_preferred_id )
                and ( v_deprecated_flag = 0 )
            then
                v_preferred_name_count := v_preferred_name_count + 1;
            -- Check there is not >1 non-deprecated Preferred Name!
                if v_preferred_name_count > 1 then
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_substance,
                        p_operation_type    => c_rec.sub_operation_type,
                        p_sender_local_code => v_sub_sender_local_code,
                        p_halo_code_in      => v_sub_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_sub_multiple_pref_names,
                        p_result_text       => 'Substance having sender local code '
                                         || c_rec.sender_local_code
                                         || ' has more than one [non-deprecated] Preferred Name!  2nd Preferred Name found: '
                                         || c_rec.substance_name,
                        p_bad_field         => 'SUBSTANCE_NAME_TYPE_CODE',
                        p_bad_value         => null
                    );

                end if;

            end if;
         
         -- Business Rule:  Check the SUBSTANCE_NAME_TYPE_CODE is valid
            if
                c_rec.substance_name_type_code is not null
                and v_substance_name_type_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_substance,
                    p_operation_type    => c_rec.sub_operation_type,
                    p_sender_local_code => v_sub_sender_local_code,
                    p_halo_code_in      => v_sub_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_sub_type_code,
                    p_result_text       => 'SUBSTANCE_NAME_TYPE_CODE code '
                                     || c_rec.substance_name_type_code
                                     || ' is invalid!',
                    p_bad_field         => 'SUBSTANCE_NAME_TYPE_CODE',
                    p_bad_value         => c_rec.substance_name_type_code
                );
            end if;
        

         -- Insert the record
            v_substance_name_id := seq_mpd_substance_name_pk.nextval;
            insert into mpd_substance_name tgt (
                mpd_substance_name_id,
                mpd_substance_id,
                mpd_st_source_id,
                substance_name,
                language_code,
                substance_name_type_id,
                deprecated_flag,
                sender_local_code
            --SEQ_NUM
            ) values ( v_substance_name_id,        -- MPD_SUBSTANCE_NAME_ID
                       p_substance_pk,             -- MPD_SUBSTANCE_ID
                       v_mpd_st_source_id,         -- MPD_ST_SOURCE_ID
                       c_rec.substance_name,       -- SUBSTANCE_NAME,
                       c_rec.language_code,        -- LANGUAGE_CODE,
                       v_substance_name_type_id,   -- SUBSTANCE_NAME_TYPE_ID,
                       v_deprecated_flag,          -- DEPRECATED_FLAG,
                       c_rec.sender_local_code     -- SENDER_LOCAL_CODE
            --c_rec.SEQ_NUM2              -- SEQ_NUM
                        );
         
         -- Import the Misspellings for this name
            import_substance_name_misspellings(
                p_json_text              => p_json_text,
                p_msg_pk                 => p_msg_pk,
                p_standard_name          => c_rec.substance_name,
                p_substance_seq_num      => c_rec.seq_num1,
                p_substance_name_seq_num => c_rec.seq_num2
            );

         -- Remember the 1st Preferred, English, Non-Deprecated Substance Name
            if
                ( v_sub_preferred_name is null )
                and ( v_substance_name_type_id = mpd_lookups.k_snt_preferred_id )
                and ( c_rec.language_code = 'EN' )
                and ( v_deprecated_flag = 0 )
            then
                v_sub_preferred_name := c_rec.substance_name;
            end if;

         -- Remember the last Substance name (useful later if there was only one)
            v_sub_last_name := c_rec.substance_name;
        end loop;

      -- Fix missing Preferred Name flag, if there is only 1 Substance Name
        if
            ( v_preferred_name_count = 0 )
            and ( v_substance_name_count = 1 )
        then
         -- Make the only name a Preferred Name
            log_warn('IMPORT_SUBSTANCE_NAMES',
                     'Fixing Substance '
                     || to_char(p_substance_pk)
                     || ' marking Substance Name Type=Preferred');
            update mpd_substance_name tgt
            set
                tgt.substance_name_type_id = mpd_lookups.k_snt_preferred_id
            where
                tgt.mpd_substance_name_id = v_substance_name_id;   -- Only 1 Substance Name, so its equal to the last one
            v_preferred_name_count := 1;
            v_sub_preferred_name := v_sub_last_name;
        end if;

      -- Business Rule:  Check we have a non-deprecated Preferred Name!
        if v_preferred_name_count = 0 then
         -- Raise Business Rule violation
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_substance,
                p_operation_type    => v_sub_operation_type,
                p_sender_local_code => v_sub_sender_local_code,
                p_halo_code_in      => v_sub_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_fail,
                p_result_code       => k_result_code_invalid_sub_type_code,
                p_result_text       => 'Substance does not have a [non-deprecated] Preferred Name!',
                p_bad_field         => 'SUBSTANCE_NAME_TYPE_CODE',
                p_bad_value         => null
            );
        end if;

      -- Return the preferred name to put at Substance level
        log_debug('IMPORT_SUBSTANCE_NAMES',
                  'Substance '
                  || to_char(p_substance_pk)
                  || ' Preferred Name='
                  || v_sub_preferred_name);

        return v_sub_preferred_name;
    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_substance,
                p_operation_type    => v_sub_operation_type,
                p_sender_local_code => v_sub_sender_local_code,
                p_halo_code_in      => v_sub_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_substance_names;

    procedure import_substance (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_substance_grp_id       mpd_substance_group.mpd_substance_group_id%type;
        v_substance_id           mpd_substance.mpd_substance_id%type;
        v_substance_prev_id      mpd_substance.mpd_substance_id%type;
        v_parent_substance_id    mpd_substance.mpd_substance_id%type;
        v_mpd_st_source_id       mpd_substance.mpd_st_source_id%type;
        v_halo_code              mpd_substance.halo_code%type;
        v_halo_code_parent       mpd_substance.halo_code%type;
        v_term_type_id           mpd_substance.term_type_id%type;
        v_name_variation_type_id mpd_substance.name_variation_type_id%type;
        v_sub_preferred_name     mpd_substance.substance_preferred_name%type;
        v_sub_preferred_name_fix mpd_substance.substance_preferred_name%type;
        v_deprecated_flag        mpd_substance.deprecated_flag%type;
        v_created_date           mpd_substance.created_date%type := current_timestamp;
        v_created_by             mpd_substance.created_by%type := 'CURRENT_USER TO DO';   -- TODO
        v_nullified_date         mpd_substance.nullified_date%type;
        v_nullified_by           mpd_substance.nullified_by%type := 'CURRENT_USER TO DO';   -- TODO
        v_operation_type         number;
        v_sender_local_code      varchar2(60 char);
        v_count_usage            number;
    begin
        log_debug('IMPORT_SUBSTANCE', 'BEGIN');
        for c_rec in (
            select
                j.seq_num1                              seq_num1,
                j.operation_type                        operation_type,
                upper(trim(j.halo_code))                halo_code,
                upper(trim(j.halo_code_source))         halo_code_source,
                trim(j.halo_code_parent)                halo_code_parent,
                upper(trim(j.term_type_code))           term_type_code,
                upper(trim(j.name_variation_type_code)) name_variation_type_code,
                trim(j.substance_preferred_name)        substance_preferred_name,
                trim(j.cas_number)                      cas_number,
                trim(j.molecular_formula)               molecular_formula,
                trim(j.comment_substance)               comment_substance,
                j.classification                        classification,
                trim(j.cbd)                             cbd,
                trim(j.deprecated_flag)                 deprecated_flag,
                trim(j.sender_local_code)               sender_local_code
            from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities.SUBSTANCE[*]'
                        columns (
                            seq_num1 for ordinality,
                            operation_type number path '$.OPERATION_TYPE',
                            halo_code varchar2 path '$.HALO_CODE',
                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                            halo_code_parent varchar2 path '$.HALO_CODE_PARENT',
                            term_type_code varchar2 path '$.TERM_TYPE_CODE',
                            name_variation_type_code varchar2 path '$.NAME_VARIATION_TYPE_CODE',
                            substance_preferred_name varchar2 path '$.SUBSTANCE_PREFERRED_NAME',
                            cas_number varchar2 path '$.CAS_NUMBER',
                            molecular_formula varchar2 path '$.MOLECULAR_FORMULA',
                            comment_substance varchar2 path '$.COMMENT',
                            classification number path '$.CLASSIFICATION',
                            cbd clob path '$.CBD',
                            deprecated_flag varchar2 path '$.DEPRECATED_FLAG',
                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                        )
                    )
                j
        ) loop
            log_debug('IMPORT_SUBSTANCE', 'Processing record, OPERATION_TYPE=' || c_rec.operation_type);
      
         -- Reset variables
            v_substance_id := seq_mpd_substance_pk.nextval;
            v_substance_prev_id := null;
            v_parent_substance_id := null;
            v_halo_code := null;
            v_halo_code_parent := c_rec.halo_code_parent;   -- See N.B. below
            v_term_type_id := mpd_lookups.get_term_type_id(c_rec.term_type_code);
            v_name_variation_type_id := nvl(
                mpd_lookups.get_name_variation_type_id(c_rec.name_variation_type_code),
                mpd_pi_sp.k_pi_nvt_spn_sub_id
            );

            v_deprecated_flag := mpd_lookups.get_boolean_id(c_rec.deprecated_flag);
            v_sub_preferred_name := c_rec.substance_preferred_name;
         --v_created_date           := NULL;  -- Testing only, remove
         --v_created_by             := NULL;  -- Testing only, remove
            v_nullified_date := null;
            v_nullified_by := null;
            v_operation_type := c_rec.operation_type;
            v_sender_local_code := c_rec.sender_local_code;

         -- Business Rule:  Check the OPERATION_TYPE is present
            if c_rec.operation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_substance,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_operation_type,
                    p_result_text       => 'OPERATION_TYPE is missing!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update, mpd_import_json.k_operation_type_nullify
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_substance,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_operation_type,
                    p_result_text       => 'OPERATION_TYPE is invalid!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule: Check the HALO_CODE was specified
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is null )
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_substance,
                    p_operation_type    => v_operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_halo_code,
                    p_result_text       => 'HALO_CODE is mandatory for all Operation Types except Create!',
                    p_bad_field         => 'HALO_CODE',
                    p_bad_value         => c_rec.halo_code
                );
            end if;

         -- Business Rule:  Validate the Halo Code.  Find the existing Substance for update/nullify, by specified Halo Code
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is not null )
            then
                v_substance_prev_id := nvl(v_substance_prev_id,
                                           mpd_lookups.get_substance_id(v_halo_code));
                if v_substance_prev_id is not null then
                    log_debug('IMPORT_ADMIN_ROUTE',
                              'Found existing Substance (ID='
                              || to_char(v_substance_prev_id)
                              || ') for Other operation (having HALO_CODE='
                              || v_halo_code
                              || ')');

                else
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_substance,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_invalid_halo_code,
                        p_result_text       => 'HALO_CODE is invalid!',
                        p_bad_field         => 'HALO_CODE',
                        p_bad_value         => c_rec.halo_code
                    );
                end if;

            end if;

         -- Translations: source lookup
            if c_rec.halo_code_source is not null then
                v_mpd_st_source_id := mpd_lookups.get_source_id(c_rec.halo_code_source);
            else
            -- Business Rule:  Check the HALO_CODE_SOURCE is present (if not, warn only)
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_substance,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_mpd_st_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_substance,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the TERM_TYPE_CODE is present
            if c_rec.term_type_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_substance,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_term_type_code,
                    p_result_text       => 'TERM_TYPE_CODE is missing!',
                    p_bad_field         => 'TERM_TYPE_CODE',
                    p_bad_value         => c_rec.term_type_code
                );
            end if;

         -- Business Rule:  Check the TERM_TYPE_CODE is valid
            if
                c_rec.term_type_code is not null
                and v_term_type_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_substance,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_term_type_code,
                    p_result_text       => 'TERM_TYPE_CODE is invalid!',
                    p_bad_field         => 'TERM_TYPE_CODE',
                    p_bad_value         => c_rec.term_type_code
                );
            end if;

         -- By Operation Type
            case v_operation_type
                when mpd_import_json.k_operation_type_create then   -- Insert
            
               -- Allocate new HALO code
                    v_halo_code := 'SUB' || trim(to_char(v_substance_id));
            
            -- For Update/Nullify, find existing Master ID
                else
               -- Halo code is the one specified
                    v_halo_code := c_rec.halo_code;
               
               -- Mark the previous record as replaced
                    update mpd_substance tgt
                    set
                        replaced_date = v_created_date,
                        replaced_by = v_created_by
                    where
                        tgt.mpd_substance_id = v_substance_prev_id;

                    if v_operation_type = mpd_import_json.k_operation_type_nullify then   -- Nullify

                  -- Business Rule: Check if the Substance is used by any Products
                        select
                            count(1)
                        into v_count_usage
                        from
                                 mpd_mp mp
                            join mpd_mp_pp          pp on mp.mpd_mp_id = pp.mpd_mp_id
                            join mpd_mp_pp_ing      i on pp.mpd_mp_pp_id = i.mpd_mp_pp_id
                            join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                                and ( mp.revision = gpm_mp.revision )
                                                                and ( gpm_mp.current_revision = 1 )
                                                                and ( nvl(gpm_mp.master_deactivated, 0) = 0 ) )
                        where
                            i.halo_code_substance = v_halo_code;

                        if v_count_usage > 0 then
                     -- Raise Business Rule violation
                            log_msg_result(
                                p_msg_pk            => p_msg_pk,
                                p_entity_type_code  => k_entity_type_substance,
                                p_operation_type    => v_operation_type,
                                p_sender_local_code => v_sender_local_code,
                                p_halo_code_in      => v_halo_code,
                                p_halo_code_out     => null,
                                p_result_status     => k_result_status_fail,
                                p_result_code       => k_result_code_admin_route_in_use,
                                p_result_text       => 'Cannot nullify Substance referenced by '
                                                 || to_char(v_count_usage)
                                                 || ' Products!',
                                p_bad_field         => 'HALO_CODE',
                                p_bad_value         => c_rec.halo_code
                            );

                        end if;

                  -- This record shall be marked as nullified
                        v_nullified_date := v_created_date;
                        v_nullified_by := v_created_by;
                    end if;

            end case;

         -- Check if Parent Code reference provided
         -- N.B. The HALO_CODE_PARENT is a virtual concept for convenience during the migration/load process.
         -- Substances don't really have a parent.  Populating HALO_CODE_PARENT is a lazy way of creating in a group and making the new Substance a Variant of an existing one (the parent)
            if v_operation_type in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update ) then
                if v_halo_code_parent is not null then
            
               -- Business Rule: Validate Parent Substance code
                    v_parent_substance_id := mpd_lookups.get_substance_id(p_halo_code => v_halo_code_parent);
                    if v_parent_substance_id is not null then

                  -- Check parent reference doesn't point to itself
                        if v_halo_code_parent = v_halo_code then
                     -- It references itself!  Nullify.
                            v_halo_code_parent := null;
                        else
                     -- Parent Substance Code is valid
                            log_debug('IMPORT_SUBSTANCE',
                                      'Found existing Parent Substance (Substance ID='
                                      || to_char(v_parent_substance_id)
                                      || ') for reference (having HALO_CODE='
                                      || v_halo_code_parent
                                      || ')');

                     -- It means this Substance is a Variant - change type
                            v_name_variation_type_id := mpd_pi_sp.k_pi_nvt_spn_sub_var_id;
                        end if;

                    else
                  -- Raise Business Rule violation
                        log_msg_result(
                            p_msg_pk            => p_msg_pk,
                            p_entity_type_code  => k_entity_type_substance,
                            p_operation_type    => v_operation_type,
                            p_sender_local_code => v_sender_local_code,
                            p_halo_code_in      => v_halo_code,
                            p_halo_code_out     => null,
                            p_result_status     => k_result_status_fail,
                            p_result_code       => k_result_code_invalid_parent_sub_code,
                            p_result_text       => 'Parent Substance HALO_CODE '''
                                             || c_rec.halo_code
                                             || ''' is invalid or cannot be found!',
                            p_bad_field         => 'HALO_CODE',
                            p_bad_value         => c_rec.halo_code_parent
                        );
                    end if;

                end if;
            end if;
         
         -- Insert Substance record
            log_debug('IMPORT_SUBSTANCE', 'Inserting record for HALO_CODE=' || v_halo_code);
            insert into mpd_substance tgt (
                tgt.mpd_substance_id,
                tgt.mpd_st_source_id,
                tgt.term_type_id,
                tgt.name_variation_type_id,
                tgt.halo_code,
                tgt.owner_org_id,
                tgt.substance_preferred_name,
                tgt.cas_number,
                tgt.molecular_formula,
                tgt.comment_substance,
                tgt.classification,
                tgt.cbd,
                tgt.created_date,
                tgt.created_by,
                tgt.nullified_date,
                tgt.nullified_by,
                tgt.deprecated_flag,
                tgt.sender_local_code
            ) values ( v_substance_id,                    -- MPD_SUBSTANCE_ID,
                       v_mpd_st_source_id,                -- MPD_ST_SOURCE_ID,
                       v_term_type_id,                    -- TERM_TYPE_ID,
                       v_name_variation_type_id,          -- NAME_VARIATION_TYPE_ID,
                       v_halo_code,                       -- HALO_CODE,
                       null,                              -- OWNER_ORG_ID,   -- TO DO
                       v_sub_preferred_name,              -- SUBSTANCE_PREFERRED_NAME
                       c_rec.cas_number,                  -- CAS_NUMBER,
                       c_rec.molecular_formula,           -- MOLECULAR_FORMULA,
                       c_rec.comment_substance,           -- COMMENT_SUBSTANCE,
                       c_rec.classification,              -- CLASSIFICATION,
                       c_rec.cbd,                         -- CBD,
                       v_created_date,                    -- CREATED_DATE,
                       v_created_by,                      -- CREATED_BY,   -- TO DO
                       v_nullified_date,                  -- NULLIFIED_DATE,
                       v_nullified_by,                    -- NULLIFIED_BY,   -- TO DO
                       v_deprecated_flag,                 -- DEPRECATED_FLAG,   -- Translated from Yes/No/True/False to 1/0
                       c_rec.sender_local_code            -- SENDER_LOCAL_CODE
                        );

         -- Check if Parent Code reference provided            
            if v_parent_substance_id is not null then
                     
            -- Allocate Group to referenced Parent Substance Code (the parent Substance is added to its own group automagically)
                log_debug('IMPORT_SUBSTANCE',
                          'Creating Substance Group, for v_parent_substance_id='
                          || to_char(v_parent_substance_id)
                          || '...');
                v_substance_grp_id := mpd_lookups.create_sub_group_for_sub(p_base_sub_id => v_parent_substance_id);
            
            -- Add this Substance in the same Group
                log_debug('IMPORT_SUBSTANCE',
                          'Adding Substance Variant v_substance_id='
                          || to_char(v_substance_id)
                          || ' to Substance Group v_substance_grp_id='
                          || to_char(v_substance_grp_id)
                          || '...');

                mpd_lookups.add_sub_group_member(
                    p_sub_grp_id => v_substance_grp_id,
                    p_sub_id     => v_substance_id
                );
            end if;

         -- Import all child sections for a Substance
            v_sub_preferred_name_fix := import_substance_names(
                p_json_text         => p_json_text,
                p_msg_pk            => p_msg_pk,
                p_substance_pk      => v_substance_id,
                p_substance_seq_num => c_rec.seq_num1
            );

            import_substance_subids(
                p_json_text         => p_json_text,
                p_msg_pk            => p_msg_pk,
                p_substance_pk      => v_substance_id,
                p_substance_seq_num => c_rec.seq_num1
            );

            import_substance_sub_grps(
                p_json_text         => p_json_text,
                p_msg_pk            => p_msg_pk,
                p_substance_pk      => v_substance_id,
                p_substance_seq_num => c_rec.seq_num1
            );

         -- Fix Preferred Name if missing
            if
                ( v_sub_preferred_name is null )
                and ( v_sub_preferred_name_fix is not null )
            then
                log_warn('IMPORT_SUBSTANCE',
                         'Fixing Substance '
                         || to_char(v_substance_id)
                         || ' setting missing SUBSTANCE_PREFERRED_NAME='
                         || v_sub_preferred_name_fix);

                update mpd_substance tgt
                set
                    tgt.substance_preferred_name = v_sub_preferred_name_fix
                where
                    tgt.mpd_substance_id = v_substance_id;

            end if;

         -- Trigger event for new/updated/nullified Substance
            case c_rec.operation_type
                when mpd_import_json.k_operation_type_create then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (SUBSTANCE_CREATED)...');
                    event_management.substance_created(
                        p_substance_id   => v_substance_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_substance,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Substance Inserted successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_update then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (SUBSTANCE_UPDATED)...');
                    event_management.substance_updated(
                        p_substance_id   => v_substance_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_substance,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Substance Updated successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_nullify then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (SUBSTANCE_NULLIFIED)...');
                    event_management.substance_nullified(
                        p_substance_id   => v_substance_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_substance,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Substance Nullified successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

            end case;

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_substance,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code,
                p_halo_code_out     => v_halo_code,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_substance;

    procedure import_source (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_source_id         mpd_st_source.mpd_st_source_id%type;
        v_source_prev_id    mpd_st_source.mpd_st_source_id%type;
        v_halo_code         mpd_st_source.halo_code%type;
        v_deprecated_flag   mpd_st_source.deprecated_flag%type;
        v_created_date      mpd_st_source.created_date%type := current_timestamp;
        v_created_by        mpd_st_source.created_by%type := 'CURRENT_USER TO DO';   -- TODO
        v_nullified_date    mpd_st_source.nullified_date%type;
        v_nullified_by      mpd_st_source.nullified_by%type := 'CURRENT_USER TO DO';   -- TODO
        v_operation_type    number;
        v_sender_local_code varchar2(60 char);
      --v_count_usage            NUMBER;
    begin
        log_debug('IMPORT_SOURCE', 'BEGIN');
        for c_rec in (
            select
                j.seq_num1                     seq_num1,
                j.operation_type               operation_type,
                trim(j.sender_local_code)      sender_local_code,
                upper(trim(j.halo_code))       halo_code,
                trim(j.source_name)            source_name,
                upper(trim(j.country_code))    country_code,
                trim(j.comment_source)         comment_source,
                upper(trim(j.deprecated_flag)) deprecated_flag
            from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities.SOURCE[*]'
                        columns (
                            seq_num1 for ordinality,
                            operation_type number path '$.OPERATION_TYPE',
                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                            halo_code varchar2 path '$.HALO_CODE',
                            source_name varchar2 path '$.SOURCE_NAME',
                            country_code varchar2 path '$.COUNTRY_CODE',
                            comment_source varchar2 path '$.COMMENT',
                            deprecated_flag varchar2 path '$.DEPRECATED_FLAG'
                        )
                    )
                j
        ) loop
            log_debug('IMPORT_SOURCE', 'Processing record, OPERATION_TYPE=' || c_rec.operation_type);
      
         -- Reset variables
            v_source_id := seq_mpd_st_source_pk.nextval;
            v_source_prev_id := null;
            v_halo_code := c_rec.halo_code;
         --v_created_date         := NULL;  -- Testing only, remove
         --v_created_by           := NULL;  -- Testing only, remove
            v_nullified_date := null;
            v_nullified_by := null;
            v_operation_type := c_rec.operation_type;
            v_sender_local_code := c_rec.sender_local_code;
            v_deprecated_flag := mpd_lookups.get_boolean_id(c_rec.deprecated_flag);

         -- Business Rule:  Check the OPERATION_TYPE is present
            if c_rec.operation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_source,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_operation_type,
                    p_result_text       => 'OPERATION_TYPE is missing!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update, mpd_import_json.k_operation_type_nullify
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_source,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_operation_type,
                    p_result_text       => 'OPERATION_TYPE is invalid!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule: Check the HALO_CODE was specified
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is null )
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_source,
                    p_operation_type    => v_operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_halo_code,
                    p_result_text       => 'HALO_CODE is mandatory for all Operation Types except Create!',
                    p_bad_field         => 'HALO_CODE',
                    p_bad_value         => c_rec.halo_code
                );
            end if;
   
         -- Business Rule:  Validate the Halo Code.  Find the existing Source for update/nullify, by specified Halo Code
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is not null )
            then
                v_source_prev_id := nvl(v_source_prev_id,
                                        mpd_lookups.get_source_id(v_halo_code));
                if v_source_prev_id is not null then
                    log_debug('IMPORT_SOURCE',
                              'Found existing Source (ID='
                              || to_char(v_source_prev_id)
                              || ') for Other operation (having HALO_CODE='
                              || v_halo_code
                              || ')');

                else
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_source,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_invalid_halo_code,
                        p_result_text       => 'HALO_CODE is invalid!',
                        p_bad_field         => 'HALO_CODE',
                        p_bad_value         => c_rec.halo_code
                    );
                end if;

            end if;

         -- DEDUPLICATION FOR CREATE SCENARIO
            if ( v_operation_type = mpd_import_json.k_operation_type_create ) then 

            -- Check for existing Source with the same name (deduplicate)
                v_source_prev_id := mpd_lookups.get_source_by_name_id(c_rec.source_name);

            -- Business Rule: Treat Create of existing Source as Update, override any HALO_CODE specified
                if ( v_source_prev_id is not null ) then
                    v_operation_type := mpd_import_json.k_operation_type_update;
                    v_halo_code := mpd_lookups.get_source_code(v_source_prev_id);
                end if;

            end if;

         -- By Operation Type
            case v_operation_type
                when mpd_import_json.k_operation_type_create then   -- Insert
            
               -- Allocate new HALO code
                    v_halo_code := 'SRC' || trim(to_char(v_source_id));
            
            -- For Update/Nullify, find existing Master ID
                else               

               -- Mark the previous record as replaced
                    update mpd_st_source tgt
                    set
                        replaced_date = v_created_date,
                        replaced_by = v_created_by
                    where
                        tgt.mpd_st_source_id = v_source_prev_id;

                    if v_operation_type = mpd_import_json.k_operation_type_nullify then   -- Nullify

--                  -- Business Rule: Check if the Source is used by any Products
--                  SELECT COUNT(1)
--                  INTO   v_count_usage
--                  FROM   MPD_MP MP
--                  JOIN   GOM_PROCESS_MASTER GPM_MP ON ((MP.MASTER_ID = GPM_MP.MASTER_ID) AND (MP.REVISION = GPM_MP.REVISION) AND (GPM_MP.CURRENT_REVISION = 1) AND (NVL(GPM_MP.MASTER_DEACTIVATED, 0) = 0))
--                  WHERE  MP.HALO_CODE_MFL = v_halo_code;
--                  IF v_count_usage > 0 THEN
--                     -- Raise Business Rule violation
--                     LOG_MSG_RESULT (p_Msg_PK => p_Msg_PK, p_Entity_Type_Code => k_ENTITY_TYPE_ADMIN_ROUTE, p_Operation_Type => v_operation_type, p_Sender_Local_Code => v_sender_local_code, p_HALO_CODE_In => v_halo_code, p_HALO_CODE_Out => NULL,
--                                     p_Result_Status => k_RESULT_STATUS_FAIL, p_Result_Code => k_RESULT_CODE_ADMIN_ROUTE_IN_USE, p_Result_Text => 'Cannot nullify Source referenced by ' || to_char(v_count_usage) || ' Products!', p_Bad_Field => 'HALO_CODE', p_Bad_Value => c_rec.HALO_CODE);
--                  END IF;  
                  
                  -- This record shall be marked as nullified
                        v_nullified_date := v_created_date;
                        v_nullified_by := v_created_by;
                    end if;

            end case;
                  
         -- Insert SOURCE record
         --LOG_DEBUG('IMPORT_SOURCE', 'Inserting record for Master_ID=' || v_master_id || ', Revision=' || v_revision);       
            insert into mpd_st_source tgt (
                tgt.mpd_st_source_id,
                tgt.halo_code,
                tgt.source_name,
                tgt.owner_org_id,
                tgt.comment_source,
                tgt.created_date,
                tgt.created_by,
                tgt.nullified_date,
                tgt.nullified_by,
                tgt.deprecated_flag,
                tgt.country_iso2_code,
                tgt.sender_local_code
            ) values ( v_source_id,                    -- MPD_ST_SOURCE_ID,
                       v_halo_code,                    -- HALO_CODE,
                       c_rec.source_name,              -- SOURCE_NAME
                       null,                           -- OWNER_ORG_ID,   -- TO DO
                       c_rec.comment_source,           -- COMMENT_SOURCE,
                       v_created_date,                 -- CREATED_DATE,
                       v_created_by,                   -- CREATED_BY,   -- TO DO
                       v_nullified_date,               -- NULLIFIED_DATE,
                       v_nullified_by,                 -- NULLIFIED_BY,   -- TO DO
                       v_deprecated_flag,              -- DEPRECATED_FLAG,
                       c_rec.country_code,             -- COUNTRY_ISO3_CODE
                       c_rec.sender_local_code         -- SENDER_LOCAL_CODE
                        );

         -- Trigger event for new/updated/nullified Source
            case c_rec.operation_type
                when mpd_import_json.k_operation_type_create then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (SOURCE_CREATED)...');
                    event_management.source_created(
                        p_source_id      => v_source_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_source,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Source Inserted successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_update then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (SOURCE_UPDATED)...');
                    event_management.source_updated(
                        p_source_id      => v_source_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_source,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Source Updated successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_nullify then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (SOURCE_NULLIFIED)...');
                    event_management.source_nullified(
                        p_source_id      => v_source_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_source,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Source Nullified successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

            end case;

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_source,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code,
                p_halo_code_out     => v_halo_code,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_source;

    procedure import_admin_route (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_admin_route_id      mpd_st_admin_route.mpd_st_admin_route_id%type;
        v_admin_route_prev_id mpd_st_admin_route.mpd_st_admin_route_id%type;
        v_term_type_id        mpd_st_admin_route.term_type_id%type;
        v_source_id           mpd_st_admin_route.mpd_st_source_id%type;
        v_halo_code           mpd_st_admin_route.halo_code%type;
        v_deprecated_flag     mpd_st_admin_route.deprecated_flag%type;
        v_created_date        mpd_st_admin_route.created_date%type := current_timestamp;
        v_created_by          mpd_st_admin_route.created_by%type := 'CURRENT_USER TO DO';   -- TODO
        v_nullified_date      mpd_st_admin_route.nullified_date%type;
        v_nullified_by        mpd_st_admin_route.nullified_by%type := 'CURRENT_USER TO DO';   -- TODO
        v_operation_type      number;
        v_sender_local_code   varchar2(60 char);
        v_count_usage         number;
    begin
        log_debug('IMPORT_ADMIN_ROUTE', 'BEGIN');
        for c_rec in (
            select
                j.seq_num1                      seq_num1,
                j.operation_type                operation_type,
                upper(trim(j.halo_code))        halo_code,
                upper(trim(j.halo_code_source)) halo_code_source,
                upper(trim(term_type_code))     term_type_code,
                trim(j.admin_route_name)        admin_route_name,
                trim(j.deprecated_flag)         deprecated_flag,
                trim(j.comment_admin_route)     comment_admin_route,
                trim(j.sender_local_code)       sender_local_code
            from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities.ADMIN_ROUTE[*]'
                        columns (
                            seq_num1 for ordinality,
                            operation_type number path '$.OPERATION_TYPE',
                            halo_code varchar2 path '$.HALO_CODE',
                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                            term_type_code varchar2 path '$.TERM_TYPE_CODE',
                            admin_route_name varchar2 path '$.ADMIN_ROUTE_NAME',
                            deprecated_flag varchar2 path '$.DEPRECATED_FLAG',
                            comment_admin_route varchar2 path '$.COMMENT',
                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                        )
                    )
                j
        ) loop
            log_debug('IMPORT_ADMIN_ROUTE', 'Processing record, OPERATION_TYPE=' || c_rec.operation_type);
      
         -- Reset variables
            v_admin_route_id := seq_mpd_st_admin_route_pk.nextval;
            v_admin_route_prev_id := null;
            v_halo_code := c_rec.halo_code;
            v_term_type_id := mpd_lookups.get_term_type_id(c_rec.term_type_code);
            v_source_id := mpd_lookups.get_source_id(p_halo_code => c_rec.halo_code_source);
            v_deprecated_flag := mpd_lookups.get_boolean_id(c_rec.deprecated_flag);
            v_nullified_date := null;
            v_nullified_by := null;
            v_operation_type := c_rec.operation_type;
            v_sender_local_code := c_rec.sender_local_code;

         -- Business Rule:  Check the OPERATION_TYPE is present
            if c_rec.operation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_admin_route,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_operation_type,
                    p_result_text       => 'OPERATION_TYPE is missing!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update, mpd_import_json.k_operation_type_nullify
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_admin_route,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_operation_type,
                    p_result_text       => 'OPERATION_TYPE is invalid!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule: Check the HALO_CODE was specified
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is null )
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_admin_route,
                    p_operation_type    => v_operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_halo_code,
                    p_result_text       => 'HALO_CODE is mandatory for all Operation Types except Create!',
                    p_bad_field         => 'HALO_CODE',
                    p_bad_value         => c_rec.halo_code
                );
            end if;
   
         -- Business Rule:  Validate the Halo Code.  Find the existing Admin Route for update/nullify, by specified Halo Code
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is not null )
            then
                v_admin_route_prev_id := nvl(v_admin_route_prev_id,
                                             mpd_lookups.get_admin_route_id(v_halo_code));
                if v_admin_route_prev_id is not null then
                    log_debug('IMPORT_ADMIN_ROUTE',
                              'Found existing Admin Route (ID='
                              || to_char(v_admin_route_prev_id)
                              || ') for Other operation (having HALO_CODE='
                              || v_halo_code
                              || ')');

                else
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_admin_route,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_invalid_halo_code,
                        p_result_text       => 'HALO_CODE is invalid!',
                        p_bad_field         => 'HALO_CODE',
                        p_bad_value         => c_rec.halo_code
                    );
                end if;

            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is present
            if c_rec.halo_code_source is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_admin_route,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_admin_route,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the TERM_TYPE_CODE is present
            if c_rec.term_type_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_admin_route,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_term_type_code,
                    p_result_text       => 'TERM_TYPE_CODE is missing!',
                    p_bad_field         => 'TERM_TYPE_CODE',
                    p_bad_value         => c_rec.term_type_code
                );
            end if;

         -- Business Rule:  Check the TERM_TYPE_CODE is valid
            if
                c_rec.term_type_code is not null
                and v_term_type_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_admin_route,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_term_type_code,
                    p_result_text       => 'TERM_TYPE_CODE is invalid!',
                    p_bad_field         => 'TERM_TYPE_CODE',
                    p_bad_value         => c_rec.term_type_code
                );
            end if;

         -- DEDUPLICATION FOR CREATE SCENARIO
            if ( v_operation_type = mpd_import_json.k_operation_type_create ) then 

            -- Check for existing Admin Route with the same name (deduplicate)
                v_admin_route_prev_id := mpd_lookups.get_admin_route_by_name_id(c_rec.admin_route_name);

            -- Business Rule: Treat Create of existing Admin Route as Update, override any HALO_CODE specified
                if ( v_admin_route_prev_id is not null ) then
                    v_operation_type := mpd_import_json.k_operation_type_update;
                    v_halo_code := mpd_lookups.get_admin_route_code(v_admin_route_prev_id);
                end if;

            end if;

         -- By Operation Type
            case v_operation_type
                when mpd_import_json.k_operation_type_create then   -- Insert
            
               -- Allocate new HALO code
                    v_halo_code := 'ADM' || trim(to_char(v_admin_route_id));
            
            -- For Update/Nullify, find existing Master ID
                else

               -- Mark the previous record as replaced
                    log_debug('IMPORT_ADMIN_ROUTE',
                              'Marking prior record (PK='
                              || to_char(v_admin_route_prev_id)
                              || ') as replaced...');
                    update mpd_st_admin_route tgt
                    set
                        replaced_date = v_created_date,
                        replaced_by = v_created_by
                    where
                        tgt.mpd_st_admin_route_id = v_admin_route_prev_id;

                    if v_operation_type = mpd_import_json.k_operation_type_nullify then   -- Nullify

                  -- Business Rule: Check if the Admin Route is used by any Products
                        log_debug('IMPORT_ADMIN_ROUTE', 'Checking if Admin route ('
                                                        || v_halo_code
                                                        || ') used in any Medicinal Products...');
                        select
                            count(1)
                        into v_count_usage
                        from
                                 mpd_mp mp
                            join mpd_mp_pp          pp on mp.mpd_mp_id = pp.mpd_mp_id
                            join mpd_mp_pp_roa      roa on pp.mpd_mp_pp_id = roa.mpd_mp_pp_id
                            join mpd_st_admin_route lk on roa.mpd_st_admin_route_id = lk.mpd_st_admin_route_id
                            join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                                and ( mp.revision = gpm_mp.revision )
                                                                and ( gpm_mp.current_revision = 1 )
                                                                and ( nvl(gpm_mp.master_deactivated, 0) = 0 ) )
                        where
                            lk.halo_code = v_halo_code;

                        if v_count_usage > 0 then
                     -- Raise Business Rule violation
                            log_msg_result(
                                p_msg_pk            => p_msg_pk,
                                p_entity_type_code  => k_entity_type_admin_route,
                                p_operation_type    => v_operation_type,
                                p_sender_local_code => v_sender_local_code,
                                p_halo_code_in      => v_halo_code,
                                p_halo_code_out     => null,
                                p_result_status     => k_result_status_fail,
                                p_result_code       => k_result_code_admin_route_in_use,
                                p_result_text       => 'Cannot nullify Admin Route referenced by '
                                                 || to_char(v_count_usage)
                                                 || ' Products!',
                                p_bad_field         => 'HALO_CODE',
                                p_bad_value         => c_rec.halo_code
                            );
                        end if;  
                  
                  -- This record shall be marked as nullified
                        v_nullified_date := v_created_date;
                        v_nullified_by := v_created_by;
                    end if;

            end case;
         
         -- Insert ADMIN_ROUTE record
            log_debug('IMPORT_ADMIN_ROUTE',
                      'Inserting Admin Route with PK='
                      || to_char(v_admin_route_id)
                      || ', having name='
                      || c_rec.admin_route_name);

            insert into mpd_st_admin_route tgt (
                tgt.mpd_st_admin_route_id,
                tgt.halo_code,
                tgt.mpd_st_source_id,
                tgt.term_type_id,
                tgt.admin_route_name,
                tgt.owner_org_id,
                tgt.created_date,
                tgt.created_by,
                tgt.nullified_date,
                tgt.nullified_by,
                tgt.deprecated_flag,
                tgt.sender_local_code,
                tgt.comment_admroute
            ) values ( v_admin_route_id,               -- MPD_ST_ADMIN_ROUTE_ID,
                       v_halo_code,                    -- HALO_CODE,
                       v_source_id,                    -- MPD_ST_SOURCE_ID,
                       v_term_type_id,                 -- TERM_TYPE_CODE,
                       c_rec.admin_route_name,         -- ADMIN_ROUTE_NAME
                       null,                           -- OWNER_ORG_ID,   -- TO DO
                       v_created_date,                 -- CREATED_DATE,
                       v_created_by,                   -- CREATED_BY,     -- TO DO
                       v_nullified_date,               -- NULLIFIED_DATE,
                       v_nullified_by,                 -- NULLIFIED_BY,   -- TO DO
                       v_deprecated_flag,              -- DEPRECATED_FLAG,
                       c_rec.sender_local_code,        -- SENDER_LOCAL_CODE
                       c_rec.comment_admin_route       -- COMMENT_ADMIN_ROUTE,
                        );

         -- Trigger event for new/updated/nullified Admin Route
            case c_rec.operation_type
                when mpd_import_json.k_operation_type_create then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (ADMIN_ROUTE_CREATED)...');
                    event_management.admin_route_created(
                        p_admin_route_id => v_admin_route_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_admin_route,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Admin Route Inserted successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_update then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (ADMIN_ROUTE_UPDATED)...');
                    event_management.admin_route_updated(
                        p_admin_route_id => v_admin_route_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_admin_route,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Admin Route Updated successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_nullify then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (ADMIN_ROUTE_NULLIFIED)...');
                    event_management.admin_route_nullified(
                        p_admin_route_id => v_admin_route_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_admin_route,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Admin Route Nullified successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

            end case;

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            log_error('IMPORT_ADMIN_ROUTE',
                      'Business Rule violation detected, Code='
                      || sqlerrm
                      || ', Message='
                      || dbms_utility.format_error_backtrace());

            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_admin_route,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code,
                p_halo_code_out     => v_halo_code,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_admin_route;

    procedure import_pharm_form (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_pharm_form_id      mpd_st_pharm_form.mpd_st_pharm_form_id%type;
        v_pharm_form_prev_id mpd_st_pharm_form.mpd_st_pharm_form_id%type;
        v_term_type_id       mpd_st_pharm_form.term_type_id%type;
        v_source_id          mpd_st_pharm_form.mpd_st_source_id%type;
        v_halo_code          mpd_st_pharm_form.halo_code%type;
        v_deprecated_flag    mpd_st_pharm_form.deprecated_flag%type;
        v_created_date       mpd_st_pharm_form.created_date%type := current_timestamp;
        v_created_by         mpd_st_pharm_form.created_by%type := 'CURRENT_USER TO DO';
        v_nullified_date     mpd_st_pharm_form.nullified_date%type;
        v_nullified_by       mpd_st_pharm_form.nullified_by%type;
        v_operation_type     number;
        v_sender_local_code  varchar2(60 char);
        v_count_usage        number;
    begin
        log_debug('IMPORT_PHARM_FORM', 'BEGIN');
        for c_rec in (
            select
                j.seq_num1                      seq_num1,
                j.operation_type                operation_type,
                upper(trim(j.halo_code))        halo_code,
                upper(trim(j.halo_code_source)) halo_code_source,
                upper(trim(j.term_type_code))   term_type_code,
                trim(j.pharm_form_name)         pharm_form_name,
                trim(j.deprecated_flag)         deprecated_flag,
                trim(j.comment_pharm_form)      comment_pharm_form,
                trim(j.sender_local_code)       sender_local_code
            from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities.PHARM_FORM[*]'
                        columns (
                            seq_num1 for ordinality,
                            operation_type number path '$.OPERATION_TYPE',
                            halo_code varchar2 path '$.HALO_CODE',
                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                            term_type_code varchar2 path '$.TERM_TYPE_CODE',
                            pharm_form_name varchar2 path '$.PHARM_FORM_NAME',
                            deprecated_flag varchar2 path '$.DEPRECATED_FLAG',
                            comment_pharm_form varchar2 path '$.COMMENT',
                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                        )
                    )
                j
        ) loop
            log_debug('IMPORT_PHARM_FORM', 'Processing record, OPERATION_TYPE=' || c_rec.operation_type);
      
         -- Reset variables
            v_pharm_form_id := seq_mpd_st_pharm_form_pk.nextval;
            v_pharm_form_prev_id := null;
            v_halo_code := c_rec.halo_code;
            v_term_type_id := mpd_lookups.get_term_type_id(c_rec.term_type_code);
            v_source_id := mpd_lookups.get_source_id(p_halo_code => c_rec.halo_code_source);
            v_deprecated_flag := mpd_lookups.get_boolean_id(c_rec.deprecated_flag);
         --v_created_date          := NULL;  -- Testing only, remove
         --v_created_by            := NULL;  -- Testing only, remove
            v_nullified_date := null;
            v_nullified_by := null;
            v_operation_type := c_rec.operation_type;
            v_sender_local_code := c_rec.sender_local_code;
         

         -- Business Rule:  Check the OPERATION_TYPE was specified
            if c_rec.operation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_pharm_form,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_operation_type,
                    p_result_text       => 'OPERATION_TYPE is missing!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update, mpd_import_json.k_operation_type_nullify
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_pharm_form,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_operation_type,
                    p_result_text       => 'OPERATION_TYPE is invalid!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule: Check the HALO_CODE was specified
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is null )
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_pharm_form,
                    p_operation_type    => v_operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_halo_code,
                    p_result_text       => 'HALO_CODE is mandatory for all Operation Types except Create!',
                    p_bad_field         => 'HALO_CODE',
                    p_bad_value         => c_rec.halo_code
                );
            end if;
   
         -- Business Rule:  Validate the Halo Code.  Find the existing Pharm Form for update/nullify, by specified Halo Code
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is not null )
            then
                v_pharm_form_prev_id := nvl(v_pharm_form_prev_id,
                                            mpd_lookups.get_pharm_form_id(v_halo_code));
                if v_pharm_form_prev_id is not null then
                    log_debug('IMPORT_PHARM_FORM',
                              'Found existing Pharm Form (ID='
                              || to_char(v_pharm_form_prev_id)
                              || ') for Other operation (having HALO_CODE='
                              || v_halo_code
                              || ')');

                else
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_pharm_form,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_invalid_halo_code,
                        p_result_text       => 'HALO_CODE is invalid!',
                        p_bad_field         => 'HALO_CODE',
                        p_bad_value         => c_rec.halo_code
                    );
                end if;

            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is present
            if c_rec.halo_code_source is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_pharm_form,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_pharm_form,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the TERM_TYPE_CODE is present
            if c_rec.term_type_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_pharm_form,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_term_type_code,
                    p_result_text       => 'TERM_TYPE_CODE is missing!',
                    p_bad_field         => 'TERM_TYPE_CODE',
                    p_bad_value         => c_rec.term_type_code
                );
            end if;

         -- Business Rule:  Check the TERM_TYPE_CODE is valid
            if
                c_rec.term_type_code is not null
                and v_term_type_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_pharm_form,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_term_type_code,
                    p_result_text       => 'TERM_TYPE_CODE is invalid!',
                    p_bad_field         => 'TERM_TYPE_CODE',
                    p_bad_value         => c_rec.term_type_code
                );
            end if;

         -- DEDUPLICATION FOR CREATE SCENARIO
            if ( v_operation_type = mpd_import_json.k_operation_type_create ) then 

            -- Check for existing Pharm Form with the same name (deduplicate)
                v_pharm_form_prev_id := mpd_lookups.get_pharm_form_by_name_id(c_rec.pharm_form_name);

            -- Business Rule: Treat Create of existing Pharm Form as Update, override any HALO_CODE specified
                if ( v_pharm_form_prev_id is not null ) then
                    v_operation_type := mpd_import_json.k_operation_type_update;
                    v_halo_code := mpd_lookups.get_pharm_form_code(v_pharm_form_prev_id);
                end if;

            end if;

         -- By Operation Type
            case v_operation_type
                when mpd_import_json.k_operation_type_create then   -- Insert
            
               -- Allocate new HALO code
                    v_halo_code := 'PHF' || trim(to_char(v_pharm_form_id));
            
            -- For Update/Nullify, find existing Master ID
                else
               
               -- Business Rule: Check the HALO_CODE was specified
                    if v_halo_code is null then
                  -- Raise Business Rule violation
                        log_msg_result(
                            p_msg_pk            => p_msg_pk,
                            p_entity_type_code  => k_entity_type_pharm_form,
                            p_operation_type    => c_rec.operation_type,
                            p_sender_local_code => v_sender_local_code,
                            p_halo_code_in      => v_halo_code,
                            p_halo_code_out     => null,
                            p_result_status     => k_result_status_fail,
                            p_result_code       => k_result_code_missing_halo_code,
                            p_result_text       => 'HALO_CODE is mandatory for all Operation Types except Create!',
                            p_bad_field         => 'HALO_CODE',
                            p_bad_value         => c_rec.halo_code
                        );
                    end if;
         
               -- Mark the previous record as replaced
                    update mpd_st_pharm_form tgt
                    set
                        replaced_date = v_created_date,
                        replaced_by = v_created_by
                    where
                        tgt.mpd_st_pharm_form_id = v_pharm_form_prev_id;

                    if v_operation_type = mpd_import_json.k_operation_type_nullify then   -- Nullify

                  -- Business Rule: Check if the Pharm Form is used by any Products
                        select
                            count(1)
                        into v_count_usage
                        from
                                 mpd_mp mp
                            join mpd_mp_pp          pp on mp.mpd_mp_id = pp.mpd_mp_id
                            join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                                and ( mp.revision = gpm_mp.revision )
                                                                and ( gpm_mp.current_revision = 1 )
                                                                and ( nvl(gpm_mp.master_deactivated, 0) = 0 ) )
                        where
                            pp.halo_code_pharm_form = v_halo_code;

                        if v_count_usage > 0 then
                     -- Raise Business Rule violation
                            log_msg_result(
                                p_msg_pk            => p_msg_pk,
                                p_entity_type_code  => k_entity_type_pharm_form,
                                p_operation_type    => c_rec.operation_type,
                                p_sender_local_code => v_sender_local_code,
                                p_halo_code_in      => v_halo_code,
                                p_halo_code_out     => null,
                                p_result_status     => k_result_status_fail,
                                p_result_code       => k_result_code_pharm_form_in_use,
                                p_result_text       => 'Cannot nullify Pharm Form referenced by '
                                                 || to_char(v_count_usage)
                                                 || ' Products!',
                                p_bad_field         => 'HALO_CODE',
                                p_bad_value         => c_rec.halo_code
                            );

                        end if;                  
                  -- This record shall be marked as nullified
                        v_nullified_date := v_created_date;
                        v_nullified_by := v_created_by;
                    end if;

            end case;
         
         -- Insert PHARM_FORM record
         --LOG_DEBUG('IMPORT_PHARM_FORM', 'Inserting record for Master_ID=' || v_master_id || ', Revision=' || v_revision);       
            insert into mpd_st_pharm_form tgt (
                tgt.mpd_st_pharm_form_id,
                tgt.halo_code,
                tgt.mpd_st_source_id,
                tgt.term_type_id,
                tgt.pharm_form_name,
                tgt.owner_org_id,
                tgt.created_date,
                tgt.created_by,
                tgt.nullified_date,
                tgt.nullified_by,
                tgt.deprecated_flag,
                tgt.sender_local_code,
                tgt.comment_pharmform
            ) values ( v_pharm_form_id,               -- MPD_ST_PHARM_FORM_ID,
                       v_halo_code,                   -- HALO_CODE,
                       v_source_id,                   -- MPD_ST_SOURCE_ID
                       v_term_type_id,                -- TERM_TYPE_CODE,
                       c_rec.pharm_form_name,         -- PHARM_FORM_NAME
                       null,                          -- OWNER_ORG_ID,   -- TO DO
                       v_created_date,                -- CREATED_DATE,
                       v_created_by,                  -- CREATED_BY,   -- TO DO
                       v_nullified_date,              -- NULLIFIED_DATE,
                       v_nullified_by,                -- NULLIFIED_BY,   -- TO DO
                       v_deprecated_flag,             -- DEPRECATED_FLAG,
                       c_rec.sender_local_code,       -- SENDER_LOCAL_CODE
                       c_rec.comment_pharm_form       -- COMMENT_PHARM_FORM,
                        );

         -- Trigger event for new/updated/nullified Pharm Form
            case c_rec.operation_type
                when mpd_import_json.k_operation_type_create then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (PRODUCT_GRP_CREATED)...');
                    event_management.pharm_form_created(
                        p_pharm_form_id  => v_pharm_form_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_pharm_form,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Pharm Form Inserted successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_update then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (PRODUCT_GRP_CREATED)...');
                    event_management.pharm_form_updated(
                        p_pharm_form_id  => v_pharm_form_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_pharm_form,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Pharm Form Updated successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_nullify then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (PRODUCT_GRP_CREATED)...');
                    event_management.pharm_form_nullified(
                        p_pharm_form_id  => v_pharm_form_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_pharm_form,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Pharm Form Nullified successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

            end case;

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_pharm_form,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code,
                p_halo_code_out     => v_halo_code,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_pharm_form;

    procedure import_atc (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_atc_id            mpd_st_atc.mpd_st_atc_id%type;
        v_atc_prev_id       mpd_st_atc.mpd_st_atc_id%type;
        v_atc_code          mpd_st_atc.atc_code%type;
        v_atc_level         mpd_st_atc.atc_level%type;
        v_term_type_id      mpd_st_atc.term_type_id%type;
        v_source_id         mpd_st_atc.mpd_st_source_id%type;
        v_deprecated_flag   mpd_st_atc.deprecated_flag%type;
        v_created_date      mpd_st_atc.created_date%type := current_timestamp;
        v_created_by        mpd_st_atc.created_by%type := 'CURRENT_USER TO DO';
        v_nullified_date    mpd_st_atc.nullified_date%type;
        v_nullified_by      mpd_st_atc.nullified_by%type;
      --v_count                  NUMBER;
        v_operation_type    number;
        v_sender_local_code varchar2(60 char);
        v_count_usage       number;
    begin
        log_debug('IMPORT_ATC', 'BEGIN');
        for c_rec in (
            select
                j.seq_num1                      seq_num1,
                j.operation_type                operation_type,
                upper(trim(j.halo_code_source)) halo_code_source,
                upper(trim(j.atc_code))         atc_code,
                trim(j.atc_level)               atc_level,
                trim(j.atc_desc)                atc_desc,
                upper(trim(j.term_type_code))   term_type_code,
                trim(j.comment_atccode)         comment_atccode,
                trim(j.sender_local_code)       sender_local_code,
                upper(trim(j.deprecated_flag))  deprecated_flag
            from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities.ATC[*]'
                        columns (
                            seq_num1 for ordinality,
                            operation_type number path '$.OPERATION_TYPE',
                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                            atc_code varchar2 path '$.ATC_CODE',
                            atc_level number path '$.ATC_LEVEL',
                            atc_desc varchar2 path '$.ATC_DESC',
                            term_type_code varchar2 path '$.TERM_TYPE_CODE',
                            comment_atccode varchar2 path '$.COMMENT',
                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                            deprecated_flag varchar2 path '$.DEPRECATED_FLAG'
                        )
                    )
                j
        ) loop
            log_debug('IMPORT_ATC', 'Processing record, OPERATION_TYPE=' || c_rec.operation_type);

         -- Reset variables
            v_atc_id := seq_mpd_st_atc_pk.nextval;
            v_atc_prev_id := null;
            v_atc_code := c_rec.atc_code;
            v_atc_level := nvl(c_rec.atc_level,
                               case
                                   when length(v_atc_code) = 1 then
                                                   1
                                   else
                                       length(v_atc_code) - 1
                               end
            );

            v_term_type_id := mpd_lookups.get_term_type_id(c_rec.term_type_code);
            v_source_id := mpd_lookups.get_source_id(c_rec.halo_code_source);
            v_deprecated_flag := mpd_lookups.get_boolean_id(c_rec.deprecated_flag);
         --v_created_date           := NULL;  -- Testing only, remove
         --v_created_by           := NULL;  -- Testing only, remove
            v_nullified_date := null;
            v_nullified_by := null;
            v_operation_type := c_rec.operation_type;
         --v_source_id := MPD_LOOKUPS.GET_SOURCE_ID (p_HALO_Code => c_rec.HALO_CODE_SOURCE);
            v_sender_local_code := c_rec.sender_local_code;
            log_debug('IMPORT_ATC', 'Debug Processing record, v_operation_type=' || v_operation_type);

         -- Business Rule:  Check the OPERATION_TYPE was specified
            if c_rec.operation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_atc,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_atc_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_operation_type,
                    p_result_text       => 'OPERATION_TYPE is missing!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update, mpd_import_json.k_operation_type_nullify
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_atc,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_atc_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_operation_type,
                    p_result_text       => 'OPERATION_TYPE code '
                                     || c_rec.operation_type
                                     || ' is invalid!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule: Check the ATC_CODE was specified
            if c_rec.atc_code is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_atc,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_atc_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_atc_code,
                    p_result_text       => 'ATC_CODE is mandatory for all Operation Types!',
                    p_bad_field         => 'ATC_CODE',
                    p_bad_value         => c_rec.atc_code
                );
            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is present
            if c_rec.halo_code_source is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_atc,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_atc_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_atc,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_atc_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the TERM_TYPE_CODE is present
            if c_rec.term_type_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_atc,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_atc_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_term_type_code,
                    p_result_text       => 'TERM_TYPE_CODE is missing!',
                    p_bad_field         => 'TERM_TYPE_CODE',
                    p_bad_value         => c_rec.term_type_code
                );
            end if;

         -- Business Rule:  Check the TERM_TYPE_CODE is valid
            if
                c_rec.term_type_code is not null
                and v_term_type_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_atc,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_atc_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_term_type_code,
                    p_result_text       => 'TERM_TYPE_CODE is invalid!',
                    p_bad_field         => 'TERM_TYPE_CODE',
                    p_bad_value         => c_rec.term_type_code
                );
            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_atc,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_atc_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE code '
                                     || c_rec.halo_code_source
                                     || ' is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Check for existing ATC Code
            v_atc_prev_id := mpd_lookups.get_atc_id(c_rec.atc_code);

         -- Business Rule: Treat Create of existing ATC Code as Update
            if
                ( v_operation_type = mpd_import_json.k_operation_type_create )
                and ( v_atc_prev_id is not null )
            then
            -- Use update method
                v_operation_type := mpd_import_json.k_operation_type_update;
            end if;
         
         -- Business Rule:  Validate the Halo Code.  Find the existing ATC Code for update/nullify, by specified Halo Code
            if v_operation_type <> mpd_import_json.k_operation_type_create then  -- Not Create

                if v_atc_prev_id is not null then
                    log_debug('IMPORT_ATC',
                              'found existing ATC Code ID='
                              || to_char(v_atc_prev_id)
                              || ') for Other operation of ATC Code ('
                              || c_rec.atc_code
                              || ')');
                else
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_atc,
                        p_operation_type    => c_rec.operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_atc_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_invalid_atc_code,
                        p_result_text       => 'ATC_CODE '''
                                         || c_rec.atc_code
                                         || ''' is invalid or cannot be found!',
                        p_bad_field         => 'ATC_CODE',
                        p_bad_value         => c_rec.atc_code
                    );
                end if;               

            -- Mark the previous record as replaced
                update mpd_st_atc tgt
                set
                    replaced_date = v_created_date,
                    replaced_by = v_created_by
                where
                    tgt.mpd_st_atc_id = v_atc_prev_id;

                if v_operation_type = mpd_import_json.k_operation_type_nullify then   -- Nullify

               -- Business Rule: Check if the ATC is used by any Products
                    select
                        count(1)
                    into v_count_usage
                    from
                             mpd_mp mp
                        join mpd_mp_atc         atc on mp.mpd_mp_id = atc.mpd_mp_id
                        join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                            and ( mp.revision = gpm_mp.revision )
                                                            and ( gpm_mp.current_revision = 1 )
                                                            and ( nvl(gpm_mp.master_deactivated, 0) = 0 ) )
                    where
                        atc.atc_code = c_rec.atc_code;

                    if v_count_usage > 0 then
                  -- Raise Business Rule violation
                        log_msg_result(
                            p_msg_pk            => p_msg_pk,
                            p_entity_type_code  => k_entity_type_atc,
                            p_operation_type    => c_rec.operation_type,
                            p_sender_local_code => v_sender_local_code,
                            p_halo_code_in      => v_atc_code,
                            p_halo_code_out     => null,
                            p_result_status     => k_result_status_fail,
                            p_result_code       => k_result_code_atc_code_in_use,
                            p_result_text       => 'Cannot nullify ATC referenced by '
                                             || to_char(v_count_usage)
                                             || ' Products!',
                            p_bad_field         => 'ATC_CODE',
                            p_bad_value         => c_rec.atc_code
                        );

                    end if;  
            
               -- This record shall be marked as nullified
                    v_nullified_date := v_created_date;
                    v_nullified_by := v_created_by;
                end if;

            end if;            

         -- Insert ATC record
         --LOG_DEBUG('IMPORT_ATC', 'Inserting record for Master_ID=' || v_master_id || ', Revision=' || v_revision);       
            insert into mpd_st_atc tgt (
                tgt.mpd_st_atc_id,
                tgt.atc_code,
                tgt.atc_level,
                tgt.atc_code_desc,
                tgt.term_type_id,
                tgt.owner_org_id,
                tgt.comment_atccode,
                tgt.created_date,
                tgt.created_by,
                tgt.nullified_date,
                tgt.nullified_by,
                tgt.deprecated_flag,
                tgt.sender_local_code
            ) values ( v_atc_id,                 -- MPD_ST_ATC_ID,
                       c_rec.atc_code,           -- ATC_CODE,
                       v_atc_level,              -- ATC_LEVEL,
                       c_rec.atc_desc,           -- ATC_CODE_DESC
                       v_term_type_id,           -- TERM_TYPE_ID,
                       null,                     -- OWNER_ORG_ID,   -- TO DO
                       c_rec.comment_atccode,    -- COMMENT_ATCCODE,
                       v_created_date,           -- CREATED_DATE,
                       v_created_by,             -- CREATED_BY,   -- TO DO
                       v_nullified_date,         -- NULLIFIED_DATE,
                       v_nullified_by,           -- NULLIFIED_BY,   -- TO DO
                       v_deprecated_flag,        -- DEPRECATED_FLAG,
                       c_rec.sender_local_code   -- SENDER_LOCAL_CODE
                        );

         -- Trigger event for new/updated/nullified ATC
            case c_rec.operation_type
                when mpd_import_json.k_operation_type_create then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (ATC_CREATED)...');
                    event_management.atc_created(
                        p_atc_id         => v_atc_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_atc,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_atc_code,
                        p_halo_code_out     => v_atc_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'ATC Inserted successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_update then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (ATC_UPDATED)...');
                    event_management.atc_updated(
                        p_atc_id         => v_atc_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_atc,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_atc_code,
                        p_halo_code_out     => v_atc_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'ATC Updated successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_nullify then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (ATC_NULLIFIED)...');
                    event_management.atc_nullified(
                        p_atc_id         => v_atc_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_atc,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_atc_code,
                        p_halo_code_out     => v_atc_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'ATC Nullified successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

            end case;

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_atc,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_atc_code,
                p_halo_code_out     => v_atc_code,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_atc;

    procedure import_mfl (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_mfl_id            mpd_st_mfl.mpd_st_mfl_id%type;
        v_mfl_prev_id       mpd_st_mfl.mpd_st_mfl_id%type;
        v_halo_code         mpd_st_mfl.halo_code%type;
        v_mpd_st_source_id  mpd_st_mfl.mpd_st_source_id%type;
        v_deprecated_flag   mpd_st_mfl.deprecated_flag%type;
        v_created_date      mpd_st_mfl.created_date%type := current_timestamp;
        v_created_by        mpd_st_mfl.created_by%type := 'CURRENT_USER TO DO';   -- TODO
        v_nullified_date    mpd_st_mfl.nullified_date%type;
        v_nullified_by      mpd_st_mfl.nullified_by%type := 'CURRENT_USER TO DO';   -- TODO
        v_operation_type    number;
        v_sender_local_code varchar2(60 char);
        v_count_usage       number;
    begin
        log_debug('IMPORT_MFL', 'BEGIN');
        for c_rec in (
            select
                j.seq_num1                      seq_num1,
                j.operation_type                operation_type,
                upper(trim(j.halo_code))        halo_code,
                upper(trim(j.halo_code_source)) halo_code_source,     
                --UPPER(TRIM(J.TERM_TYPE))          TERM_TYPE,     
                trim(j.company_name)            company_name,
                trim(j.department)              department,
                trim(j.building)                building,
                trim(j.street)                  street,
                trim(j.city)                    city,
                trim(j.state)                   state,
                trim(j.postcode)                postcode,
                trim(j.country_code)            country_code,
                trim(j.deprecated_flag)         deprecated_flag,
                trim(j.comment_mfl)             comment_mfl,
                trim(j.sender_local_code)       sender_local_code
            from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities.MFL[*]'
                        columns (
                            seq_num1 for ordinality,
                            operation_type number path '$.OPERATION_TYPE',
                            halo_code varchar2 path '$.HALO_CODE',
                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                            company_name varchar2 path '$.COMPANY_NAME',
                            department varchar2 path '$.DEPARTMENT',
                            building varchar2 path '$.BUILDING',
                            street varchar2 path '$.STREET',
                            city varchar2 path '$.CITY',
                            state varchar2 path '$.STATE',
                            postcode varchar2 path '$.POSTCODE',
                            country_code varchar2 path '$.COUNTRY_CODE',
                            deprecated_flag varchar2 path '$.DEPRECATED_FLAG',
                            comment_mfl varchar2 path '$.COMMENT',
                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                        )
                    )
                j
        ) loop
            log_debug('IMPORT_MFL', 'Processing record, OPERATION_TYPE=' || c_rec.operation_type);
      
         -- Reset variables
            v_mfl_id := seq_mpd_st_mfl_pk.nextval;
            v_mfl_prev_id := null;
            v_halo_code := 'MFL' || trim(to_char(v_mfl_id));
            v_deprecated_flag := mpd_lookups.get_boolean_id(c_rec.deprecated_flag);
         --v_created_date       := NULL;  -- Testing only, remove
         --v_created_by         := NULL;  -- Testing only, remove
            v_nullified_date := null;
            v_nullified_by := null;
            v_operation_type := c_rec.operation_type;
            v_sender_local_code := c_rec.sender_local_code;
            v_mpd_st_source_id := null;
         

         -- Business Rule:  Check the OPERATION_TYPE was specified
            if c_rec.operation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mfl,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_operation_type,
                    p_result_text       => 'OPERATION_TYPE is missing!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update, mpd_import_json.k_operation_type_nullify
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mfl,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_operation_type,
                    p_result_text       => 'OPERATION_TYPE code '
                                     || c_rec.operation_type
                                     || ' is invalid!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Translations: source lookup
            if c_rec.halo_code_source is not null then
                v_mpd_st_source_id := mpd_lookups.get_source_id(c_rec.halo_code_source);
            else
            -- Business Rule:  Check the HALO_CODE_SOURCE is present (if not, warn only)
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mfl,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_mpd_st_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mfl,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- By Operation Type
            case v_operation_type
                when mpd_import_json.k_operation_type_create then   -- Insert

                    null;
            
            -- For Update/Nullify, find existing Master ID
                else
               -- Halo code is the one specified
                    v_halo_code := c_rec.halo_code;
               
               -- Business Rule: Check the HALO_CODE was specified
                    if v_halo_code is null then
                  -- Raise Business Rule violation
                        log_msg_result(
                            p_msg_pk            => p_msg_pk,
                            p_entity_type_code  => k_entity_type_mfl,
                            p_operation_type    => c_rec.operation_type,
                            p_sender_local_code => v_sender_local_code,
                            p_halo_code_in      => v_halo_code,
                            p_halo_code_out     => null,
                            p_result_status     => k_result_status_fail,
                            p_result_code       => k_result_code_missing_halo_code,
                            p_result_text       => 'HALO_CODE is mandatory for all Operation Types except Create!',
                            p_bad_field         => 'HALO_CODE',
                            p_bad_value         => c_rec.halo_code
                        );

                    end if;
         
               -- Business Rule:  Validate the Halo Code.  Find the existing MFL for update/nullify, by specified Halo Code
                    v_mfl_prev_id := mpd_lookups.get_mfl_id(v_halo_code);
                    if v_mfl_prev_id is not null then
                        log_debug('IMPORT_MFL',
                                  'Found existing MFL (ID='
                                  || to_char(v_mfl_prev_id)
                                  || ') for Other operation (having HALO_CODE='
                                  || v_halo_code
                                  || ')');
                    else
                  -- Raise Business Rule violation
                        log_msg_result(
                            p_msg_pk            => p_msg_pk,
                            p_entity_type_code  => k_entity_type_mfl,
                            p_operation_type    => c_rec.operation_type,
                            p_sender_local_code => v_sender_local_code,
                            p_halo_code_in      => v_halo_code,
                            p_halo_code_out     => null,
                            p_result_status     => k_result_status_fail,
                            p_result_code       => k_result_code_invalid_halo_code,
                            p_result_text       => 'HALO_CODE '''
                                             || c_rec.halo_code
                                             || ''' is invalid or cannot be found!',
                            p_bad_field         => 'HALO_CODE',
                            p_bad_value         => c_rec.halo_code
                        );
                    end if;

               -- Mark the previous record as replaced
                    update mpd_st_mfl tgt
                    set
                        replaced_date = v_created_date,
                        replaced_by = v_created_by
                    where
                        tgt.mpd_st_mfl_id = v_mfl_prev_id;

                    if v_operation_type = mpd_import_json.k_operation_type_nullify then   -- Nullify

                  -- Business Rule: Check if the MFL is used by any Products
                        select
                            count(1)
                        into v_count_usage
                        from
                                 mpd_mp mp
                            join gom_process_master gpm_mp on ( ( mp.master_id = gpm_mp.master_id )
                                                                and ( mp.revision = gpm_mp.revision )
                                                                and ( gpm_mp.current_revision = 1 )
                                                                and ( nvl(gpm_mp.master_deactivated, 0) = 0 ) )
                        where
                            mp.halo_code_mfl = v_halo_code;

                        if v_count_usage > 0 then
                     -- Raise Business Rule violation
                            log_msg_result(
                                p_msg_pk            => p_msg_pk,
                                p_entity_type_code  => k_entity_type_mfl,
                                p_operation_type    => c_rec.operation_type,
                                p_sender_local_code => v_sender_local_code,
                                p_halo_code_in      => v_halo_code,
                                p_halo_code_out     => null,
                                p_result_status     => k_result_status_fail,
                                p_result_code       => k_result_code_mfl_in_use,
                                p_result_text       => 'Cannot nullify MFL referenced by '
                                                 || to_char(v_count_usage)
                                                 || ' Products!',
                                p_bad_field         => 'OPERATION_TYPE',
                                p_bad_value         => v_halo_code
                            );

                        end if;  

                  -- This record shall be marked as nullified
                        v_nullified_date := v_created_date;
                        v_nullified_by := v_created_by;
                    end if;

            end case;
         
         -- Insert MFL record
         --LOG_DEBUG('IMPORT_MFL', 'Inserting record for Master_ID=' || v_master_id || ', Revision=' || v_revision);       
            insert into mpd_st_mfl tgt (
                tgt.mpd_st_mfl_id,
                tgt.halo_code,
                tgt.company_name,
                tgt.department,
                tgt.building,
                tgt.street,
                tgt.city,
                tgt.state,
                tgt.postcode,
                tgt.country_iso2_code,
                tgt.owner_org_id,
                tgt.created_date,
                tgt.created_by,
                tgt.nullified_date,
                tgt.nullified_by,
                tgt.deprecated_flag,
                tgt.sender_local_code,
                tgt.comment_mfl
            ) values ( v_mfl_id,                  -- MPD_ST_MFL_ID,
                       v_halo_code,               -- HALO_CODE,
                       c_rec.company_name,        -- COMPANY_NAME
                       c_rec.department,          -- DEPARTMENT
                       c_rec.building,            -- BUILDING
                       c_rec.street,              -- STREET
                       c_rec.city,                -- CITY
                       c_rec.state,               -- STATE
                       c_rec.postcode,            -- POSTCODE
                       c_rec.country_code,        -- COUNTRY_CODE
                       null,                      -- OWNER_ORG_ID,   -- TO DO
                       v_created_date,            -- CREATED_DATE,
                       v_created_by,              -- CREATED_BY,     -- TO DO
                       v_nullified_date,          -- NULLIFIED_DATE,
                       v_nullified_by,            -- NULLIFIED_BY,   -- TO DO
                       v_deprecated_flag,         -- DEPRECATED_FLAG,
                       c_rec.sender_local_code,   -- SENDER_LOCAL_CODE
                       c_rec.comment_mfl          -- COMMENT_MFL,
                        );

         -- Trigger event for new/updated/nullified MFL
            case c_rec.operation_type
                when mpd_import_json.k_operation_type_create then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (MFL_CREATED)...');
                    event_management.mfl_created(
                        p_mfl_id         => v_mfl_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_mfl,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'MFL Inserted successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_update then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (MFL_UPDATED)...');
                    event_management.mfl_updated(
                        p_mfl_id         => v_mfl_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_mfl,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'MFL Updated successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_nullify then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (MFL_NULLIFIED)...');
                    event_management.mfl_nullified(
                        p_mfl_id         => v_mfl_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_mfl,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'MFL Nullified successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

            end case;

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_mfl,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code,
                p_halo_code_out     => v_halo_code,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mfl;

    procedure import_mp_mpid (
        p_json_text  in clob,
        p_msg_pk     in number,
        p_mpd_mp_id  in number,
        p_mp_seq_num in number
    ) is
        v_mpd_st_source_id      number;
        v_prd_operation_type    number;
        v_prd_halo_code         mpd_mp.halo_code%type;
        v_prd_sender_local_code mpd_mp.sender_local_code%type;
    begin
        log_debug('IMPORT_MP_MPID', 'Processing p_MPD_MP_ID=' || p_mpd_mp_id);
        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.halo_code_source,
                src.mpid,
                src.sender_local_code,
                src.rn,
                src.prd_operation_type,
                src.prd_halo_code,
                src.prd_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        upper(trim(j.halo_code_source)) halo_code_source,
                        trim(j.mpid)                    mpid,
                        trim(j.sender_local_code)       sender_local_code,
                        row_number()
                        over(partition by j.seq_num1, j.halo_code_source, j.mpid
                             order by
                                 j.sender_local_code nulls last
                        )                               rn,  -- No duplicate MPIDs
                        j.prd_operation_type            prd_operation_type,
                        upper(trim(j.prd_halo_code))    prd_halo_code,
                        trim(j.prd_sender_local_code)   prd_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.MPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    prd_operation_type number path '$.OPERATION_TYPE',
                                    prd_halo_code varchar2 path '$.HALO_CODE',
                                    prd_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.MPIDs[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            mpid varchar2 path '$.MPID',
                                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                        )
                                )
                            )
                        j
                    where
                            j.seq_num1 = p_mp_seq_num
                        and j.mpid is not null
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_MP_MPID', 'Processing MPID=' || c_rec.mpid);
         
         -- Grab Substance level vars for log
            v_prd_operation_type := c_rec.prd_operation_type;
            v_prd_halo_code := c_rec.prd_halo_code;
            v_prd_sender_local_code := c_rec.prd_sender_local_code;
         
         -- Translations: source lookup
            v_mpd_st_source_id := mpd_lookups.get_source_id(c_rec.halo_code_source);
         

         -- Business Rule:  Check the HALO_CODE_SOURCE is present
            if c_rec.halo_code_source is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => v_prd_operation_type,
                    p_sender_local_code => v_prd_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_mpd_st_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => v_prd_operation_type,
                    p_sender_local_code => v_prd_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE code '
                                     || c_rec.halo_code_source
                                     || ' is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Insert the record
            insert into mpd_mp_mpid tgt (
                mpd_mp_mpid_id,
                mpd_mp_id,
                mpd_st_source_id,
                public_mpid,
                sender_local_code
            ) values ( seq_mpd_mp_mpid_pk.nextval,   -- MPD_MP_MPID_ID,
                       p_mpd_mp_id,                  -- MPD_MP_ID,
                       v_mpd_st_source_id,           -- MPD_ST_SOURCE_ID -- Needs decode!
                       c_rec.mpid,                   -- PUBLIC_MPID,
                       c_rec.sender_local_code       -- SENDER_LOCAL_CODE
                        );

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_product,
                p_operation_type    => v_prd_operation_type,
                p_sender_local_code => v_prd_sender_local_code,
                p_halo_code_in      => v_prd_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mp_mpid;

    procedure import_mp_atc (
        p_json_text  in clob,
        p_msg_pk     in number,
        p_mpd_mp_id  in number,
        p_mp_seq_num in number
    ) is

        v_mpd_st_atc_id         mpd_mp_atc.mpd_st_atc_id%type;
        v_prd_operation_type    number;
        v_prd_halo_code         mpd_mp.halo_code%type;
        v_prd_sender_local_code mpd_mp.sender_local_code%type;
    begin
        log_debug('IMPORT_MP_ATC',
                  'BEGIN Processing p_MPD_MP_ID='
                  || to_char(p_mpd_mp_id)
                  || ', p_MP_Seq_Num='
                  || to_char(p_mp_seq_num));

        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.atc_code,
                src.sender_local_code,
                src.rn,
                src.prd_operation_type,
                src.prd_halo_code
            --SRC.PRD_SENDER_LOCAL_CODE
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        trim(j.atc_code)             atc_code,
                        trim(j.sender_local_code)    sender_local_code,
                        row_number()
                        over(partition by j.seq_num1, j.atc_code
                             order by
                                 j.sender_local_code nulls last
                        )                            rn,  -- No duplicate ATC
                        j.prd_operation_type         prd_operation_type,
                        upper(trim(j.prd_halo_code)) prd_halo_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.MPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    prd_operation_type number path '$.OPERATION_TYPE',
                                    prd_halo_code varchar2 path '$.HALO_CODE',
                                    nested path '$.MP_ATC[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            atc_code varchar2 path '$.ATC_CODE',
                                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                        )
                                )
                            )
                        j
                    where
                            j.seq_num1 = p_mp_seq_num
                        and j.atc_code is not null
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_MP_ATC', 'Processing ATC_CODE=' || c_rec.atc_code);
         
         -- Grab Substance level vars for log
            v_prd_operation_type := c_rec.prd_operation_type;
            v_prd_halo_code := c_rec.prd_halo_code;
         --v_prd_sender_local_code := c_rec.PRD_SENDER_LOCAL_CODE;

         -- Resolve codes
            v_mpd_st_atc_id := mpd_lookups.get_atc_id(p_atc_code => c_rec.atc_code);

         -- Business Rule:  Check that the ATC Code is present!
            if ( c_rec.atc_code is null ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.prd_operation_type,
                    p_sender_local_code => c_rec.sender_local_code,
                    p_halo_code_in      => c_rec.atc_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_atc_code,
                    p_result_text       => 'ATC_CODE is missing!',
                    p_bad_field         => 'ATC_CODE',
                    p_bad_value         => c_rec.atc_code
                );
            end if;

         -- Business Rule:  Check that the ATC Code is valid!
            if (
                ( c_rec.atc_code is not null )
                and ( v_mpd_st_atc_id is null )
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.prd_operation_type,
                    p_sender_local_code => c_rec.sender_local_code,
                    p_halo_code_in      => c_rec.atc_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_atc_code,
                    p_result_text       => 'ATC_CODE is invalid!',
                    p_bad_field         => 'ATC_CODE',
                    p_bad_value         => c_rec.atc_code
                );
            end if;
         
         -- Insert the record
            insert into mpd_mp_atc tgt (
                mpd_mp_atc_id,
                mpd_mp_id,
                mpd_st_atc_id,
                atc_code,
                sender_local_code
            ) values ( seq_mpd_mp_atc_pk.nextval,   -- MPD_MP_ATC_ID,
                       p_mpd_mp_id,                 -- MPD_MP_ID,
                       v_mpd_st_atc_id,             -- MPD_ST_ATC_ID
                       c_rec.atc_code,              -- PUBLIC_ATC,
                       c_rec.sender_local_code      -- SENDER_LOCAL_CODE
                        );

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_product,
                p_operation_type    => v_prd_operation_type,
                p_sender_local_code => v_prd_sender_local_code,
                p_halo_code_in      => v_prd_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mp_atc;

    procedure import_mp_ind (
        p_json_text  in clob,
        p_msg_pk     in number,
        p_mpd_mp_id  in number,
        p_mp_seq_num in number
    ) is
        v_meddra_check          number;
        v_prd_operation_type    number;
        v_prd_halo_code         mpd_mp.halo_code%type;
        v_prd_sender_local_code mpd_mp.sender_local_code%type;
    begin
        log_debug('IMPORT_MP_IND',
                  'BEGIN Processing p_MPD_MP_ID=' || to_char(p_mpd_mp_id));
        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.meddra_version,
                src.meddra_level,
                src.meddra_code,
                src.sender_local_code,
                src.rn,
                src.prd_operation_type,
                src.prd_halo_code,
                src.prd_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        trim(j.meddra_version)        meddra_version,
                        trim(j.meddra_level)          meddra_level,
                        trim(j.meddra_code)           meddra_code,
                        trim(j.sender_local_code)     sender_local_code,
                        row_number()
                        over(partition by j.seq_num1, j.meddra_code
                             order by
                                 j.sender_local_code nulls last
                        )                             rn,  -- No duplicate MEDDRA_CODE
                        j.prd_operation_type          prd_operation_type,
                        upper(trim(j.prd_halo_code))  prd_halo_code,
                        trim(j.prd_sender_local_code) prd_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.MPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    prd_operation_type number path '$.OPERATION_TYPE',
                                    prd_halo_code varchar2 path '$.HALO_CODE',
                                    prd_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.MP_INDs[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            meddra_version varchar2 path '$.MEDDRA_VERSION',
                                            meddra_level varchar2 path '$.MEDDRA_LEVEL',
                                            meddra_code varchar2 path '$.MEDDRA_CODE',
                                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                        )
                                )
                            )
                        j
                    where
                            j.seq_num1 = p_mp_seq_num
                        and j.meddra_code is not null
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_MP_IND', 'Processing MEDDRA_CODE=' || c_rec.meddra_code);
         
         -- Grab Substance level vars for log
            v_prd_operation_type := c_rec.prd_operation_type;
            v_prd_halo_code := c_rec.prd_halo_code;
            v_prd_sender_local_code := c_rec.prd_sender_local_code;

         -- Business Rule:  Check that the MedDRA Version is present!
            if ( c_rec.meddra_version is null ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.prd_operation_type,
                    p_sender_local_code => c_rec.sender_local_code,
                    p_halo_code_in      => c_rec.prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_meddra_version,
                    p_result_text       => 'MEDDRA_VERSION is missing!',
                    p_bad_field         => 'MEDDRA_VERSION',
                    p_bad_value         => c_rec.meddra_version
                );
            end if;

         -- Business Rule:  Check that the MedDRA Code is present!
            if ( c_rec.meddra_code is null ) then
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.prd_operation_type,
                    p_sender_local_code => c_rec.sender_local_code,
                    p_halo_code_in      => c_rec.prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_meddra_code,
                    p_result_text       => 'MEDDRA_CODE is missing!',
                    p_bad_field         => 'MEDDRA_CODE',
                    p_bad_value         => c_rec.meddra_code
                );
            end if;

         -- Business Rule:  Check that the MedDRA Code is valid!
            v_meddra_check := mpd_lookups.validate_meddra(c_rec.meddra_version, c_rec.meddra_level, c_rec.meddra_code);

            if (
                ( c_rec.meddra_code is not null )
                and ( nvl(v_meddra_check, 0) = 0 )
            ) then
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.prd_operation_type,
                    p_sender_local_code => c_rec.sender_local_code,
                    p_halo_code_in      => c_rec.prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_meddra_code,
                    p_result_text       => 'The MedDRA Version ('
                                     || c_rec.meddra_version
                                     || '), Level ('
                                     || c_rec.meddra_level
                                     || ') and Code ('
                                     || c_rec.meddra_code
                                     || ') combination specified is invalid!',
                    p_bad_field         => 'MEDDRA_CODE',
                    p_bad_value         => c_rec.meddra_code
                );
            end if;

         -- Business Rule:  Check that the MedDRA Level is present!  (warning)
            if ( c_rec.meddra_level is null ) then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.prd_operation_type,
                    p_sender_local_code => c_rec.sender_local_code,
                    p_halo_code_in      => c_rec.prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_meddra_level,
                    p_result_text       => 'The MedDRA Level was not specified in MEDDRA_LEVEL!',
                    p_bad_field         => 'MEDDRA_LEVEL',
                    p_bad_value         => c_rec.meddra_level
                );
            end if;

         
         -- Insert the record
            insert into mpd_mp_ind tgt (
                mpd_mp_ind_id,
                mpd_mp_id,
                meddra_version,
                meddra_level,
                meddra_code,
                sender_local_code
            ) values ( seq_mpd_mp_ind_pk.nextval,   -- MPD_MP_IND_ID,
                       p_mpd_mp_id,                 -- MPD_MP_ID,
                       c_rec.meddra_version,        -- MEDDRA_VERSION,
                       c_rec.meddra_level,          -- MEDDRA_LEVEL
                       c_rec.meddra_code,           -- MEDDRA_CODE
                       c_rec.sender_local_code      -- SENDER_LOCAL_CODE
                        );

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_product,
                p_operation_type    => v_prd_operation_type,
                p_sender_local_code => v_prd_sender_local_code,
                p_halo_code_in      => v_prd_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mp_ind;

    procedure import_mp_prev_dev_prd (
        p_json_text  in clob,
        p_msg_pk     in number,
        p_mpd_mp_id  in number,
        p_mp_seq_num in number
    ) is

        v_prd_operation_type number;
        v_prd_halo_code      mpd_mp.halo_code%type;
        v_mpd_st_source_id   mpd_mp_prev_dev_prd.mpd_st_source_id%type;
        v_sender_local_code  mpd_mp_prev_dev_prd.sender_local_code%type;
    begin
        log_debug('IMPORT_MP_PREV_DEV_PRD',
                  'BEGIN Processing p_MPD_MP_ID=' || to_char(p_mpd_mp_id));
        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.halo_code_source,
                src.other_mpdid,
                src.other_mpdid_type,
                src.sender_local_code,
                src.rn,
                src.prd_operation_type,
                src.prd_halo_code,
                src.prd_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        upper(trim(j.halo_code_source)) halo_code_source,
                        upper(trim(j.other_mpdid))      other_mpdid,
                        upper(trim(j.other_mpdid_type)) other_mpdid_type,
                        trim(j.sender_local_code)       sender_local_code,
                        row_number()
                        over(partition by j.seq_num1, j.other_mpdid
                             order by
                                 j.sender_local_code nulls last
                        )                               rn,  -- No duplicate HALO_CODE
                        j.prd_operation_type            prd_operation_type,
                        upper(trim(j.prd_halo_code))    prd_halo_code,
                        trim(j.prd_sender_local_code)   prd_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.MPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    prd_operation_type number path '$.OPERATION_TYPE',
                                    prd_halo_code varchar2 path '$.HALO_CODE',
                                    prd_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.PREV_DEV_PRDs[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                                            other_mpdid varchar2 path '$.OTHER_MPDID',
                                            other_mpdid_type varchar2 path '$.OTHER_MPDID_TYPE',
                                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                        )
                                )
                            )
                        j
                    where
                            j.seq_num1 = p_mp_seq_num
                        and j.other_mpdid is not null
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_MP_PREV_DEV_PRD', 'Processing OTHER_MPDID=' || c_rec.other_mpdid);
         
         -- Grab Substance level vars for log
            v_prd_operation_type := c_rec.prd_operation_type;
            v_prd_halo_code := c_rec.prd_halo_code;
            v_sender_local_code := c_rec.prd_sender_local_code;
         
         -- Translations / lookups
            v_mpd_st_source_id := mpd_lookups.get_source_id(p_halo_code => c_rec.halo_code_source);
         

         -- Translations: source lookup
            if c_rec.halo_code_source is not null then
                v_mpd_st_source_id := mpd_lookups.get_source_id(c_rec.halo_code_source);
            else
            -- Business Rule:  Check the HALO_CODE_SOURCE is present (if not, warn only)
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => v_prd_operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_mpd_st_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => v_prd_operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Insert the record
            insert into mpd_mp_prev_dev_prd tgt (
                mpd_mp_prev_dev_prd_id,
                mpd_mp_id,
                mpd_st_source_id,
                other_mpdid,
                other_mpdid_type,
                sender_local_code
            ) values ( seq_mpd_mp_prev_dev_prd_pk.nextval,   -- MPD_MP_PREV_DEV_PRD_ID,
                       p_mpd_mp_id,                          -- MPD_MP_ID,
                       v_mpd_st_source_id,                   -- MPD_ST_SOURCE_ID
                       c_rec.other_mpdid,                    -- OTHER_MPDID,
                       c_rec.other_mpdid_type,               -- OTHER_MPDID_TYPE,
                       v_sender_local_code                   -- SENDER_LOCAL_CODE
                        );

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_product,
                p_operation_type    => v_prd_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_prd_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mp_prev_dev_prd;

    procedure import_mp_package (
        p_json_text  in clob,
        p_msg_pk     in number,
        p_mpd_mp_id  in number,
        p_mp_seq_num in number
    ) is
        v_prd_operation_type    number;
        v_prd_halo_code         mpd_mp.halo_code%type;
        v_prd_sender_local_code mpd_mp.sender_local_code%type;
    begin
        log_debug('IMPORT_MP_PACKAGE',
                  'Processing p_MPD_MP_ID=' || to_char(p_mpd_mp_id));
        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.package_description,
                src.pcid,
                src.baid1,
                src.baid2,
                src.serial_number,
                src.sender_local_code,
                src.rn,
                src.prd_operation_type,
                src.prd_halo_code,
                src.prd_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        trim(j.package_description)   package_description,
                        trim(j.pcid)                  pcid,
                        trim(j.baid1)                 baid1,
                        trim(j.baid2)                 baid2,
                        trim(j.serial_number)         serial_number,
                        trim(j.sender_local_code)     sender_local_code,
                        row_number()
                        over(partition by j.seq_num1,
                                   trim(j.package_description)
                             order by
                                 trim(j.sender_local_code) nulls last
                        )                             rn,  -- No duplicate PACKAGE
                        j.prd_operation_type          prd_operation_type,
                        upper(trim(j.prd_halo_code))  prd_halo_code,
                        trim(j.prd_sender_local_code) prd_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.MPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    prd_operation_type number path '$.OPERATION_TYPE',
                                    prd_halo_code varchar2 path '$.HALO_CODE',
                                    prd_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.MP_PACKAGES[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            package_description varchar2 path '$.PACKAGE_DESCRIPTION',
                                            pcid varchar2 path '$.PCID',
                                            baid1 varchar2 path '$.BAID1',
                                            baid2 varchar2 path '$.BAID2',
                                            serial_number varchar2 path '$.SERIAL_NUMBER',
                                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                        )
                                )
                            )
                        j
                    where
                            j.seq_num1 = p_mp_seq_num
                        and j.package_description is not null
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_MP_PACKAGE', 'Processing PACKAGE_DESCRIPTION=' || c_rec.package_description);
         
         -- Grab Substance level vars for log
            v_prd_operation_type := c_rec.prd_operation_type;
            v_prd_halo_code := c_rec.prd_halo_code;
            v_prd_sender_local_code := c_rec.prd_sender_local_code;
         
         -- Insert the record
            insert into mpd_mp_package tgt (
                mpd_mp_package_id,
                mpd_mp_id,
                package_description,
                pcid,
                baid1,
                baid2,
                serial_number,
                sender_local_code
            ) values ( seq_mpd_mp_package_pk.nextval,   -- MPD_MP_PACKAGE_ID,
                       p_mpd_mp_id,                     -- MPD_MP_ID,
                       c_rec.package_description,       -- PACKAGE_DESCRIPTION,
                       c_rec.pcid,                      -- PCID,
                       c_rec.baid1,                     -- BAID1,
                       c_rec.baid2,                     -- BAID2,
                       c_rec.serial_number,             -- SERIAL_NUMBER,
                       c_rec.sender_local_code          -- SENDER_LOCAL_CODE
                        );

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_product,
                p_operation_type    => v_prd_operation_type,
                p_sender_local_code => v_prd_sender_local_code,
                p_halo_code_in      => v_prd_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mp_package;
   
--   PROCEDURE IMPORT_MP_CUSTOM_FIELDS (p_JSON_Text IN CLOB, p_MPD_MP_ID IN NUMBER, p_MP_Seq_Num IN NUMBER) IS
--   
--      v_master_id   NUMBER;
--      v_revision    NUMBER;
--
--   BEGIN
--      LOG_DEBUG('IMPORT_MP_CUSTOM_FIELDS', 'BEGIN');
--
--      -- Get Master + Revision
--      SELECT MASTER_ID, REVISION
--      INTO   v_master_id, v_revision
--      FROM   MPD_MP MP
--      WHERE  MP.MPD_MP_ID = p_MPD_MP_ID;
--
--      LOG_DEBUG('IMPORT_MP_CUSTOM_FIELDS', 'Processing p_MPD_MP_ID=' || p_MPD_MP_ID);
--      FOR c_rec IN
--      (
--         SELECT
--            SRC.SEQ_NUM1,
--            SRC.SEQ_NUM2,
--            SRC.HALO_CODE_SOURCE,
--            SRC.MPID,
--            SRC.SENDER_LOCAL_CODE,
--            SRC.RN
--         FROM
--         (
--            SELECT J.SEQ_NUM1,
--                   J.SEQ_NUM2,
--                   UPPER(TRIM(J.HALO_CODE_SOURCE))   HALO_CODE_SOURCE,
--                   TRIM(J.SENDER_LOCAL_CODE)         SENDER_LOCAL_CODE,
--                   ROW_NUMBER() OVER (PARTITION BY J.SEQ_NUM1, J.HALO_CODE_SOURCE, J.MPID ORDER BY J.SENDER_LOCAL_CODE NULLS LAST) RN  -- No duplicate MPIDs
--            FROM   JSON_TABLE
--            (
--               p_JSON_Text, '$.HALO_message.MPD_entities.MPS[*]'
--               COLUMNS
--               (
--                  SEQ_NUM1 FOR ORDINALITY,
--                  NESTED PATH '$.MP_CUSTOM_FIELDS[*]'
--                  COLUMNS
--                  (
--                     SEQ_NUM2 FOR ORDINALITY,
--                     MPID                VARCHAR2 PATH '$.MPID',
--                     SENDER_LOCAL_CODE   VARCHAR2 PATH '$.SENDER_LOCAL_CODE'
--                  )
--               )
--            ) J
--            WHERE J.SEQ_NUM1 = p_MP_seq_num
--            AND   J.MPID IS NOT NULL
--         ) SRC
--         WHERE SRC.RN = 1
--      )
--      LOOP
--         LOG_DEBUG ('IMPORT_MP_CUSTOM_FIELDS', 'Processing MPID=' || c_rec.MPID);
--         
--         
--         -- Insert the record
--         INSERT
--         INTO  GOM_MASTER_METADATA TGT
--         (
--            TGT.ID,
--            TGT.MASTER_ID,
--            TGT.CREATE_TIME,
--            TGT.DATAELEMENT_ID,
--            TGT.DATAELEMENT_NAME,
--            TGT.SCORE,
--            TGT.SCORE_TYPE,
--            TGT.VERIFIED_STATE,
--            TGT.VERIFIED_BY_USER,
--            TGT.REASON_DESCRIPTION,
--            TGT.REASON_ID,
--            TGT.VERIFIED_LASTCHANGED_TIME,
--            TGT.SEQ1,
--            TGT.SEQ2,
--            TGT.DATAELEMENT_VALUE,
--            TGT.CONFIDENCE_SCORE
--         )
--         VALUES
--         (
--            GOM_MASTER_METADATA_SEQ.nextVal,
--            v_master_id,
--            v_revision,
--            CURRENT_TIMESTAMP,
--            SRC.DATAELEMENT_ID,
--            SRC.DATAELEMENT_NAME,
--            SRC.SCORE,
--            3,   -- SCORE_TYPE,
--            SRC.VERIFIED_STATE,
--            SRC.VERIFIED_BY_USER,
--            SRC.REASON_DESCRIPTION,
--            SRC.REASON_ID,
--            SRC.VERIFIED_LASTCHANGED_TIME,
--            SRC.SEQ1,
--            SRC.SEQ2,
--            SRC.DATAELEMENT_VALUE,
--            SRC.CONFIDENCE_SCORE
--         );
--         
--      END LOOP;
--      
--   EXCEPTION
--      WHEN OTHERS THEN
--         -- Log Error
--         LOG_ERROR ('IMPORT_MP_CUSTOM_FIELDS', 'Unhandled exception: ' || SQLERRM || CHR (13) || CHR (10) || DBMS_UTILITY.FORMAT_ERROR_BACKTRACE());
--         RAISE;      
--   END IMPORT_MP_CUSTOM_FIELDS;

    procedure import_mp_pp_phpid (
        p_json_text    in clob,
        p_msg_pk       in number,
        p_mpd_mp_id    in number,
        p_mpd_mp_pp_id in number,
        p_mp_seq_num   in number,
        p_pp_seq_num   in number
    ) is
        v_prd_operation_type    number;
        v_prd_halo_code         mpd_mp.halo_code%type;
        v_prd_sender_local_code mpd_mp.sender_local_code%type;
    begin
        log_debug('IMPORT_MP_PP_PHPID',
                  'BEGIN Processing p_MPD_MP_ID='
                  || to_char(p_mpd_mp_id)
                  || ', p_MPD_MP_PP_ID='
                  || to_char(p_mpd_mp_pp_id));

        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.seq_num3,
                src.phpid,
                src.rn,
                src.prd_operation_type,
                src.prd_halo_code,
                src.prd_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        j.seq_num3,
                        trim(j.phpid)                 phpid,
                   --ROW_NUMBER() OVER (PARTITION BY J.SEQ_NUM1, TRIM(J.PP_DESCRIPTION) ORDER BY TRIM(J.SENDER_LOCAL_CODE) NULLS LAST) RN  -- No duplicate PP
                        1                             rn,
                        j.prd_operation_type          prd_operation_type,
                        upper(trim(j.prd_halo_code))  prd_halo_code,
                        trim(j.prd_sender_local_code) prd_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.MPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    prd_operation_type number path '$.OPERATION_TYPE',
                                    prd_halo_code varchar2 path '$.HALO_CODE',
                                    prd_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.MP_PPS[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            nested path '$.PHPIDS[*]'
                                                columns (
                                                    seq_num3 for ordinality,
                                                    phpid integer path '$[*]'
                                                )
                                        )
                                )
                            )
                        j
                    where
                            j.seq_num1 = p_mp_seq_num
                        and j.seq_num2 = p_pp_seq_num
            --AND   J.PP_DESCRIPTION IS NOT NULL
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_MP_PP_PHPID', 'Processing PHPID=' || c_rec.phpid);
         
         -- Grab Substance level vars for log
            v_prd_operation_type := c_rec.prd_operation_type;
            v_prd_halo_code := c_rec.prd_halo_code;
            v_prd_sender_local_code := c_rec.prd_sender_local_code;
         
         -- Insert the record
            insert into mpd_mp_pp_phpid tgt (
                mpd_mp_pp_phpid_id,
                mpd_mp_pp_id,
                mpd_st_source_id,
                public_phpid
            --SENDER_LOCAL_CODE
            ) values ( seq_mpd_mp_pp_phpid_pk.nextval,   -- MPD_MP_PP_ID,
                       p_mpd_mp_pp_id,                   -- MPD_MP_PP_ID,
                       null,                             -- MPD_ST_SOURCE_ID
                       c_rec.phpid                       -- PUBLIC_PHPID
            --c_rec.SENDER_LOCAL_CODE           -- SENDER_LOCAL_CODE
                        );

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_product,
                p_operation_type    => v_prd_operation_type,
                p_sender_local_code => v_prd_sender_local_code,
                p_halo_code_in      => v_prd_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mp_pp_phpid;

    procedure import_mp_pp_roa (
        p_json_text    in clob,
        p_msg_pk       in number,
        p_mpd_mp_id    in number,
        p_mpd_mp_pp_id in number,
        p_mp_seq_num   in number,
        p_pp_seq_num   in number
    ) is
        v_admin_route_fk        number;
        v_prd_operation_type    number;
        v_prd_halo_code         mpd_mp.halo_code%type;
        v_prd_sender_local_code mpd_mp.sender_local_code%type;
    begin
        log_debug('IMPORT_MP_PP_ROA',
                  'BEGIN Processing p_MPD_MP_ID='
                  || to_char(p_mpd_mp_id)
                  || ', p_MPD_MP_PP_ID='
                  || to_char(p_mpd_mp_pp_id));

        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.seq_num3,
                src.halo_code_admin_route,
                src.rn,
                src.prd_operation_type,
                src.prd_halo_code,
                src.prd_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        j.seq_num3,
                        upper(trim(j.halo_code_admin_route)) halo_code_admin_route,
                   --ROW_NUMBER() OVER (PARTITION BY J.SEQ_NUM1, TRIM(J.PP_DESCRIPTION) ORDER BY TRIM(J.SENDER_LOCAL_CODE) NULLS LAST) RN  -- No duplicate PP
                        1                                    rn,
                        j.prd_operation_type                 prd_operation_type,
                        upper(trim(j.prd_halo_code))         prd_halo_code,
                        trim(j.prd_sender_local_code)        prd_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.MPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    prd_operation_type number path '$.OPERATION_TYPE',
                                    prd_halo_code varchar2 path '$.HALO_CODE',
                                    prd_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.MP_PPS[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            nested path '$.ROAS[*]'
                                                columns (
                                                    seq_num3 for ordinality,
                                                    halo_code_admin_route varchar2 path '$[*]'
                                                )
                                        )
                                )
                            )
                        j
                    where
                            j.seq_num1 = p_mp_seq_num
                        and j.seq_num2 = p_pp_seq_num
            --AND   J.PP_DESCRIPTION IS NOT NULL
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_MP_PP_ROA', 'Processing ROA HALO_CODE=' || c_rec.halo_code_admin_route);
         
         -- Grab Substance level vars for log
            v_prd_operation_type := c_rec.prd_operation_type;
            v_prd_halo_code := c_rec.prd_halo_code;
            v_prd_sender_local_code := c_rec.prd_sender_local_code;
         
         -- Look up the Admin Route
            v_admin_route_fk := mpd_lookups.get_admin_route_id(c_rec.halo_code_admin_route);

         -- Business Rule:  Check that the Admin Route is present!
            if ( c_rec.halo_code_admin_route is null ) then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => v_prd_operation_type,
                    p_sender_local_code => v_prd_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_halo_code_admin_route,
                    p_result_text       => 'The Admin Route was not specified in HALO_CODE_ADMIN_ROUTE!',
                    p_bad_field         => 'HALO_CODE_ADMIN_ROUTE',
                    p_bad_value         => c_rec.halo_code_admin_route
                );
            end if;

         -- Business Rule:  Check that the Admin Route is valid!
            if (
                ( c_rec.halo_code_admin_route is not null )
                and ( v_admin_route_fk is null )
            ) then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => v_prd_operation_type,
                    p_sender_local_code => v_prd_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_admin_route,
                    p_result_text       => 'The Admin Route HALO_CODE specified is invalid!',
                    p_bad_field         => 'HALO_CODE_ADMIN_ROUTE',
                    p_bad_value         => c_rec.halo_code_admin_route
                );
            end if;

         
         -- Insert the record
            insert into mpd_mp_pp_roa tgt (
                mpd_mp_pp_roa_id,
                mpd_mp_pp_id,
                mpd_st_admin_route_id
            --SENDER_LOCAL_CODE             -- Not possible to populate because the cursor assumes ROAS[] is an array of HALO_CODE
            ) values ( seq_mpd_mp_pp_roa_pk.nextval,   -- MPD_MP_PP_ROA_ID,
                       p_mpd_mp_pp_id,                 -- MPD_MP_PP_ID,
                       v_admin_route_fk                -- MPD_ADMIN_ROUTE_ID
            --c_rec.SENDER_LOCAL_CODE         -- SENDER_LOCAL_CODE
                        );

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_product,
                p_operation_type    => v_prd_operation_type,
                p_sender_local_code => v_prd_sender_local_code,
                p_halo_code_in      => v_prd_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mp_pp_roa;

    procedure import_mp_pp_ing (
        p_json_text    in clob,
        p_msg_pk       in number,
        p_mpd_mp_id    in number,
        p_mpd_mp_pp_id in number,
        p_mp_seq_num   in number,
        p_pp_seq_num   in number
    ) is

        v_substance_fk                number;
        v_ing_role_fk                 number;
        v_concentration_type_fk       number;
        v_low_amount_numer_prefix_id  number;
        v_low_amount_denom_prefix_id  number;
        v_high_amount_numer_prefix_id number;
        v_high_amount_denom_prefix_id number;
        v_low_amount_numer_unit_id    number;
        v_low_amount_denom_unit_id    number;
        v_high_amount_numer_unit_id   number;
        v_high_amount_denom_unit_id   number;
        v_prd_operation_type          number;
        v_prd_halo_code               mpd_mp.halo_code%type;
        v_prd_sender_local_code       mpd_mp.sender_local_code%type;
    begin
        log_debug('IMPORT_MP_PP_ING',
                  'BEGIN Processing p_MPD_MP_ID='
                  || to_char(p_mpd_mp_id)
                  || ', p_MPD_MP_PP_ID='
                  || to_char(p_mpd_mp_pp_id));

        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.seq_num3,
                src.halo_code_substance,
                src.ingredient_role,
                src.concentration_type,
                src.low_amount_numer_value,
                src.low_amount_numer_prefix,
                src.low_amount_numer_unit,
                src.low_amount_denom_value,
                src.low_amount_denom_prefix,
                src.low_amount_denom_unit,
                src.high_amount_numer_value,
                src.high_amount_numer_prefix,
                src.high_amount_numer_unit,
                src.high_amount_denom_value,
                src.high_amount_denom_prefix,
                src.high_amount_denom_unit,
                src.sender_local_code,
                src.rn,
                src.prd_operation_type,
                src.prd_halo_code,
                src.prd_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        j.seq_num3,
                        upper(trim(j.halo_code_substance))                        halo_code_substance,
                        upper(trim(j.ingredient_role))                            ingredient_role,
                        halo_db_util.supertrim_inside(j.low_amount_numer_value)   low_amount_numer_value,   -- Dont upper!
                        halo_db_util.supertrim_inside(j.low_amount_numer_prefix)  low_amount_numer_prefix,   -- Dont upper!
                        halo_db_util.supertrim_inside(j.low_amount_numer_unit)    low_amount_numer_unit,   -- Dont upper!
                        halo_db_util.supertrim_inside(j.low_amount_denom_value)   low_amount_denom_value,   -- Dont upper!
                        halo_db_util.supertrim_inside(j.low_amount_denom_prefix)  low_amount_denom_prefix,   -- Dont upper!
                        halo_db_util.supertrim_inside(j.low_amount_denom_unit)    low_amount_denom_unit,   -- Dont upper!
                        halo_db_util.supertrim_inside(j.high_amount_numer_value)  high_amount_numer_value,   -- Dont upper!
                        halo_db_util.supertrim_inside(j.high_amount_numer_prefix) high_amount_numer_prefix,   -- Dont upper!
                        halo_db_util.supertrim_inside(j.high_amount_numer_unit)   high_amount_numer_unit,   -- Dont upper!
                        halo_db_util.supertrim_inside(j.high_amount_denom_value)  high_amount_denom_value,   -- Dont upper!
                        halo_db_util.supertrim_inside(j.high_amount_denom_prefix) high_amount_denom_prefix,   -- Dont upper!
                        halo_db_util.supertrim_inside(j.high_amount_denom_unit)   high_amount_denom_unit,   -- Dont upper!
                        halo_db_util.supertrim_inside(j.concentration_type)       concentration_type,   -- Dont upper!
                        trim(j.sender_local_code)                                 sender_local_code,
                        row_number()
                        over(partition by j.seq_num1,
                                          j.seq_num2,
                                   trim(j.halo_code_substance)
                             order by
                                 trim(j.sender_local_code) nulls last
                        )                                                         rn,  -- No duplicate Ingredient
                        j.prd_operation_type                                      prd_operation_type,
                        upper(trim(j.prd_halo_code))                              prd_halo_code,
                        trim(j.prd_sender_local_code)                             prd_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.MPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    prd_operation_type number path '$.OPERATION_TYPE',
                                    prd_halo_code varchar2 path '$.HALO_CODE',
                                    prd_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.MP_PPS[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            nested path '$.INGREDIENTS[*]'
                                                columns (
                                                    seq_num3 for ordinality,
                                                    halo_code_substance varchar2 path '$.HALO_CODE_SUBSTANCE',
                                                    ingredient_role varchar2 path '$.INGREDIENT_ROLE',
                                                    concentration_type varchar2 path '$.CONCENTRATION_TYPE',
                                                    low_amount_numer_value varchar2 path '$.LOW_AMOUNT_NUMER_VALUE',
                                                    low_amount_numer_prefix varchar2 path '$.LOW_AMOUNT_NUMER_PREFIX',
                                                    low_amount_numer_unit varchar2 path '$.LOW_AMOUNT_NUMER_UNIT',
                                                    low_amount_denom_value varchar2 path '$.LOW_AMOUNT_DENOM_VALUE',
                                                    low_amount_denom_prefix varchar2 path '$.LOW_AMOUNT_DENOM_PREFIX',
                                                    low_amount_denom_unit varchar2 path '$.LOW_AMOUNT_DENOM_UNIT',
                                                    high_amount_numer_value varchar2 path '$.HIGH_AMOUNT_NUMER_VALUE',
                                                    high_amount_numer_prefix varchar2 path '$.HIGH_AMOUNT_NUMER_PREFIX',
                                                    high_amount_numer_unit varchar2 path '$.HIGH_AMOUNT_NUMER_UNIT',
                                                    high_amount_denom_value varchar2 path '$.HIGH_AMOUNT_DENOM_VALUE',
                                                    high_amount_denom_prefix varchar2 path '$.HIGH_AMOUNT_DENOM_PREFIX',
                                                    high_amount_denom_unit varchar2 path '$.HIGH_AMOUNT_DENOM_UNIT',
                                                    sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                                )
                                        )
                                )
                            )
                        j
                    where
                            j.seq_num1 = p_mp_seq_num
                        and j.seq_num2 = p_pp_seq_num
            --AND   J.PP_DESCRIPTION IS NOT NULL
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_MP_PP_ING', 'Processing ING HALO_CODE_SUBSTANCE='
                                          || c_rec.halo_code_substance
                                          || ' having INGREDIENT_ROLE='
                                          || c_rec.ingredient_role);
         
         -- Grab Substance level vars for log
            v_prd_operation_type := c_rec.prd_operation_type;
            v_prd_halo_code := c_rec.prd_halo_code;
            v_prd_sender_local_code := c_rec.prd_sender_local_code;
         
         -- Lookups
            v_substance_fk := mpd_lookups.get_substance_id(c_rec.halo_code_substance);
            v_ing_role_fk := mpd_lookups.get_ing_role_id(c_rec.ingredient_role);
            v_low_amount_numer_prefix_id := mpd_lookups.get_concentration_prefix_id(c_rec.low_amount_numer_prefix);
            v_low_amount_numer_unit_id := mpd_lookups.get_concentration_unit_id(c_rec.low_amount_numer_unit);
            v_low_amount_denom_prefix_id := mpd_lookups.get_concentration_prefix_id(c_rec.low_amount_denom_prefix);
            v_low_amount_denom_unit_id := mpd_lookups.get_concentration_unit_id(c_rec.low_amount_denom_unit);
            v_high_amount_numer_prefix_id := mpd_lookups.get_concentration_prefix_id(c_rec.high_amount_numer_prefix);
            v_high_amount_numer_unit_id := mpd_lookups.get_concentration_unit_id(c_rec.high_amount_numer_unit);
            v_high_amount_denom_prefix_id := mpd_lookups.get_concentration_prefix_id(c_rec.high_amount_denom_prefix);
            v_high_amount_denom_unit_id := mpd_lookups.get_concentration_unit_id(c_rec.high_amount_denom_unit);
            v_concentration_type_fk := mpd_lookups.get_concentration_type_id(c_rec.concentration_type);

         -- Business Rule:  Check that the Substance is present!
            if ( c_rec.halo_code_substance is null ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.prd_operation_type,
                    p_sender_local_code => v_prd_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_halo_code_substance,
                    p_result_text       => 'HALO_CODE_SUBSTANCE is missing!',
                    p_bad_field         => 'HALO_CODE_SUBSTANCE',
                    p_bad_value         => c_rec.halo_code_substance
                );
            end if;

         -- Business Rule:  Check that the Substance is valid!
            if (
                ( c_rec.halo_code_substance is not null )
                and ( v_substance_fk is null )
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.prd_operation_type,
                    p_sender_local_code => v_prd_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_substance,
                    p_result_text       => 'HALO_CODE_SUBSTANCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SUBSTANCE',
                    p_bad_value         => c_rec.halo_code_substance
                );
            end if;

         -- Business Rule:  Check that the Ingredient Role is present!
            if ( c_rec.ingredient_role is null ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.prd_operation_type,
                    p_sender_local_code => v_prd_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_ingredient_role,
                    p_result_text       => 'INGREDIENT_ROLE is missing!',
                    p_bad_field         => 'INGREDIENT_ROLE',
                    p_bad_value         => c_rec.ingredient_role
                );
            end if;

         -- Business Rule:  Check that the Ingredient Role is valid!
            if (
                ( c_rec.ingredient_role is not null )
                and ( v_ing_role_fk is null )
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.prd_operation_type,
                    p_sender_local_code => v_prd_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_ingredient_role,
                    p_result_text       => 'INGREDIENT_ROLE is invalid!',
                    p_bad_field         => 'INGREDIENT_ROLE',
                    p_bad_value         => c_rec.ingredient_role
                );
            end if;

         -- Unit IDs are mandatory, but Martin says if we don't get the UoM, leave it blank!
            if k_prd_uom_mandatory then

            -- Business Rule:  Check that any specified Units of Measure were valid:  Low Amount Numerator
                if ( c_rec.low_amount_numer_unit is null ) then
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_product,
                        p_operation_type    => c_rec.prd_operation_type,
                        p_sender_local_code => v_prd_sender_local_code,
                        p_halo_code_in      => v_prd_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_missing_low_amt_numer_unit,
                        p_result_text       => 'LOW_AMOUNT_NUMER_UNIT is missing!',
                        p_bad_field         => 'LOW_AMOUNT_NUMER_UNIT',
                        p_bad_value         => c_rec.low_amount_numer_unit
                    );
                end if;

            -- Business Rule:  Check that any specified Units of Measure were valid:  Low Amount Denominator
                if ( c_rec.low_amount_denom_unit is null ) then
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_product,
                        p_operation_type    => c_rec.prd_operation_type,
                        p_sender_local_code => v_prd_sender_local_code,
                        p_halo_code_in      => v_prd_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_missing_low_amt_denom_unit,
                        p_result_text       => 'LOW_AMOUNT_DENOM_UNIT is missing!',
                        p_bad_field         => 'LOW_AMOUNT_DENOM_UNIT',
                        p_bad_value         => c_rec.low_amount_denom_unit
                    );

                end if;

            -- Business Rule:  Check that any specified Units of Measure were valid:  High Amount Numerator
                if ( c_rec.high_amount_numer_unit is null ) then
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_product,
                        p_operation_type    => c_rec.prd_operation_type,
                        p_sender_local_code => v_prd_sender_local_code,
                        p_halo_code_in      => v_prd_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_missing_high_amt_numer_unit,
                        p_result_text       => 'HIGH_AMOUNT_NUMER_UNIT is missing!',
                        p_bad_field         => 'HIGH_AMOUNT_NUMER_UNIT',
                        p_bad_value         => c_rec.high_amount_numer_unit
                    );
                end if;

            -- Business Rule:  Check that any specified Units of Measure were valid:  High Amount Denominator
                if ( c_rec.high_amount_denom_unit is null ) then
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_product,
                        p_operation_type    => c_rec.prd_operation_type,
                        p_sender_local_code => v_prd_sender_local_code,
                        p_halo_code_in      => v_prd_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_missing_high_amt_denom_unit,
                        p_result_text       => 'HIGH_AMOUNT_DENOM_UNIT is missing!',
                        p_bad_field         => 'HIGH_AMOUNT_DENOM_UNIT',
                        p_bad_value         => c_rec.high_amount_denom_unit
                    );
                end if;

            end if;

         -- Validate any Unit IDs specified

         -- Business Rule:  Check that any specified Units of Measure were valid:  Low Amount Numerator
            if (
                ( c_rec.low_amount_numer_unit is not null )
                and ( v_low_amount_numer_unit_id is null )
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.prd_operation_type,
                    p_sender_local_code => v_prd_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_invalid_low_amt_numer_unit,
                    p_result_text       => 'LOW_AMOUNT_NUMER_UNIT is invalid!',
                    p_bad_field         => 'LOW_AMOUNT_NUMER_UNIT',
                    p_bad_value         => c_rec.low_amount_numer_unit
                );
            end if;

         -- Business Rule:  Check that any specified Units of Measure were valid:  Low Amount Denominator
            if (
                ( c_rec.low_amount_denom_unit is not null )
                and ( v_low_amount_denom_unit_id is null )
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.prd_operation_type,
                    p_sender_local_code => v_prd_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_invalid_low_amt_denom_unit,
                    p_result_text       => 'LOW_AMOUNT_DENOM_UNIT is invalid!',
                    p_bad_field         => 'LOW_AMOUNT_DENOM_UNIT',
                    p_bad_value         => c_rec.low_amount_denom_unit
                );
            end if;

         -- Business Rule:  Check that any specified Units of Measure were valid:  High Amount Numerator
            if (
                ( c_rec.high_amount_numer_unit is not null )
                and ( v_high_amount_numer_unit_id is null )
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.prd_operation_type,
                    p_sender_local_code => v_prd_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_invalid_high_amt_numer_unit,
                    p_result_text       => 'HIGH_AMOUNT_NUMER_UNIT is invalid!',
                    p_bad_field         => 'HIGH_AMOUNT_NUMER_UNIT',
                    p_bad_value         => c_rec.high_amount_numer_unit
                );
            end if;

         -- Business Rule:  Check that any specified Units of Measure were valid:  High Amount Denominator
            if (
                ( c_rec.high_amount_denom_unit is not null )
                and ( v_high_amount_denom_unit_id is null )
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.prd_operation_type,
                    p_sender_local_code => v_prd_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_invalid_high_amt_denom_unit,
                    p_result_text       => 'HIGH_AMOUNT_DENOM_UNIT is invalid!',
                    p_bad_field         => 'HIGH_AMOUNT_DENOM_UNIT',
                    p_bad_value         => c_rec.high_amount_denom_unit
                );
            end if;

            log_debug('IMPORT_MP_PP_ING', 'DEBUG Processing ING HALO_CODE_SUBSTANCE='
                                          || c_rec.halo_code_substance
                                          || ' having v_ing_role_fk='
                                          || v_ing_role_fk);

         -- Insert the record
            insert into mpd_mp_pp_ing tgt (
                mpd_mp_pp_ing_id,
                mpd_mp_pp_id,
                mpd_substance_id,
                halo_code_substance,
                ingredient_role_id,
                low_amount_numer_value,
                low_amount_numer_prefix_id,
                low_amount_numer_unit_id,
                low_amount_numer_unit,
                low_amount_denom_value,
                low_amount_denom_prefix_id,
                low_amount_denom_unit_id,
                low_amount_denom_unit,
                high_amount_numer_value,
                high_amount_numer_prefix_id,
                high_amount_numer_unit_id,
                high_amount_numer_unit,
                high_amount_denom_value,
                high_amount_denom_prefix_id,
                high_amount_denom_unit_id,
                high_amount_denom_unit,
                concentration_type_id,
                sender_local_code
            ) values ( seq_mpd_mp_pp_ing_pk.nextval,        -- MPD_MP_PP_ING_ID,
                       p_mpd_mp_pp_id,                      -- MPD_MP_PP_ID,
                       v_substance_fk,                      -- MPD_SUBSTANCE_ID
                       c_rec.halo_code_substance,           -- HALO_CODE_SUBSTANCE
                       v_ing_role_fk,                       -- INGREDIENT_ROLE_ID
                       c_rec.low_amount_numer_value,        -- LOW_AMOUNT_NUMER_VALUE
                       v_low_amount_numer_prefix_id,        -- LOW_AMOUNT_NUMER_PREFIX
                       v_low_amount_numer_unit_id,          -- LOW_AMOUNT_NUMER_UNIT_ID
                       c_rec.low_amount_numer_unit,         -- LOW_AMOUNT_NUMER_UNIT
                       c_rec.low_amount_denom_value,        -- LOW_AMOUNT_DENOM_VALUE
                       v_low_amount_denom_prefix_id,        -- LOW_AMOUNT_DENOM_PREFIX
                       v_low_amount_denom_unit_id,          -- LOW_AMOUNT_DENOM_UNIT_ID
                       c_rec.low_amount_denom_unit,         -- LOW_AMOUNT_DENOM_UNIT
                       c_rec.high_amount_numer_value,       -- HIGH_AMOUNT_NUMER_VALUE
                       v_high_amount_numer_prefix_id,       -- HIGH_AMOUNT_NUMER_PREFIX
                       v_high_amount_numer_unit_id,         -- HIGH_AMOUNT_NUMER_UNIT_ID
                       c_rec.high_amount_numer_unit,        -- HIGH_AMOUNT_NUMER_UNIT
                       c_rec.high_amount_denom_value,       -- HIGH_AMOUNT_DENOM_VALUE
                       v_high_amount_denom_prefix_id,       -- HIGH_AMOUNT_DENOM_PREFIX
                       v_high_amount_denom_unit_id,         -- HIGH_AMOUNT_DENOM_UNIT_ID
                       c_rec.high_amount_denom_unit,        -- HIGH_AMOUNT_DENOM_UNIT
                       v_concentration_type_fk,             -- CONCENTRATION_TYPE
                       c_rec.sender_local_code              -- SENDER_LOCAL_CODE
                        );

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_product,
                p_operation_type    => v_prd_operation_type,
                p_sender_local_code => v_prd_sender_local_code,
                p_halo_code_in      => v_prd_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mp_pp_ing;

    procedure import_mp_pp (
        p_json_text  in clob,
        p_msg_pk     in number,
        p_mpd_mp_id  in number,
        p_mp_seq_num in number
    ) is

        v_halo_code             mpd_mp_pp.halo_code%type;
        v_mpd_mp_pp_id          mpd_mp_pp.mpd_mp_pp_id%type;
        v_pharm_form_id         mpd_mp_pp.mpd_st_pharm_form_id%type;
        v_prd_operation_type    number;
        v_prd_halo_code         mpd_mp.halo_code%type;
        v_prd_sender_local_code mpd_mp.sender_local_code%type;
    begin
        log_debug('IMPORT_MP_PP',
                  'BEGIN Processing p_MPD_MP_ID=' || to_char(p_mpd_mp_id));
        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.halo_code_pharm_form,
                src.unit_of_presentation,
                src.sender_local_code,
                src.rn,
                src.prd_operation_type,
                src.prd_halo_code,
                src.prd_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        upper(trim(j.halo_code_pharm_form)) halo_code_pharm_form,
                        trim(j.unit_of_presentation)        unit_of_presentation,
                        trim(j.sender_local_code)           sender_local_code,
                   --ROW_NUMBER() OVER (PARTITION BY J.SEQ_NUM1, TRIM(J.PP_DESCRIPTION) ORDER BY TRIM(J.SENDER_LOCAL_CODE) NULLS LAST) RN  -- No duplicate PP
                        1                                   rn,
                        j.prd_operation_type                prd_operation_type,
                        upper(trim(j.prd_halo_code))        prd_halo_code,
                        trim(j.prd_sender_local_code)       prd_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.MPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    prd_operation_type number path '$.OPERATION_TYPE',
                                    prd_halo_code varchar2 path '$.HALO_CODE',
                                    prd_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.MP_PPS[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            halo_code_pharm_form varchar2 path '$.HALO_CODE_PHARM_FORM',
                                            unit_of_presentation varchar2 path '$.UNIT_OF_PRESENTATION',
                                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                        )
                                )
                            )
                        j
                    where
                        j.seq_num1 = p_mp_seq_num
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_MP_PP', 'Processing SENDER_LOCAL_CODE=' || c_rec.sender_local_code);
         
         -- Grab Substance level vars for log
            v_prd_operation_type := c_rec.prd_operation_type;
            v_prd_halo_code := c_rec.prd_halo_code;
            v_prd_sender_local_code := c_rec.prd_sender_local_code;
         
         -- Allocate new PK + HALO code
            v_mpd_mp_pp_id := seq_mpd_mp_pp_pk.nextval;
            v_halo_code := 'PHP' || trim(to_char(v_mpd_mp_pp_id));
            v_pharm_form_id := mpd_lookups.get_pharm_form_id(p_halo_code => c_rec.halo_code_pharm_form);
         
         -- Insert the record
            insert into mpd_mp_pp tgt (
                mpd_mp_pp_id,
                mpd_mp_id,
                halo_code,
                halo_code_pharm_form,
                mpd_st_pharm_form_id,
                unit_of_presentation,
                sender_local_code
            ) values ( v_mpd_mp_pp_id,               -- MPD_MP_PP_ID,
                       p_mpd_mp_id,                  -- MPD_MP_ID,
                       v_halo_code,                  -- HALO_CODE
                       c_rec.halo_code_pharm_form,   -- HALO_CODE_PHARM_from
                       v_pharm_form_id,              -- MPD_ST_PHARM_FORM_ID
                       c_rec.unit_of_presentation,   -- UNIT_OF_PRESENTATION
                       c_rec.sender_local_code       -- SENDER_LOCAL_CODE
                        );
         
         -- Import all child sections for a MP
            import_mp_pp_ing(
                p_json_text    => p_json_text,
                p_msg_pk       => p_msg_pk,
                p_mpd_mp_id    => p_mpd_mp_id,
                p_mpd_mp_pp_id => seq_mpd_mp_pp_pk.currval,
                p_mp_seq_num   => c_rec.seq_num1,
                p_pp_seq_num   => c_rec.seq_num2
            );
         
         -- TODO: Set the Scientific Name
        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_product,
                p_operation_type    => v_prd_operation_type,
                p_sender_local_code => v_prd_sender_local_code,
                p_halo_code_in      => v_prd_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mp_pp;

    procedure import_manual_sp_ing (
        p_json_text    in clob,
        p_msg_pk       in number,
        p_mpd_sp_id    in number,
        p_halo_code_sp in varchar2,
        p_sp_seq_num   in number
    ) is

        v_mpd_sp_ing_id               mpd_sp_ing.mpd_sp_ing_id%type;
        v_substance_fk                number;
        v_ing_role_fk                 number;
        v_concentration_type_fk       number;
        v_low_amount_numer_prefix_id  number;
        v_low_amount_denom_prefix_id  number;
        v_high_amount_numer_prefix_id number;
        v_high_amount_denom_prefix_id number;
        v_low_amount_numer_unit_id    number;
        v_low_amount_denom_unit_id    number;
        v_high_amount_numer_unit_id   number;
        v_high_amount_denom_unit_id   number;
        v_sp_operation_type           number;
        v_sp_halo_code                mpd_substance.halo_code%type;
        v_sp_sender_local_code        mpd_substance.sender_local_code%type;
    begin
        log_debug('IMPORT_MANUAL_SP_ING',
                  'BEGIN p_MPD_SP_ID='
                  || to_char(p_mpd_sp_id)
                  || ', p_Halo_Code_SP='
                  || p_halo_code_sp
                  || ', p_SP_Seq_Num='
                  || to_char(p_sp_seq_num));

      -- Delete any ingredients already existing for this SP
        delete from mpd_sp_ing tgt
        where
            tgt.mpd_sp_id = p_mpd_sp_id;

        log_debug('IMPORT_MANUAL_SP_ING', 'Processing p_MPD_SP_ID=' || p_mpd_sp_id);
        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.halo_code_substance,
                src.ingredient_role_code,
                src.concentration_type,
                src.low_amount_numer_value,
                src.low_amount_numer_prefix_code,
                src.low_amount_numer_unit_code,
                src.low_amount_denom_value,
                src.low_amount_denom_prefix_code,
                src.low_amount_denom_unit_code,
                src.high_amount_numer_value,
                src.high_amount_numer_prefix_code,
                src.high_amount_numer_unit_code,
                src.high_amount_denom_value,
                src.high_amount_denom_prefix_code,
                src.high_amount_denom_unit_code,
                src.sender_local_code,
                src.rn,
                src.sp_operation_type,
                src.sp_halo_code,
                src.sp_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        upper(trim(j.halo_code_substance))    halo_code_substance,
                        upper(trim(j.ingredient_role_code))   ingredient_role_code,
                        trim(j.low_amount_numer_value)        low_amount_numer_value,
                        trim(j.low_amount_numer_prefix_code)  low_amount_numer_prefix_code,
                        trim(j.low_amount_numer_unit_code)    low_amount_numer_unit_code,
                        trim(j.low_amount_denom_value)        low_amount_denom_value,
                        trim(j.low_amount_denom_prefix_code)  low_amount_denom_prefix_code,
                        trim(j.low_amount_denom_unit_code)    low_amount_denom_unit_code,
                        trim(j.high_amount_numer_value)       high_amount_numer_value,
                        trim(j.high_amount_numer_prefix_code) high_amount_numer_prefix_code,
                        trim(j.high_amount_numer_unit_code)   high_amount_numer_unit_code,
                        trim(j.high_amount_denom_value)       high_amount_denom_value,
                        trim(j.high_amount_denom_prefix_code) high_amount_denom_prefix_code,
                        trim(j.high_amount_denom_unit_code)   high_amount_denom_unit_code,
                        trim(j.concentration_type)            concentration_type,
                        trim(j.sender_local_code)             sender_local_code,
                        row_number()
                        over(partition by j.seq_num1,
                                          j.seq_num2,
                                   trim(j.halo_code_substance)
                             order by
                                 trim(j.sender_local_code) nulls last
                        )                                     rn,  -- No duplicate Ingredient
                        j.sp_operation_type                   sp_operation_type,
                        upper(trim(j.sp_halo_code))           sp_halo_code,
                        trim(j.sp_sender_local_code)          sp_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.SPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    sp_operation_type number path '$.OPERATION_TYPE',
                                    sp_halo_code varchar2 path '$.HALO_CODE',
                                    sp_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.INGREDIENTS[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            halo_code_substance varchar2 path '$.HALO_CODE_SUBSTANCE',
                                            ingredient_role_code varchar2 path '$.INGREDIENT_ROLE_CODE',
                                            concentration_type varchar2 path '$.CONCENTRATION_TYPE',
                                            low_amount_numer_value varchar2 path '$.LOW_AMOUNT_NUMER_VALUE',
                                            low_amount_numer_prefix_code varchar2 path '$.LOW_AMOUNT_NUMER_PREFIX_CODE',
                                            low_amount_numer_unit_code varchar2 path '$.LOW_AMOUNT_NUMER_UNIT_CODE',
                                            low_amount_denom_value varchar2 path '$.LOW_AMOUNT_DENOM_VALUE',
                                            low_amount_denom_prefix_code varchar2 path '$.LOW_AMOUNT_DENOM_PREFIX_CODE',
                                            low_amount_denom_unit_code varchar2 path '$.LOW_AMOUNT_DENOM_UNIT_CODE',
                                            high_amount_numer_value varchar2 path '$.HIGH_AMOUNT_NUMER_VALUE',
                                            high_amount_numer_prefix_code varchar2 path '$.HIGH_AMOUNT_NUMER_PREFIX_CODE',
                                            high_amount_numer_unit_code varchar2 path '$.HIGH_AMOUNT_NUMER_UNIT_CODE',
                                            high_amount_denom_value varchar2 path '$.HIGH_AMOUNT_DENOM_VALUE',
                                            high_amount_denom_prefix_code varchar2 path '$.HIGH_AMOUNT_DENOM_PREFIX_CODE',
                                            high_amount_denom_unit_code varchar2 path '$.HIGH_AMOUNT_DENOM_UNIT_CODE',
                                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                        )
                                )
                            )
                        j
                    where
                        j.seq_num1 = p_sp_seq_num
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_MANUAL_SP_ING', 'Processing ING HALO_CODE_SUBSTANCE='
                                              || c_rec.halo_code_substance
                                              || ' having ROLE='
                                              || c_rec.ingredient_role_code);
         
         -- Grab Substance level vars for log
            v_sp_operation_type := c_rec.sp_operation_type;
            v_sp_halo_code := c_rec.sp_halo_code;
            v_sp_sender_local_code := c_rec.sp_sender_local_code;
         
         -- Lookups
            v_substance_fk := mpd_lookups.get_substance_id(c_rec.halo_code_substance);
            v_ing_role_fk := mpd_lookups.get_ing_role_id(c_rec.ingredient_role_code);
            v_low_amount_numer_unit_id := mpd_lookups.get_concentration_unit_id(c_rec.low_amount_numer_unit_code);
            v_low_amount_denom_unit_id := mpd_lookups.get_concentration_unit_id(c_rec.low_amount_denom_unit_code);
            v_high_amount_numer_unit_id := mpd_lookups.get_concentration_unit_id(c_rec.high_amount_numer_unit_code);
            v_high_amount_denom_unit_id := mpd_lookups.get_concentration_unit_id(c_rec.high_amount_denom_unit_code);
            v_low_amount_numer_prefix_id := mpd_lookups.get_concentration_prefix_id(c_rec.low_amount_numer_prefix_code);
            v_low_amount_denom_prefix_id := mpd_lookups.get_concentration_prefix_id(c_rec.low_amount_denom_prefix_code);
            v_high_amount_numer_prefix_id := mpd_lookups.get_concentration_prefix_id(c_rec.high_amount_numer_prefix_code);
            v_high_amount_denom_prefix_id := mpd_lookups.get_concentration_prefix_id(c_rec.high_amount_denom_prefix_code);
            v_concentration_type_fk := mpd_lookups.get_concentration_type_id(c_rec.concentration_type);
            log_debug('IMPORT_MANUAL_SP_ING', 'DEBUG Processing ING HALO_CODE_SUBSTANCE='
                                              || c_rec.halo_code_substance
                                              || ' having v_ing_role_fk='
                                              || v_ing_role_fk);

         -- Allocate new PK + HALO code
            v_mpd_sp_ing_id := seq_mpd_sp_ing_pk.nextval;
         
         -- Insert the record
            insert into mpd_sp_ing tgt (
                mpd_sp_ing_id,
                mpd_sp_id,
                halo_code_sp,
                mpd_substance_id,
                halo_code_substance,
                ingredient_role_id,
                low_amount_numer_value,
                low_amount_numer_prefix_id,
                low_amount_numer_unit_id,
                low_amount_denom_value,
                low_amount_denom_prefix_id,
                low_amount_denom_unit_id,
                high_amount_numer_value,
                high_amount_numer_prefix_id,
                high_amount_numer_unit_id,
                high_amount_denom_value,
                high_amount_denom_prefix_id,
                high_amount_denom_unit_id,
                concentration_type_id,
                sender_local_code
            ) values ( v_mpd_sp_ing_id,                     -- MPD_MP_PP_ING_ID
                       p_mpd_sp_id,                         -- MPD_SP_ID
                       p_halo_code_sp,                      -- HALO_CODE_SP
                       v_substance_fk,                      -- MPD_SUBSTANCE_ID
                       c_rec.halo_code_substance,           -- HALO_CODE_SUBSTANCE
                       v_ing_role_fk,                       -- INGREDIENT_ROLE_ID
                       c_rec.low_amount_numer_value,        -- LOW_AMOUNT_NUMER_VALUE
                       v_low_amount_numer_prefix_id,        -- LOW_AMOUNT_NUMER_PREFIX
                       v_low_amount_numer_unit_id,          -- LOW_AMOUNT_NUMER_UNIT
                       c_rec.low_amount_denom_value,        -- LOW_AMOUNT_DENOM_VALUE
                       v_low_amount_denom_prefix_id,        -- LOW_AMOUNT_DENOM_PREFIX
                       v_low_amount_denom_unit_id,          -- LOW_AMOUNT_DENOM_UNIT
                       c_rec.high_amount_numer_value,       -- HIGH_AMOUNT_NUMER_VALUE
                       v_high_amount_numer_prefix_id,       -- HIGH_AMOUNT_NUMER_PREFIX
                       v_high_amount_numer_unit_id,         -- HIGH_AMOUNT_NUMER_UNIT
                       c_rec.high_amount_denom_value,       -- HIGH_AMOUNT_DENOM_VALUE
                       v_high_amount_denom_prefix_id,       -- HIGH_AMOUNT_DENOM_PREFIX
                       v_high_amount_denom_unit_id,         -- HIGH_AMOUNT_DENOM_UNIT
                       v_concentration_type_fk,             -- CONCENTRATION_TYPE
                       c_rec.sender_local_code              -- SENDER_LOCAL_CODE
                        );

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_internal_sp,
                p_operation_type    => v_sp_operation_type,
                p_sender_local_code => v_sp_sender_local_code,
                p_halo_code_in      => v_sp_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_manual_sp_ing;

    procedure import_manual_sp (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_operation_type        number;
        v_halo_code             mpd_sp.halo_code%type;
        v_mpd_sp_id             mpd_sp.mpd_sp_id%type;
        v_alt_mpd_sp_id         mpd_sp.mpd_sp_id%type;
        v_nvt_id                mpd_sp.name_variation_type_id%type;
        v_product_type_id       mpd_sp.product_type_id%type;
        v_pharm_form_id         mpd_sp.mpd_st_pharm_form_id%type;
        v_sp_subs_sp_fk         mpd_sp.mpd_sp_id%type;
        v_sp_subs_str_sp_fk     mpd_sp.mpd_sp_id%type;
        v_sp_subs_phf_sp_fk     mpd_sp.mpd_sp_id%type;
        v_sp_subs_str_phf_sp_fk mpd_sp.mpd_sp_id%type;
        v_owner_org_id          mpd_sp.owner_org_id%type;
        v_sender_local_code     mpd_sp.sender_local_code%type;
        v_ing_count             mpd_sp.ing_count%type;
    begin
        log_debug('IMPORT_MANUAL_SP', 'BEGIN');
        for c_rec in (
            select
                src.seq_num1,
                src.operation_type,
                src.halo_code_pharmform,
                src.halo_code,
                src.name_variation_type_code,
                src.product_type_code,
                src.halo_code_sp_subs,
                src.halo_code_sp_subs_str,
                src.halo_code_sp_subs_phf,
                src.halo_code_sp_subs_str_phf,
                src.owner_org_code,
                src.scientific_code,
                src.scientific_name,
                src.substance_flag,
                src.sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.operation_type                         operation_type,
                        upper(trim(j.halo_code_pharmform))       halo_code_pharmform,
                        upper(trim(j.halo_code))                 halo_code,
                        upper(trim(j.name_variation_type_code))  name_variation_type_code,
                        upper(trim(j.product_type_code))         product_type_code,
                        upper(trim(j.halo_code_sp_subs))         halo_code_sp_subs,
                        upper(trim(j.halo_code_sp_subs_str))     halo_code_sp_subs_str,
                        upper(trim(j.halo_code_sp_subs_phf))     halo_code_sp_subs_phf,
                        upper(trim(j.halo_code_sp_subs_str_phf)) halo_code_sp_subs_str_phf,
                        upper(trim(j.owner_org_code))            owner_org_code,
                        upper(trim(j.scientific_code))           scientific_code,
                        upper(trim(j.scientific_name))           scientific_name,
                        upper(trim(j.substance_flag))            substance_flag,
                        trim(j.sender_local_code)                sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.SPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    operation_type number path '$.OPERATION_TYPE',
                                    halo_code_pharmform varchar2 path '$.HALO_CODE_PHARMFORM',
                                    halo_code varchar2 path '$.HALO_CODE',
                                    name_variation_type_code varchar2 path '$.NAME_VARIATION_TYPE_CODE',
                                    product_type_code varchar2 path '$.PRODUCT_TYPE_CODE',
                                    halo_code_sp_subs varchar2 path '$.HALO_CODE_SP_SUBS',
                                    halo_code_sp_subs_str varchar2 path '$.HALO_CODE_SP_SUBS_STR',
                                    halo_code_sp_subs_phf varchar2 path '$.HALO_CODE_SP_SUBS_PHF',
                                    halo_code_sp_subs_str_phf varchar2 path '$.HALO_CODE_SP_SUBS_STR_PHF',
                                    owner_org_code varchar2 path '$.OWNER_ORG_CODE',
                                    scientific_code varchar2 path '$.SCIENTIFIC_CODE',
                                    scientific_name varchar2 path '$.SCIENTIFIC_NAME',
                                    substance_flag varchar2 path '$.SUBSTANCE_FLAG',
                                    sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                )
                            )
                        j
                ) src
        ) loop
            log_debug('IMPORT_MANUAL_SP', 'Processing Manual Scientific SENDER_LOCAL_CODE=' || c_rec.sender_local_code);
         
         -- Allocate new PK + HALO code
            v_mpd_sp_id := null;
            v_operation_type := c_rec.operation_type;
            v_halo_code := c_rec.halo_code;
            v_nvt_id := mpd_pi_sp.get_pnv_type_id(c_rec.name_variation_type_code);
            v_product_type_id := mpd_lookups.get_product_type_id(c_rec.product_type_code);
            v_pharm_form_id := mpd_lookups.get_pharm_form_id(p_halo_code => c_rec.halo_code_pharmform);
            v_sp_subs_sp_fk := mpd_pi_sp.get_sp_id(c_rec.halo_code_sp_subs);
            v_sp_subs_str_sp_fk := mpd_pi_sp.get_sp_id(c_rec.halo_code_sp_subs_str);
            v_sp_subs_phf_sp_fk := mpd_pi_sp.get_sp_id(c_rec.halo_code_sp_subs_phf);
            v_sp_subs_str_phf_sp_fk := mpd_pi_sp.get_sp_id(c_rec.halo_code_sp_subs_str_phf);
            v_owner_org_id := mpd_lookups.get_org_master_id_cnn(c_rec.owner_org_code);
            v_sender_local_code := c_rec.sender_local_code;

         -- Business Rule:  Check the OPERATION_TYPE was specified
            if c_rec.operation_type is null then
            --v_op_result_code := 901;
            --v_op_result_text := 'OPERATION_TYPE is missing!';               
            --LOG_ERROR ('IMPORT_MANUAL_SP', 'Business Rule violation: ' || v_op_result_text);
            --RAISE_APPLICATION_ERROR (k_EX_BUSINESS_RULE_VIOLATION, v_op_result_text);
                null;
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update, mpd_import_json.k_operation_type_nullify
            ) then
            --v_op_result_code := 902;
            --v_op_result_text := 'OPERATION_TYPE code ' || c_rec.OPERATION_TYPE || ' is invalid!';               
            --LOG_ERROR ('IMPORT_MANUAL_SP', 'Business Rule violation: ' || v_op_result_text);
            --RAISE_APPLICATION_ERROR (k_EX_BUSINESS_RULE_VIOLATION, v_op_result_text);
                null;
            end if;

         -- If its an operation on an existing MP, get the existing MP ID
            if v_operation_type = mpd_import_json.k_operation_type_create then
         
            -- Business Rule:  Validate that this Scientific Code does not already exist
                v_alt_mpd_sp_id := mpd_pi_sp.find_sp_by_sci_code(c_rec.scientific_code);
                if v_alt_mpd_sp_id is not null then
                    v_halo_code := mpd_pi_sp.get_sp_code(v_alt_mpd_sp_id);
               --v_op_result_code := 902;
               --v_op_result_text := 'A Scientific Product already exists with this code!  HALO_CODE=' || v_halo_code || ', SCIENTIFIC_CODE=' || c_rec.SCIENTIFIC_CODE;
               --LOG_ERROR ('IMPORT_MANUAL_SP', v_op_result_text);               
               --RAISE_APPLICATION_ERROR (k_EX_BUSINESS_RULE_VIOLATION, v_op_result_text);               
                end if;

            -- Assign new PK
                v_mpd_sp_id := seq_mpd_sp_pk.nextval;
                v_halo_code := 'SCP' || trim(to_char(v_mpd_sp_id));
                log_debug('IMPORT_MANUAL_SP', 'Debug: Operation Type Insert for Manual Scientific; new v_mpd_sp_id='
                                              || v_mpd_sp_id
                                              || ', v_halo_code='
                                              || v_halo_code);
            else
         
            -- Business Rule:  Check the HALO_CODE was specified
                if v_halo_code is null then
                    log_error('IMPORT_MANUAL_SP', 'HALO_CODE specified for update/nullify is absent.');
               --v_op_result_code := 901;
               --v_op_result_text := 'HALO_CODE is mandatory for all Operation Types except Create!';               
               --RAISE_APPLICATION_ERROR (k_EX_BUSINESS_RULE_VIOLATION, v_op_result_text);
                    null;
                end if;

            -- Business Rule:  Validate the Halo Code.  Find the existing Organisation for update/nullify, by specified Halo Code
                v_mpd_sp_id := mpd_pi_sp.get_sp_id(v_halo_code);
                if v_mpd_sp_id is null then
                    log_error('IMPORT_MANUAL_SP', 'cannot find Scientific Product by HALO_CODE=' || v_halo_code);
               --v_op_result_code := 902;
               --v_op_result_text := 'HALO_CODE ''' || c_rec.HALO_CODE || ''' is invalid or cannot be found!';               
               --RAISE_APPLICATION_ERROR (k_EX_BUSINESS_RULE_VIOLATION, v_op_result_text); 
                    null;
                end if;

            end if;

         -- Insert the record
            merge into mpd_sp tgt
            using (
                select
                    v_halo_code               halo_code,
                    c_rec.halo_code_pharmform halo_code_pharm_form,
                    v_nvt_id                  name_variation_type_id,
                    v_product_type_id         product_type_id,
                    v_sp_subs_sp_fk           mpd_sp_subs_sp_id,
                    v_sp_subs_str_sp_fk       mpd_sp_subs_str_sp_id,
                    v_sp_subs_phf_sp_fk       mpd_sp_subs_phf_sp_id,
                    v_sp_subs_str_phf_sp_fk   mpd_sp_subs_str_phf_sp_id,
                    v_owner_org_id            owner_org_id,
                    c_rec.scientific_code     scientific_code,
                    c_rec.scientific_name     scientific_name,
                    c_rec.sender_local_code   sender_local_code,
                    current_timestamp         created_date,
                    'CURRENT_USER'            created_by -- TODO
                from
                    dual
            ) src on ( src.halo_code = tgt.halo_code )
            when not matched then
            insert (
                tgt.mpd_sp_id,
                tgt.halo_code,
                tgt.halo_code_pharm_form,
                tgt.name_variation_type_id,
                tgt.product_type_id,
                tgt.mpd_sp_subs_sp_id,
                tgt.mpd_sp_subs_str_sp_id,
                tgt.mpd_sp_subs_phf_sp_id,
                tgt.mpd_sp_subs_str_phf_sp_id,
                tgt.owner_org_id,
                tgt.scientific_code,
                tgt.scientific_name,
                tgt.sender_local_code,
                tgt.created_date,
                tgt.created_by )
            values
                ( v_mpd_sp_id,
                  src.halo_code,
                  src.halo_code_pharm_form,
                  src.name_variation_type_id,
                  src.product_type_id,
                  src.mpd_sp_subs_sp_id,
                  src.mpd_sp_subs_str_sp_id,
                  src.mpd_sp_subs_phf_sp_id,
                  src.mpd_sp_subs_str_phf_sp_id,
                  src.owner_org_id,
                  src.scientific_code,
                  src.scientific_name,
                  src.sender_local_code,
                  src.created_date,
                  src.created_by )
            when matched then update
            set tgt.halo_code_pharm_form = src.halo_code_pharm_form,
                tgt.name_variation_type_id = src.name_variation_type_id,
                tgt.product_type_id = src.product_type_id,
                tgt.mpd_sp_subs_sp_id = src.mpd_sp_subs_sp_id,
                tgt.mpd_sp_subs_str_sp_id = src.mpd_sp_subs_str_sp_id,
                tgt.mpd_sp_subs_phf_sp_id = src.mpd_sp_subs_phf_sp_id,
                tgt.mpd_sp_subs_str_phf_sp_id = src.mpd_sp_subs_str_phf_sp_id,
                tgt.owner_org_id = src.owner_org_id,
                tgt.scientific_code = src.scientific_code,
                tgt.scientific_name = src.scientific_name,
                tgt.sender_local_code = src.sender_local_code,
                tgt.updated_date = src.created_date,
                tgt.updated_by = src.created_by,
                tgt.nullified_date =
                case v_operation_type
                    when mpd_import_json.k_operation_type_nullify then
                        src.created_date
                    else
                        null
                end,
                tgt.nullified_by =
                case v_operation_type
                    when mpd_import_json.k_operation_type_nullify then
                        src.created_by
                    else
                        null
                end;

         -- Import all child sections for a MP
            import_manual_sp_ing(
                p_json_text    => p_json_text,
                p_msg_pk       => p_msg_pk,
                p_mpd_sp_id    => v_mpd_sp_id,
                p_halo_code_sp => v_halo_code,
                p_sp_seq_num   => c_rec.seq_num1
            );

         -- Build the Scientific Code
         --MPD_PI_SP.BUILD_SINGLE_MANUAL_SP (v_mpd_sp_id);

         -- Get the count of Ingredients
            select
                count(1)
            into v_ing_count
            from
                mpd_sp_ing i
            where
                i.mpd_sp_id = v_mpd_sp_id;
         
         -- Update the Scientific Product
            update mpd_sp tgt
            set
                tgt.ing_count = v_ing_count;
            --TGT.SUBSTANCE_FLAG = CASE WHEN (v_ing_count = 1) AND (v_pharm_form_id IS NULL) THEN 1 ELSE 0 END;   -- TODO

         ---- Trigger event for new/updated/nullified Manual SP - TODO
         --CASE c_rec.OPERATION_TYPE
         --   WHEN MPD_IMPORT_JSON.k_OPERATION_TYPE_CREATE THEN EVENT_MANAGEMENT.SP_MAN_CREATED (p_SP_ID => v_mpd_sp_id);
         --   WHEN MPD_IMPORT_JSON.k_OPERATION_TYPE_UPDATE THEN EVENT_MANAGEMENT.SP_MAN_UPDATED (p_SP_ID => v_mpd_sp_id);
         --   WHEN MPD_IMPORT_JSON.k_OPERATION_TYPE_NULLIFY THEN EVENT_MANAGEMENT.SP_MAN_NULLIFIED (p_SP_ID => v_mpd_sp_id);
         --END CASE;
        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_internal_sp,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code,
                p_halo_code_out     => v_halo_code,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_manual_sp;

    procedure import_sci_ing_grp_subs (
        p_json_text                in clob,
        p_msg_pk                   in number,
        p_mpd_sci_ing_grp_id       in number,
        p_sci_ing_grp_id           in number,
        p_mpd_sci_ing_group_rev_id in number,
        p_si_seq_num               in number
    ) is

        v_halo_code_grp         mpd_pi.halo_code%type;
        v_substance_fk          mpd_substance.mpd_substance_id%type;
      
      --v_created_date            TIMESTAMP := CURRENT_TIMESTAMP;
        v_ing_count             number := 0;
        v_sig_operation_type    number;
        v_sig_halo_code         mpd_substance.halo_code%type;
        v_sig_sender_local_code mpd_substance.sender_local_code%type;
    begin
        log_debug('IMPORT_SCI_ING_GRP_SUBS', 'BEGIN');

      -- Lookups
        v_halo_code_grp := mpd_lookups.get_sci_ing_group_code(p_sci_ing_grp_id => p_sci_ing_grp_id);
        log_debug('IMPORT_SCI_ING_GRP_SUBS', 'Processing p_Sci_Ing_Grp_ID=' || p_sci_ing_grp_id);
        for c_rec in (
            select
                src.seq_num1,
                src.halo_code_substance,
                src.rn,
                src.sig_operation_type,
                src.sig_halo_code,
                src.sig_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        upper(trim(j.halo_code_substance)) halo_code_substance,
                        row_number()
                        over(partition by j.seq_num1,
                                   trim(j.halo_code_substance)
                             order by
                                 1 nulls last
                        )                                  rn,  -- No duplicate Substance ref
                        j.sig_operation_type               sig_operation_type,
                        upper(trim(j.sig_halo_code))       sig_halo_code,
                        trim(j.sig_sender_local_code)      sig_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.SCI_ING_GROUPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    sig_operation_type number path '$.OPERATION_TYPE',
                                    sig_halo_code varchar2 path '$.HALO_CODE',
                                    sig_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.HALO_CODE_SUBSTANCE[*]'
                                        columns (
                                            halo_code_substance varchar2 path '$'
                                        )
                                )
                            )
                        j
                    where
                        j.seq_num1 = p_si_seq_num
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_SCI_ING_GRP_SUBS', 'Processing ING HALO_CODE_SUBSTANCE=' || c_rec.halo_code_substance);
         
         -- Grab Substance level vars for log
            v_sig_operation_type := c_rec.sig_operation_type;
            v_sig_halo_code := c_rec.sig_halo_code;
            v_sig_sender_local_code := c_rec.sig_sender_local_code;
         
         -- Lookups
            v_substance_fk := mpd_lookups.get_substance_id(c_rec.halo_code_substance);
            log_debug('IMPORT_SCI_ING_GRP_SUBS', 'Processing HALO_CODE_SUBSTANCE='
                                                 || c_rec.halo_code_substance
                                                 || ' having v_substance_fk='
                                                 || v_substance_fk);

         -- Business Rule:  Check the HALO_CODE_SUBSTANCE is present
            if ( c_rec.halo_code_substance is null ) then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_sci_ing_grp,
                    p_operation_type    => v_sig_operation_type,
                    p_sender_local_code => v_sig_sender_local_code,
                    p_halo_code_in      => v_sig_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_substance,
                    p_result_text       => 'HALO_CODE_SUBSTANCE is missing!',
                    p_bad_field         => 'HALO_CODE_SUBSTANCE',
                    p_bad_value         => c_rec.halo_code_substance
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_SUBSTANCE is valid
            if (
                ( c_rec.halo_code_substance is not null )
                and ( v_substance_fk is null )
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_sci_ing_grp,
                    p_operation_type    => v_sig_operation_type,
                    p_sender_local_code => v_sig_sender_local_code,
                    p_halo_code_in      => v_sig_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_substance,
                    p_result_text       => 'HALO_CODE_SUBSTANCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SUBSTANCE',
                    p_bad_value         => c_rec.halo_code_substance
                );
            end if;

         -- Add the Substance in MPD_SCI_ING_GRP_ING
            insert into mpd_sci_ing_grp_ing tgt (
                tgt.mpd_sci_ing_grp_ing_id,
                tgt.mpd_sci_ing_grp_id,
                tgt.master_id,
                tgt.revision,
                tgt.mpd_substance_id
            ) values ( seq_mpd_sci_ing_grp_ing_pk.nextval,
                       p_mpd_sci_ing_grp_id,
                       p_sci_ing_grp_id,
                       p_mpd_sci_ing_group_rev_id,
                       v_substance_fk );

            v_ing_count := v_ing_count + 1;
        end loop;     

      -- Business Rule:  Check that at least 2 Ingredients were present!
        if ( v_ing_count < 2 ) then
         -- Raise Business Rule violation
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_sci_ing_grp,
                p_operation_type    => v_sig_operation_type,
                p_sender_local_code => v_sig_sender_local_code,
                p_halo_code_in      => v_sig_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_fail,
                p_result_code       => k_result_code_insufficient_substance_count,
                p_result_text       => 'The Sci. Ing. Group contains less than 2 Substances.  At least 2 Substance references are required!'
                ,
                p_bad_field         => 'HALO_CODE_SUBSTANCE',
                p_bad_value         => null
            );
        end if;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_sci_ing_grp,
                p_operation_type    => v_sig_operation_type,
                p_sender_local_code => v_sig_sender_local_code,
                p_halo_code_in      => v_sig_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_sci_ing_grp_subs;

   -- Import Scientific Ingredient Group (New Manual SP / NPCG)
    procedure import_sci_ing_grp (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_operation_type    number;
        v_mpd_st_source_id  mpd_sci_ing_grp.mpd_st_source_id%type;
        v_nvt_id            mpd_sci_ing_grp.name_variation_type_id%type;
        v_product_type_id   mpd_sci_ing_grp.product_type_id%type;
        v_source_id         mpd_sci_ing_grp.mpd_st_source_id%type;
        v_sender_local_code mpd_sci_ing_grp.sender_local_code%type;
        v_halo_code         mpd_sci_ing_grp.halo_code%type;
        v_parent_halo_code  mpd_sci_ing_grp.halo_code%type;
        v_parent_master_id  number;
        v_pk                number;
        v_master_id         number;
        v_revision          number;
    begin
        log_debug('IMPORT_SCI_ING_GRP', 'BEGIN');
        for c_rec in (
            select
                src.seq_num1,
                src.operation_type,
                src.halo_code,
                src.halo_code_parent,
                src.halo_code_source,
                src.product_type_code,
                src.name_variation_type_code,
                src.group_name,
                src.comment_pnv,
                src.sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.operation_type                        operation_type,
                        upper(trim(j.halo_code))                halo_code,
                        upper(trim(j.halo_code_parent))         halo_code_parent,
                        upper(trim(j.halo_code_source))         halo_code_source,
                        upper(trim(j.product_type_code))        product_type_code,
                        upper(trim(j.name_variation_type_code)) name_variation_type_code,
                        trim(j.group_name)                      group_name,
                        trim(j.comment_pnv)                     comment_pnv,
                        trim(j.sender_local_code)               sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.SCI_ING_GROUPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    operation_type number path '$.OPERATION_TYPE',
                                    halo_code varchar2 path '$.HALO_CODE',
                                    halo_code_parent varchar2 path '$.HALO_CODE_PARENT',
                                    halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                                    product_type_code varchar2 path '$.PRODUCT_TYPE_CODE',
                                    name_variation_type_code varchar2 path '$.NAME_VARIATION_TYPE_CODE',
                                    group_name varchar2 path '$.GROUP_NAME',
                                    comment_pnv varchar2 path '$.COMMENT',
                                    sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                )
                            )
                        j
                ) src
        ) loop
            log_debug('IMPORT_SCI_ING_GRP', 'Processing Scientific Ingredient Group SENDER_LOCAL_CODE=' || c_rec.sender_local_code);
         
         -- Allocate new PK + HALO code
            v_operation_type := c_rec.operation_type;
            v_halo_code := c_rec.halo_code;
            v_parent_halo_code :=
                case c_rec.halo_code_parent
                    when v_halo_code then
                        null
                    else
                        c_rec.halo_code_parent
                end;  -- If Parent=Self, drop Parent reference
            v_parent_master_id := mpd_lookups.get_sci_ing_group_master_id_cnn(v_parent_halo_code);
            v_nvt_id := mpd_pi_sp.get_pnv_type_id(c_rec.name_variation_type_code);
            v_product_type_id := mpd_lookups.get_product_type_id(c_rec.product_type_code);
            v_source_id := mpd_lookups.get_source_id(c_rec.halo_code_source);
            v_sender_local_code := c_rec.sender_local_code;
            v_mpd_st_source_id := null;
            v_master_id := null;
            v_revision := null;

         -- Business Rule:  Check the OPERATION_TYPE is present
            if c_rec.operation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_sci_ing_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_operation_type,
                    p_result_text       => 'OPERATION_TYPE is missing!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update, mpd_import_json.k_operation_type_nullify
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_sci_ing_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_operation_type,
                    p_result_text       => 'OPERATION_TYPE is invalid!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule: Check the HALO_CODE was specified
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is null )
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_sci_ing_grp,
                    p_operation_type    => v_operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_halo_code,
                    p_result_text       => 'HALO_CODE is mandatory for all Operation Types except Create!',
                    p_bad_field         => 'HALO_CODE',
                    p_bad_value         => c_rec.halo_code
                );
            end if;
   
         -- Business Rule:  Validate the Halo Code.  Find the existing Sci. Ing. Group for update/nullify, by specified Halo Code
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is not null )
            then
                v_master_id := mpd_lookups.get_sci_ing_group_master_id_cnn(v_halo_code);
                if v_master_id is not null then
                    log_debug('IMPORT_SCI_ING_GRP',
                              'Found existing Sci. Ing. Group (Master ID='
                              || to_char(v_master_id)
                              || ') for Other operation (having HALO_CODE='
                              || v_halo_code
                              || ')');

                else
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_sci_ing_grp,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_invalid_halo_code,
                        p_result_text       => 'HALO_CODE is invalid!',
                        p_bad_field         => 'HALO_CODE',
                        p_bad_value         => c_rec.halo_code
                    );
                end if;

            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is present
            if c_rec.halo_code_source is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_sci_ing_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_sci_ing_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the PRODUCT_TYPE_CODE is present
            if c_rec.product_type_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_sci_ing_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_prd_type_code,
                    p_result_text       => 'PRODUCT_TYPE_CODE is missing!',
                    p_bad_field         => 'PRODUCT_TYPE_CODE',
                    p_bad_value         => c_rec.product_type_code
                );
            end if;
         
         -- Business Rule:  Check the PRODUCT_TYPE_CODE is valid
            if
                c_rec.product_type_code is not null
                and v_product_type_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_sci_ing_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_prd_type_code,
                    p_result_text       => 'PRODUCT_TYPE_CODE is invalid!',
                    p_bad_field         => 'PRODUCT_TYPE_CODE',
                    p_bad_value         => c_rec.product_type_code
                );
            end if;

         -- Business Rule:  Check the NAME_VARIATION_TYPE_CODE is present
            if c_rec.name_variation_type_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_sci_ing_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_nvt_code,
                    p_result_text       => 'NAME_VARIATION_TYPE_CODE is missing!',
                    p_bad_field         => 'NAME_VARIATION_TYPE_CODE',
                    p_bad_value         => c_rec.name_variation_type_code
                );
            end if;
         
         -- Business Rule:  Check the NAME_VARIATION_TYPE_CODE is valid
            if
                c_rec.name_variation_type_code is not null
                and v_nvt_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_sci_ing_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_nvt_code,
                    p_result_text       => 'NAME_VARIATION_TYPE_CODE is invalid!',
                    p_bad_field         => 'NAME_VARIATION_TYPE_CODE',
                    p_bad_value         => c_rec.name_variation_type_code
                );
            end if;

         -- Business Rule:  Check the HALO_CODE_PARENT is present
            if c_rec.halo_code_parent is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_sci_ing_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_prd_type_code,
                    p_result_text       => 'HALO_CODE_PARENT is missing!',
                    p_bad_field         => 'HALO_CODE_PARENT',
                    p_bad_value         => c_rec.halo_code_parent
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_PARENT is valid
            if
                c_rec.halo_code_parent is not null
                and v_parent_master_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_sci_ing_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_prd_type_code,
                    p_result_text       => 'HALO_CODE_PARENT is invalid!',
                    p_bad_field         => 'HALO_CODE_PARENT',
                    p_bad_value         => c_rec.halo_code_parent
                );
            end if;

         
         -- DEDUPLICATION FOR CREATE SCENARIO
            if ( v_operation_type = mpd_import_json.k_operation_type_create ) then 

            -- Check for existing Sci. Ing. Group with the same name (deduplicate)
                v_master_id := mpd_lookups.get_sci_ing_group_master_id_by_name_cnn(p_name => c_rec.group_name);
                if v_master_id is not null then
                    v_halo_code := mpd_lookups.get_sci_ing_group_code(p_master_id => v_master_id);

               -- Business Rule: Treat Create of existing Sci. Ing. Group as Update, override any HALO_CODE specified
                    if ( v_halo_code is not null ) then
                        v_operation_type := mpd_import_json.k_operation_type_update;
                    end if;
                end if;

            end if;

         -- By Operation Type
            case v_operation_type
                when mpd_import_json.k_operation_type_create then   -- Insert

               -- Create Master + Revision
                    v_master_id := master.create_initial_revision_sci_ing_grp(
                        p_title       => c_rec.group_name,
                        p_description => c_rec.group_name,
                        p_source_key  => v_sender_local_code
                    );

                    v_revision := 1;
                    log_debug('IMPORT_SCI_ING_GRP', 'Created new Master ID for Manual Scientific Ingredient Group; new v_halo_code='
                                                    || v_halo_code
                                                    || ', v_master_id='
                                                    || v_master_id
                                                    || ', v_revision='
                                                    || v_revision
                                                    || ', for Group='
                                                    || c_rec.group_name);
            
            
            -- For Update/Nullify, find existing Master ID
                else

               -- By Operation Type
                    case v_operation_type
                        when mpd_import_json.k_operation_type_update then   -- Update

                     -- Update the Master
                            v_revision := master.create_new_revision(
                                p_master_id   => v_master_id,
                                p_deactivated => 0,
                                p_product_id  => null,
                                p_source_key  => v_sender_local_code
                            );

                            log_debug('IMPORT_SCI_ING_GRP',
                                      'Sci. Ing. Grp. insert: created new Revision='
                                      || to_char(v_revision)
                                      || ' for Update of Sci. Ing. Grp. (for Product having HALO_CODE='
                                      || v_halo_code
                                      || ')');

                        when mpd_import_json.k_operation_type_nullify then   -- Nullify
                     
                     -- Nullify the Master
                            v_revision := master.nullify_master(p_master_id => v_master_id);
                            log_debug('IMPORT_SCI_ING_GRP',
                                      'Sci. Ing. Grp. insert: nullified Master_ID='
                                      || to_char(v_master_id)
                                      || ' for Nullification of Sci. Ing. Grp. (for Product having HALO_CODE='
                                      || v_halo_code
                                      || ')');

                    end case;
            end case;

         -- Assign new HALO_CODE - N.B. For Mastered entities, it's based on the Master ID
            v_halo_code := 'SIG' || trim(to_char(v_master_id));

         -- Insert the record in MPD_SCI_ING_GRP
            v_pk := seq_mpd_sci_ing_grp_pk.nextval;
            insert into mpd_sci_ing_grp tgt (
                tgt.mpd_sci_ing_grp_id,
                tgt.master_id,
                tgt.revision,
                tgt.mpd_st_source_id,
                tgt.name_variation_type_id,
                tgt.product_type_id,
                tgt.comment_sci_ing_grp,
                tgt.sender_local_code
            ) values ( v_pk,
                       v_master_id,
                       v_revision,
                       v_source_id,
                       v_nvt_id,
                       v_product_type_id,
                       c_rec.comment_pnv,
                       c_rec.sender_local_code );

         -- Update the MASTER_TITLE in GPM
            update gom_process_master tgt
            set
                tgt.master_title = c_rec.group_name
            where
                    tgt.master_id = v_master_id
                and tgt.revision = v_revision;
         
         -- Assign the Products to this Sci. Ing. Group
            import_sci_ing_grp_subs(
                p_json_text                => p_json_text,
                p_msg_pk                   => p_msg_pk,
                p_mpd_sci_ing_grp_id       => v_pk,
                p_sci_ing_grp_id           => v_master_id,
                p_mpd_sci_ing_group_rev_id => v_revision,
                p_si_seq_num               => c_rec.seq_num1
            );

         -- Set or unset the Parent NPCG
            master.set_parent(
                p_master_id => v_master_id,
                p_revision  => v_revision,
                p_parent_id => v_parent_master_id
            );

         -- Trigger event for new/updated/nullified  Sci Ing Group (Manual SP)
            case c_rec.operation_type
                when mpd_import_json.k_operation_type_create then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (SCI_ING_GRP_CREATED)...');
                    event_management.sci_ing_grp_created(
                        p_sci_ing_grp_id => v_pk,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_sci_ing_grp,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Scientific Ingredient Group Inserted successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_update then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (SCI_ING_GRP_UPDATED)...');
                    event_management.sci_ing_grp_updated(
                        p_sci_ing_grp_id => v_pk,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_sci_ing_grp,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Scientific Ingredient Group Updated successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_nullify then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (SCI_ING_GRP_NULLIFIED)...');
                    event_management.sci_ing_grp_nullified(
                        p_sci_ing_grp_id => v_pk,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_sci_ing_grp,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Scientific Ingredient Group Nullified successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

            end case;

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_sci_ing_grp,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_sci_ing_grp;

    procedure import_manual_pi_mps (
        p_json_text  in clob,
        p_msg_pk     in number,
        p_mpd_pi_id  in number,
        p_pi_seq_num in number
    ) is

        v_halo_code_pi         mpd_pi.halo_code%type;
        v_mpd_mp_fk            mpd_pi_link_mp.mpd_mp_id%type;
        v_link_pk              mpd_pi_link_mp.mpd_pi_link_mp_id%type;
        v_created_date         timestamp := current_timestamp;
        v_pi_operation_type    number;
        v_pi_halo_code         mpd_substance.halo_code%type;
        v_pi_sender_local_code mpd_substance.sender_local_code%type;
    begin
        log_debug('IMPORT_MANUAL_PI_MPS', 'BEGIN');
      
      -- Lookups
        v_halo_code_pi := mpd_pi_sp.get_pi_code(p_mpd_pi_id);
      
      -- Nullify any existing links for this PI ID
        update mpd_pi_link_mp tgt
        set
            tgt.nullified_date = v_created_date
        where
            tgt.mpd_pi_id = p_mpd_pi_id;

        log_debug('IMPORT_MANUAL_PI_MPS', 'Processing p_MPD_PI_ID=' || p_mpd_pi_id);
        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.halo_code_mp,
                src.rn,
                src.pi_operation_type,
                src.pi_halo_code,
                src.pi_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        upper(trim(j.halo_code_mp))  halo_code_mp,
                        row_number()
                        over(partition by j.seq_num1,
                                          j.seq_num2,
                                   trim(j.halo_code_mp)
                             order by
                                 1 nulls last
                        )                            rn,  -- No duplicate Ingredient
                        j.pi_operation_type          pi_operation_type,
                        upper(trim(j.pi_halo_code))  pi_halo_code,
                        trim(j.pi_sender_local_code) pi_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.PIS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    pi_operation_type number path '$.OPERATION_TYPE',
                                    pi_halo_code varchar2 path '$.HALO_CODE',
                                    pi_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.HALO_CODE_MP[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            halo_code_mp varchar2 path '$'
                                        )
                                )
                            )
                        j
                    where
                        j.seq_num1 = p_pi_seq_num
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_MANUAL_PI_MPS', 'Processing ING HALO_CODE_MP=' || c_rec.halo_code_mp);
            v_pi_operation_type := c_rec.pi_operation_type;
            v_pi_halo_code := c_rec.pi_halo_code;
            v_pi_sender_local_code := c_rec.pi_sender_local_code;

         -- Lookups
            v_mpd_mp_fk := mpd_lookups.get_mp_id(c_rec.halo_code_mp);
            log_debug('IMPORT_MANUAL_PI_MPS', 'DEBUG Processing HALO_CODE_MP='
                                              || c_rec.halo_code_mp
                                              || ' having v_mpd_mp_fk='
                                              || v_mpd_mp_fk);

         -- Allocate new PK for the link table
            v_link_pk := seq_mpd_sp_link_pi_pk.nextval;
         
         -- Insert/Update the PI <-> MP links
            merge into mpd_pi_link_mp tgt
            using (
                select
                    v_link_pk          mpd_pi_link_mp_id,
                    p_mpd_pi_id        mpd_pi_id,
                    v_halo_code_pi     halo_code_pi,
                    v_mpd_mp_fk        mpd_mp_id,
                    c_rec.halo_code_mp halo_code_mp,
                    v_created_date     created_date
                from
                    dual
            ) src on ( ( src.halo_code_pi = tgt.halo_code_pi )
                       and ( src.halo_code_mp = tgt.halo_code_mp ) )
            when not matched then
            insert (
                tgt.mpd_pi_link_mp_id,
                tgt.mpd_pi_id,
                tgt.halo_code_pi,
                tgt.mpd_mp_id,
                tgt.halo_code_mp,
                tgt.created_date )
            values
                ( src.mpd_pi_link_mp_id,
                  src.mpd_pi_id,
                  src.halo_code_pi,
                  src.mpd_mp_id,
                  src.halo_code_mp,
                  src.created_date )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.mpd_mp_id = src.mpd_mp_id,
                tgt.created_date = src.created_date,
                tgt.nullified_date = null;

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_internal_pi,
                p_operation_type    => v_pi_operation_type,
                p_sender_local_code => v_pi_sender_local_code,
                p_halo_code_in      => v_pi_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_manual_pi_mps;

    procedure import_manual_pi_sps (
        p_json_text  in clob,
        p_msg_pk     in number,
        p_mpd_pi_id  in number,
        p_pi_seq_num in number
    ) is

        v_halo_code_pi         mpd_pi.halo_code%type;
        v_mpd_sp_fk            mpd_sp_link_pi.mpd_sp_id%type;
        v_link_pk              mpd_sp_link_pi.mpd_pi_id%type;
        v_created_date         timestamp := current_timestamp;
        v_pi_operation_type    number;
        v_pi_halo_code         mpd_substance.halo_code%type;
        v_pi_sender_local_code mpd_substance.sender_local_code%type;
    begin
        log_debug('IMPORT_MANUAL_PI_SPS', 'BEGIN Processing p_MPD_PI_ID=' || p_mpd_pi_id);
      
      -- Lookups
        v_halo_code_pi := mpd_pi_sp.get_pi_code(p_mpd_pi_id);
      
      -- Nullify any existing links for this PI ID
        log_debug('IMPORT_MANUAL_PI_SPS', '');
        update mpd_sp_link_pi tgt
        set
            tgt.nullified_date = v_created_date
        where
            tgt.mpd_pi_id = p_mpd_pi_id;

        log_debug('IMPORT_MANUAL_PI_SPS', 'Processing p_MPD_PI_ID=' || p_mpd_pi_id);
        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.halo_code_sp,
                src.rn,
                src.pi_operation_type,
                src.pi_halo_code,
                src.pi_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        upper(trim(j.halo_code_sp))  halo_code_sp,
                        row_number()
                        over(partition by j.seq_num1,
                                          j.seq_num2,
                                   trim(j.halo_code_sp)
                             order by
                                 1 nulls last
                        )                            rn,  -- No duplicate Ingredient
                        j.pi_operation_type          pi_operation_type,
                        upper(trim(j.pi_halo_code))  pi_halo_code,
                        trim(j.pi_sender_local_code) pi_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.PIS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    pi_operation_type number path '$.OPERATION_TYPE',
                                    pi_halo_code varchar2 path '$.HALO_CODE',
                                    pi_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.HALO_CODE_SP[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            halo_code_sp varchar2 path '$'
                                        )
                                )
                            )
                        j
                    where
                        j.seq_num1 = p_pi_seq_num
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_MANUAL_PI_SPS', 'Processing HALO_CODE_SP=' || c_rec.halo_code_sp);
         
         -- Lookups
            v_mpd_sp_fk := mpd_pi_sp.get_sp_id(c_rec.halo_code_sp);
            log_debug('IMPORT_MANUAL_PI_SPS', 'DEBUG Processing HALO_CODE_SP='
                                              || c_rec.halo_code_sp
                                              || ' having v_mpd_sp_fk='
                                              || v_mpd_sp_fk);

         -- Allocate new PK for the link table
            v_link_pk := seq_mpd_sp_link_pi_pk.nextval;
         
         -- Insert/Update the PI <-> MP links
            merge into mpd_sp_link_pi tgt
            using (
                select
                    v_link_pk          mpd_sp_link_pi_id,
                    p_mpd_pi_id        mpd_pi_id,
                    v_halo_code_pi     halo_code_pi,
                    v_mpd_sp_fk        mpd_sp_id,
                    c_rec.halo_code_sp halo_code_sp,
                    v_created_date     created_date
                from
                    dual
            ) src on ( ( src.halo_code_pi = tgt.halo_code_pi )
                       and ( src.halo_code_sp = tgt.halo_code_sp ) )
            when not matched then
            insert (
                tgt.mpd_sp_link_pi_id,
                tgt.mpd_pi_id,
                tgt.halo_code_pi,
                tgt.mpd_sp_id,
                tgt.halo_code_sp,
                tgt.created_date )
            values
                ( src.mpd_sp_link_pi_id,
                  src.mpd_pi_id,
                  src.halo_code_pi,
                  src.mpd_sp_id,
                  src.halo_code_sp,
                  src.created_date )
            when matched then update
            set tgt.mpd_pi_id = src.mpd_pi_id,
                tgt.mpd_sp_id = src.mpd_sp_id,
                tgt.created_date = src.created_date,
                tgt.nullified_date = null;

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_internal_pi,
                p_operation_type    => v_pi_operation_type,
                p_sender_local_code => v_pi_sender_local_code,
                p_halo_code_in      => v_pi_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_manual_pi_sps;

    procedure import_manual_pi (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_operation_type    number;
        v_halo_code         mpd_pi.halo_code%type;
        v_mpd_pi_pk         number;
      --v_alt_mpd_PI_id           MPD_PI.MPD_PI_ID%TYPE;
        v_term_type_id      mpd_pi.term_type_id%type;
        v_nvt_id            mpd_pi.name_variation_type_id%type;
        v_product_type_id   mpd_pi.product_type_id%type;
        v_owner_org_id      mpd_pi.owner_org_id%type;
        v_sender_local_code mpd_pi.sender_local_code%type;
    begin
        log_debug('IMPORT_MANUAL_PI', 'BEGIN');
        for c_rec in (
            select
                src.seq_num1,
                src.operation_type,
                src.halo_code,
                src.halo_code_source,
                src.product_type_code,
                src.term_type_code,
                src.name_variation_type_code,
                src.product_name_variation,
                src.hidden_flag,
                src.owner_org_code,
                src.comment_pnv,
                src.sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.operation_type                        operation_type,
                        upper(trim(j.halo_code))                halo_code,
                        upper(trim(j.halo_code_source))         halo_code_source,
                        upper(trim(j.product_type_code))        product_type_code,
                        upper(trim(j.term_type_code))           term_type_code,
                        upper(trim(j.name_variation_type_code)) name_variation_type_code,
                        upper(trim(j.product_name_variation))   product_name_variation,
                        upper(trim(j.hidden_flag))              hidden_flag,
                        upper(trim(j.owner_org_code))           owner_org_code,
                        upper(trim(j.comment_pnv))              comment_pnv,
                        trim(j.sender_local_code)               sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.PIS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    operation_type number path '$.OPERATION_TYPE',
                                    halo_code varchar2 path '$.HALO_CODE',
                                    halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                                    product_type_code varchar2 path '$.PRODUCT_TYPE_CODE',
                                    term_type_code varchar2 path '$.TERM_TYPE_CODE',
                                    name_variation_type_code varchar2 path '$.NAME_VARIATION_TYPE_CODE',
                                    product_name_variation varchar2 path '$.PRODUCT_NAME_VARIATION',
                                    hidden_flag varchar2 path '$.HIDDEN_FLAG',
                                    owner_org_code varchar2 path '$.OWNER_ORG_CODE',
                                    comment_pnv varchar2 path '$.COMMENT',
                                    sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                )
                            )
                        j
                ) src
        ) loop
            log_debug('IMPORT_MANUAL_PI', 'Processing Manual Product Index SENDER_LOCAL_CODE=' || c_rec.sender_local_code);
         
         -- Allocate new PK + HALO code
            v_mpd_pi_pk := null;
            v_operation_type := c_rec.operation_type;
            v_halo_code := c_rec.halo_code;
            v_term_type_id := mpd_lookups.get_term_type_id(c_rec.term_type_code);
            v_nvt_id := mpd_pi_sp.get_pnv_type_id(c_rec.name_variation_type_code);
            v_product_type_id := mpd_lookups.get_product_type_id(c_rec.product_type_code);
            v_owner_org_id := mpd_lookups.get_org_master_id_cnn(c_rec.owner_org_code);
            v_sender_local_code := c_rec.sender_local_code;
         

         -- Business Rule:  Check the OPERATION_TYPE was specified
            if c_rec.operation_type is null then
            --v_op_result_code := 901;
            --v_op_result_text := 'OPERATION_TYPE is missing!';               
            --LOG_ERROR ('IMPORT_MANUAL_PI', 'Business Rule violation: ' || v_op_result_text);
            --RAISE_APPLICATION_ERROR (k_EX_BUSINESS_RULE_VIOLATION, v_op_result_text);
                null;
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update, mpd_import_json.k_operation_type_nullify
            ) then
            --v_op_result_code := 902;
            --v_op_result_text := 'OPERATION_TYPE code ' || c_rec.OPERATION_TYPE || ' is invalid!';               
            --LOG_ERROR ('IMPORT_MANUAL_PI', 'Business Rule violation: ' || v_op_result_text);
            --RAISE_APPLICATION_ERROR (k_EX_BUSINESS_RULE_VIOLATION, v_op_result_text);
                null;
            end if;

         -- If its an operation on an existing MP, get the existing MP ID
            if v_operation_type = mpd_import_json.k_operation_type_create then
                log_debug('IMPORT_MANUAL_PI', 'Debug: Operation Type Insert for Manual Product Index');

            -- Normal Product Index Name Variation
            -- Assign new PI PK
                v_mpd_pi_pk := seq_mpd_pi_pk.nextval;
                v_halo_code := 'PIX' || trim(to_char(v_mpd_pi_pk));
                log_debug('IMPORT_MANUAL_PI', 'Creating new Product Name Variation, v_mpd_PI_pk='
                                              || v_mpd_pi_pk
                                              || ', v_halo_code='
                                              || v_halo_code);
            else
         
            -- Business Rule:  Check the HALO_CODE was specified
                if v_halo_code is null then
               --v_op_result_code := 901;
               --v_op_result_text := 'HALO_CODE is mandatory for all Operation Types except Create!';               
               --RAISE_APPLICATION_ERROR (k_EX_BUSINESS_RULE_VIOLATION, v_op_result_text);
               --LOG_ERROR ('IMPORT_MANUAL_PI', 'Business Rule violation: ' || v_op_result_text);
                    null;
                end if;

            -- Business Rule:  Validate the Halo Code.  Find the existing Organisation for update/nullify, by specified Halo Code
                v_mpd_pi_pk := mpd_pi_sp.get_pi_id(v_halo_code);
                if v_mpd_pi_pk is null then
               --v_op_result_code := 902;
               --v_op_result_text := 'HALO_CODE ''' || c_rec.HALO_CODE || ''' is invalid or cannot be found!';
               --LOG_ERROR ('IMPORT_MANUAL_PI', 'Business Rule violation: ' || v_op_result_text);               
               --RAISE_APPLICATION_ERROR (k_EX_BUSINESS_RULE_VIOLATION, v_op_result_text);
                    null;
                end if;

            -- Business Rule:  Check the NVT was specified
                if v_nvt_id is null then
               --v_op_result_code := 903;
               --v_op_result_text := 'NVT ' || c_rec.NAME_VARIATION_TYPE_CODE || ' is invalid or missing!';               
               --LOG_ERROR ('IMPORT_MANUAL_PI', 'Business Rule violation: ' || v_op_result_text);
               --RAISE_APPLICATION_ERROR (k_EX_BUSINESS_RULE_VIOLATION, v_op_result_text);
                    null;
                end if;
            
            -- Business Rule:  Check the Product Type was specified
                if v_product_type_id is null then
               --v_op_result_code := 904;
               --v_op_result_text := 'Product Type ' || c_rec.PRODUCT_TYPE_CODE || ' is invalid or missing!';               
               --LOG_ERROR ('IMPORT_MANUAL_PI', 'Business Rule violation: ' || v_op_result_text);
               --RAISE_APPLICATION_ERROR (k_EX_BUSINESS_RULE_VIOLATION, v_op_result_text);
                    null;
                end if;
            end if;

         -- Insert the record in the PI
            merge into mpd_pi tgt
            using (
                select
                    v_halo_code                  halo_code,
                    v_nvt_id                     name_variation_type_id,
                    v_product_type_id            product_type_id,
                    v_term_type_id               term_type_id,
                    v_owner_org_id               owner_org_id,
                    c_rec.product_name_variation product_name_variation,
                    c_rec.sender_local_code      sender_local_code,
                    current_timestamp            created_date,
                    'CURRENT_USER'               created_by -- TODO
                from
                    dual
            ) src on ( src.halo_code = tgt.halo_code )
            when not matched then
            insert (
                tgt.mpd_pi_id,
                tgt.halo_code,
                tgt.name_variation_type_id,
                tgt.product_type_id,
                tgt.term_type_id,
                tgt.owner_org_id,
                tgt.product_name_variation,
                tgt.sender_local_code,
                tgt.created_date,
                tgt.created_by )
            values
                ( v_mpd_pi_pk,
                  src.halo_code,
                  src.name_variation_type_id,
                  src.product_type_id,
                  src.term_type_id,
                  src.owner_org_id,
                  src.product_name_variation,
                  src.sender_local_code,
                  src.created_date,
                  src.created_by )
            when matched then update
            set tgt.name_variation_type_id = src.name_variation_type_id,
                tgt.product_type_id = src.product_type_id,
                tgt.term_type_id = src.term_type_id,
                tgt.owner_org_id = src.owner_org_id,
                tgt.product_name_variation = src.product_name_variation,
                tgt.sender_local_code = src.sender_local_code,
                tgt.updated_date = src.created_date,
                tgt.updated_by = src.created_by,
                tgt.nullified_date =
                case v_operation_type
                    when mpd_import_json.k_operation_type_nullify then
                        src.created_date
                    else
                        null
                end,
                tgt.nullified_by =
                case v_operation_type
                    when mpd_import_json.k_operation_type_nullify then
                        src.created_by
                    else
                        null
                end;

         -- Import all child sections for a MP
            import_manual_pi_mps(
                p_json_text  => p_json_text,
                p_msg_pk     => p_msg_pk,
                p_mpd_pi_id  => v_mpd_pi_pk,
                p_pi_seq_num => c_rec.seq_num1
            );

            import_manual_pi_sps(
                p_json_text  => p_json_text,
                p_msg_pk     => p_msg_pk,
                p_mpd_pi_id  => v_mpd_pi_pk,
                p_pi_seq_num => c_rec.seq_num1
            );

         ---- Trigger event for new/updated/nullified Manual PI - TODO
         --CASE c_rec.OPERATION_TYPE
         --   WHEN MPD_IMPORT_JSON.k_OPERATION_TYPE_CREATE THEN EVENT_MANAGEMENT.SCI_ING_GRP_CREATED (p_Halo_Code => v_halo_code);
         --   WHEN MPD_IMPORT_JSON.k_OPERATION_TYPE_UPDATE THEN EVENT_MANAGEMENT.SCI_ING_GRP_UPDATED (p_Halo_Code => v_halo_code);
         --   WHEN MPD_IMPORT_JSON.k_OPERATION_TYPE_NULLIFY THEN EVENT_MANAGEMENT.SCI_ING_GRP_NULLIFIED (p_Halo_Code => v_halo_code);
         --END CASE;
        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_internal_pi,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code,
                p_halo_code_out     => v_halo_code,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_manual_pi;   

   -- Get the Master ID for a Product Group by HALO_CODE
    function get_mp_grp_master_id (
        p_halo_code in varchar2
    ) return number is
        v_master_id number;
    begin
        log_debug('GET_MP_GRP_MASTER_ID', 'BEGIN');
        if p_halo_code is not null then
            select
                g.master_id
            into v_master_id
            from
                mpd_mp_group g
            where
                    g.halo_code = upper(trim(p_halo_code))
                and g.master_id is not null
                and rownum = 1;

        end if;

        return v_master_id;
        log_debug('GET_MP_GRP_MASTER_ID', 'END');
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('GET_MP_GRP_MASTER_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_mp_grp_master_id;

   -- This parses a Medicinal Product Group JSON, importing referenced MPs (deprecated).  Child level called by IMPORT_MP_GRP.
   -- Deprecated only in the sense that for a bulk migration its a bad idea to send the Group, with all of its consituent products.
   -- If any of the referenced MPs dont exist, the Group will fail to be loaded.
   -- This proc should use k_ENTITY_TYPE_MP_GRP not k_ENTITY_TYPE_LINK_MP_GRP, because it replaces the definition of a MP Group
    procedure import_mp_grp_mps (
        p_json_text       in clob,
        p_msg_pk          in number,
        p_group_master_id in number,
        p_group_revision  in number,
        p_mp_seq_num      in number
    ) is

        v_halo_code_grp         mpd_mp_group.halo_code%type;
        v_halo_code_mp          mpd_mp.halo_code%type;
        v_mp_master_id          mpd_mp.master_id%type;
        v_mp_revision           mpd_mp.revision%type;
        v_created_date          timestamp := current_timestamp;
        v_grp_operation_type    number;
        v_grp_halo_code         mpd_mp.halo_code%type;
        v_grp_sender_local_code mpd_mp.sender_local_code%type;
    begin
        log_debug('IMPORT_MP_GRP_MPS', 'BEGIN');

      -- Lookups
        v_halo_code_grp := mpd_lookups.get_mp_group_code(p_group_master_id);
        log_debug('IMPORT_MP_GRP_MPS', 'Processing p_Group_Master_ID='
                                       || p_group_master_id
                                       || ', p_Group_Revision='
                                       || p_group_revision
                                       || ', p_MP_Seq_Num='
                                       || p_mp_seq_num);

        for c_rec in (
            select
                src.seq_num1,
                src.grp_operation_type,
                src.grp_halo_code,
                src.grp_sender_local_code,
                src.seq_num2,
                src.halo_code_mp,
                src.rn
            from
                (
                    select
                        j.seq_num1,
                        j.grp_operation_type,
                        j.grp_halo_code,
                        j.grp_sender_local_code,
                        j.seq_num2,
                        upper(trim(j.halo_code_mp)) halo_code_mp,
                        row_number()
                        over(partition by j.seq_num1,
                                          j.seq_num2,
                                   trim(j.halo_code_mp)
                             order by
                                 1 nulls last
                        )                           rn  -- No duplicate MP ref
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.MP_GROUPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    grp_operation_type number path '$.OPERATION_TYPE',
                                    grp_halo_code varchar2 path '$.HALO_CODE',
                                    grp_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.HALO_CODE_MP[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            halo_code_mp varchar2 path '$'
                                        )
                                )
                            )
                        j
                    where
                        j.seq_num1 = p_mp_seq_num
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_MP_GRP_MPS', 'Processing ING HALO_CODE_MP=' || c_rec.halo_code_mp);

         -- Remember the last Group details for the exception
            v_grp_operation_type := c_rec.grp_operation_type;
            v_grp_halo_code := c_rec.grp_halo_code;
            v_grp_sender_local_code := c_rec.grp_sender_local_code;

         -- Lookups
            v_halo_code_mp := c_rec.halo_code_mp;
            v_mp_master_id := mpd_lookups.get_mp_master_id(p_halo_code => c_rec.halo_code_mp);
            if v_mp_master_id is not null then
                v_mp_revision := master.get_last_revision(p_master_id => v_mp_master_id);
            end if;

         -- Business Rule:  Check the HALO_CODE_MP is present
            if c_rec.halo_code_mp is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mp_grp,
                    p_operation_type    => c_rec.grp_operation_type,
                    p_sender_local_code => c_rec.grp_sender_local_code,
                    p_halo_code_in      => c_rec.grp_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_mp,
                    p_result_text       => 'HALO_CODE_MP is missing!',
                    p_bad_field         => 'HALO_CODE_MP',
                    p_bad_value         => c_rec.halo_code_mp
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_MP is valid
            if
                c_rec.halo_code_mp is not null
                and v_mp_master_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mp_grp,
                    p_operation_type    => c_rec.grp_operation_type,
                    p_sender_local_code => c_rec.grp_sender_local_code,
                    p_halo_code_in      => c_rec.grp_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_mp,
                    p_result_text       => 'HALO_CODE_MP is invalid!',
                    p_bad_field         => 'HALO_CODE_MP',
                    p_bad_value         => c_rec.halo_code_mp
                );
            end if;

         -- Set or unset the MPs Parent PBG - 1:M
         -- Doesn't work out with MHRA data; we can set the parent anyway, but it may be overwritten
         --MASTER.SET_PARENT (p_Master_ID => v_MP_Master_ID, p_Revision => v_MP_Revision, p_Parent_ID => p_Group_Master_ID);

         -- Relate the Product to the Group (PBG) - M:M for Martin
         -- Peter says MASTER_ID should be the parent, and LINKED_MASTER_ID the child
         -- For Link Type, use list:  SELECT LV_CHARVAL1 A, LV_NUMVAL1 B FROM GOM_LV WHERE LV_REFID = 111 ORDER BY 1 ASC
            log_debug('IMPORT_MP_GRP_MPS', 'Linking new Group (HALO_CODE='
                                           || v_grp_halo_code
                                           || ') to Product (HALO_CODE='
                                           || c_rec.halo_code_mp
                                           || ', having v_MP_Master_ID='
                                           || v_mp_master_id
                                           || ', v_MP_Revision='
                                           || v_mp_revision
                                           || ')...');

            master.link_record(
                p_master_id        => p_group_master_id,
                p_revision         => p_group_revision,
                p_linked_master_id => v_mp_master_id,
                p_link_type_id     => master.k_gpm_lr_lt_child_rec,
                p_reason           => master.k_gpm_lr_reason_pbg_to_mp
            );

         -- Call PI/SP - ** NOT NEEDED ** because the event will be triggered on the Group as a whole after the Group is complete
         --LOG_DEBUG ('IMPORT_MP_GRP_MPS', 'Triggering PI/SP update for new Group (HALO_CODE=' || v_grp_halo_code || ') to Product (HALO_CODE=' || c_rec.HALO_CODE_MP || ', having v_MP_Master_ID=' || v_MP_Master_ID || ', v_MP_Revision=' || v_MP_Revision || ')...');
         --EVENT_MANAGEMENT.PRODUCT_GRP_LINKED (p_GRP_MASTER_ID => p_Group_Master_ID, p_MPD_MP_MASTER_ID => v_MP_Master_ID);
        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_mp_grp,
                p_operation_type    => v_grp_operation_type,
                p_sender_local_code => v_grp_sender_local_code,
                p_halo_code_in      => v_grp_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mp_grp_mps;

   -- Import Medicinal Product Group/Family (Manual PI)
   -- N.B. Relationship between MP + MP GROUP is via LINKED_RECORDS, not Parent
   -- MP Group definition includes Products.
   -- Decision:  Empty Group (Name + NPCG ref. only) to be sent 1st.  Products will contain references to Groups.
    procedure import_mp_grp (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_operation_type    number;
        v_pk                mpd_mp_group.mpd_mp_group_id%type;
        v_nvt_id            mpd_mp_group.name_variation_type_id%type;
        v_product_type_id   mpd_mp_group.product_type_id%type;
        v_mpd_st_source_id  mpd_mp_group.mpd_st_source_id%type;
        v_sender_local_code mpd_mp_group.sender_local_code%type;
        v_halo_code         mpd_mp_group.halo_code%type;
        v_parent_halo_code  mpd_mp_group.halo_code%type;
        v_parent_master_id  mpd_mp_group.master_id%type;
        v_master_id         mpd_mp_group.master_id%type;
        v_revision          mpd_mp_group.revision%type;
    begin
        log_debug('IMPORT_MP_GRP', 'BEGIN');

      --LOG_DEBUG('IMPORT_MP_GRP', 'Processing p_MPD_MP_ID=' || p_MPD_MP_ID);
        for c_rec in (
            select
                src.seq_num1,
                src.operation_type,
                src.halo_code,
                src.halo_code_source,
                src.halo_code_parent,
                src.product_type_code,
                src.name_variation_type_code,
                src.group_name,
                src.comment_mp_group,
                src.sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.operation_type                        operation_type,
                        upper(trim(j.halo_code))                halo_code,
                        upper(trim(j.halo_code_source))         halo_code_source,
                        upper(trim(j.halo_code_parent))         halo_code_parent,
                        upper(trim(j.product_type_code))        product_type_code,
                        upper(trim(j.name_variation_type_code)) name_variation_type_code,
                        trim(j.group_name)                      group_name,
                        trim(j.comment_mp_group)                comment_mp_group,
                        trim(j.sender_local_code)               sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.MP_GROUPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    operation_type number path '$.OPERATION_TYPE',
                                    halo_code varchar2 path '$.HALO_CODE',
                                    halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                                    halo_code_parent varchar2 path '$.HALO_CODE_PARENT',   -- Parent Sci Ing. Group / NPCG reference
                                    product_type_code varchar2 path '$.PRODUCT_TYPE_CODE',
                                    name_variation_type_code varchar2 path '$.NAME_VARIATION_TYPE_CODE',
                                    group_name varchar2 path '$.GROUP_NAME',
                                    comment_mp_group varchar2 path '$.COMMENT',
                                    sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                )
                            )
                        j
                ) src
        ) loop
            log_debug('IMPORT_MP_GRP', 'Processing Manual Product Group SENDER_LOCAL_CODE=' || c_rec.sender_local_code);
         
         -- Allocate new PK + HALO code
            v_operation_type := c_rec.operation_type;
            v_halo_code := c_rec.halo_code;
            v_parent_halo_code :=
                case c_rec.halo_code_parent
                    when v_halo_code then
                        null
                    else
                        c_rec.halo_code_parent
                end;  -- If Parent=Self, drop Parent reference
            v_parent_master_id := mpd_lookups.get_sci_ing_group_master_id_cnn(v_parent_halo_code);   -- This is correct to point to Sci Ing. Group (NPCG), which is the parent of a Product Group (PBG)
            v_nvt_id := mpd_pi_sp.get_pnv_type_id(c_rec.name_variation_type_code);
            v_product_type_id := mpd_lookups.get_product_type_id(c_rec.product_type_code);
            v_mpd_st_source_id := mpd_lookups.get_source_id(c_rec.halo_code_source);
            v_sender_local_code := c_rec.sender_local_code;
            v_master_id := null;
            v_revision := null;

         -- Business Rule:  Check the OPERATION_TYPE is present
            if c_rec.operation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_operation_type,
                    p_result_text       => 'OPERATION_TYPE is missing!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update, mpd_import_json.k_operation_type_nullify
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_operation_type,
                    p_result_text       => 'OPERATION_TYPE is invalid!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule: Check the HALO_CODE was specified
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is null )
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mp_grp,
                    p_operation_type    => v_operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_halo_code,
                    p_result_text       => 'HALO_CODE is mandatory for all Operation Types except Create!',
                    p_bad_field         => 'HALO_CODE',
                    p_bad_value         => c_rec.halo_code
                );
            end if;
   
         -- Business Rule:  Validate the Halo Code.  Find the existing MP Group for update/nullify, by specified Halo Code
         -- DL: CHECK
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is not null )
            then
                v_master_id := mpd_lookups.get_mp_group_master_id(v_halo_code);
                if v_master_id is not null then
                    log_debug('IMPORT_MP_GRP',
                              'Found existing MP Group (ID='
                              || to_char(v_master_id)
                              || ') for Other operation (having HALO_CODE='
                              || v_halo_code
                              || ')');

                else
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_mp_grp,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_invalid_halo_code,
                        p_result_text       => 'HALO_CODE is invalid!',
                        p_bad_field         => 'HALO_CODE',
                        p_bad_value         => c_rec.halo_code
                    );
                end if;

            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is present
            if c_rec.halo_code_source is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_mpd_st_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the PRODUCT_TYPE_CODE is present
            if c_rec.product_type_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_prd_type_code,
                    p_result_text       => 'PRODUCT_TYPE_CODE is missing!',
                    p_bad_field         => 'PRODUCT_TYPE_CODE',
                    p_bad_value         => c_rec.product_type_code
                );
            end if;
         
         -- Business Rule:  Check the PRODUCT_TYPE_CODE is valid
            if
                c_rec.product_type_code is not null
                and v_product_type_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_prd_type_code,
                    p_result_text       => 'PRODUCT_TYPE_CODE is invalid!',
                    p_bad_field         => 'PRODUCT_TYPE_CODE',
                    p_bad_value         => c_rec.product_type_code
                );
            end if;

         -- Business Rule:  Check the NAME_VARIATION_TYPE_CODE is present
            if c_rec.name_variation_type_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_nvt_code,
                    p_result_text       => 'NAME_VARIATION_TYPE_CODE is missing!',
                    p_bad_field         => 'NAME_VARIATION_TYPE_CODE',
                    p_bad_value         => c_rec.name_variation_type_code
                );
            end if;
         
         -- Business Rule:  Check the NAME_VARIATION_TYPE_CODE is valid
            if
                c_rec.name_variation_type_code is not null
                and v_nvt_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_nvt_code,
                    p_result_text       => 'NAME_VARIATION_TYPE_CODE is invalid!',
                    p_bad_field         => 'NAME_VARIATION_TYPE_CODE',
                    p_bad_value         => c_rec.name_variation_type_code
                );
            end if;

         -- Business Rule:  Check the HALO_CODE_PARENT is present
            if c_rec.halo_code_parent is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_parent_halo_code,
                    p_result_text       => 'HALO_CODE_PARENT is missing!',
                    p_bad_field         => 'HALO_CODE_PARENT',
                    p_bad_value         => c_rec.halo_code_parent
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_PARENT is valid
            if
                c_rec.halo_code_parent is not null
                and v_parent_master_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_parent_halo_code,
                    p_result_text       => 'HALO_CODE_PARENT is invalid!',
                    p_bad_field         => 'HALO_CODE_PARENT',
                    p_bad_value         => c_rec.halo_code_parent
                );
            end if;

         -- DEDUPLICATION FOR CREATE SCENARIO
            if ( v_operation_type = mpd_import_json.k_operation_type_create ) then 

            -- Check for existing MP Group with the same name (deduplicate)
                v_master_id := mpd_lookups.get_mp_group_master_id_by_name(c_rec.group_name);
                log_debug('IMPORT_MP_GRP',
                          'Found existing MP Group (Master ID='
                          || to_char(v_master_id)
                          || ') with the name '
                          || c_rec.group_name
                          || ')');

            -- Business Rule: Treat Create of existing MP Group as Update, override any HALO_CODE specified
                if ( v_master_id is not null ) then
                    v_operation_type := mpd_import_json.k_operation_type_update;
                    v_halo_code := mpd_lookups.get_mp_group_code(v_master_id);
                end if;

            end if;

         -- By Operation Type
            case v_operation_type
                when mpd_import_json.k_operation_type_create then   -- Insert

               -- Create Master + Revision
                    v_master_id := master.create_initial_revision_mp_grp(
                        p_title       => c_rec.group_name,
                        p_description => c_rec.group_name,
                        p_source_key  => v_sender_local_code
                    );

                    v_revision := 1;
                    log_debug('IMPORT_MP_GRP', 'Created new Master ID for Product Group; new v_halo_code='
                                               || v_halo_code
                                               || ', v_master_id='
                                               || v_master_id
                                               || ', v_revision='
                                               || v_revision
                                               || ', for Group='
                                               || c_rec.group_name);
            
            
            -- For Update/Nullify, find existing Master ID
                else

               -- By Operation Type
                    case v_operation_type
                        when mpd_import_json.k_operation_type_update then   -- Update

                     -- Update the Master
                            v_revision := master.create_new_revision(
                                p_master_id   => v_master_id,
                                p_deactivated => 0,
                                p_product_id  => null,
                                p_source_key  => v_sender_local_code
                            );

                            log_debug('IMPORT_MP_GRP',
                                      'Product Group insert: created new Revision='
                                      || to_char(v_revision)
                                      || ' for Update of Product Group (for Product having HALO_CODE='
                                      || v_halo_code
                                      || ')');

                        when mpd_import_json.k_operation_type_nullify then   -- Nullify
                     
                     -- Nullify the Master
                            v_revision := master.nullify_master(p_master_id => v_master_id);
                            log_debug('IMPORT_MP_GRP',
                                      'Product Group insert: nullified Master_ID='
                                      || to_char(v_master_id)
                                      || ' for Nullification of Product Group (for Product having HALO_CODE='
                                      || v_halo_code
                                      || ')');

                    end case;
            end case;

         -- Assign new HALO_CODE - N.B. For Mastered entities, it's based on the Master ID
            v_halo_code := 'PGR' || trim(to_char(v_master_id)); 

         -- Insert the record in MPD_MP_GROUP
            v_pk := seq_mpd_mp_group_pk.nextval;
            insert into mpd_mp_group tgt (
                tgt.mpd_mp_group_id,
                tgt.master_id,
                tgt.revision,
                tgt.mpd_st_source_id,
                tgt.name_variation_type_id,
                tgt.product_type_id,
                tgt.comment_mp_group,
                tgt.sender_local_code
            ) values ( v_pk,                           -- MPD_MP_GROUP_ID
                       v_master_id,                    -- MASTER_ID
                       v_revision,                     -- REVISION
                       v_mpd_st_source_id,             -- MPD_ST_SOURCE_ID
                       v_nvt_id,                       -- NAME_VARIATION_TYPE_ID
                       v_product_type_id,              -- PRODUCT_TYPE_ID
                       c_rec.comment_mp_group,         -- COMMENT_MP_GROUP
                       c_rec.sender_local_code         -- SENDER_LOCAL_CODE
                        );

         -- Update the MASTER_TITLE in GPM
            update gom_process_master tgt
            set
                tgt.master_title = c_rec.group_name
            where
                    tgt.master_id = v_master_id
                and tgt.revision = v_revision;
         
         -- Assign the Products to this MP Group
            import_mp_grp_mps(
                p_json_text       => p_json_text,
                p_msg_pk          => p_msg_pk,
                p_group_master_id => v_master_id,
                p_group_revision  => v_revision,
                p_mp_seq_num      => c_rec.seq_num1
            );

         -- Optional:  Set or unset the Parent Sci Ing. Group / NPCG
         -- This is correct to point to Sci Ing. Group (NPCG), which is the parent of a Product Group (PBG)
         -- This relationship never uses LINKED_RECORDS
            if v_parent_master_id is not null then
                master.set_parent(
                    p_master_id => v_master_id,
                    p_revision  => v_revision,
                    p_parent_id => v_parent_master_id
                );
            end if;

         -- Trigger event for new/updated/nullified  Sci Ing Group (Manual SP)
            case c_rec.operation_type
                when mpd_import_json.k_operation_type_create then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (PRODUCT_GRP_CREATED)...');
                    event_management.product_grp_created(
                        p_mp_group_id    => v_pk,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_mp_grp,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => c_rec.halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Product Group Inserted successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_update then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (PRODUCT_GRP_UPDATED)...');
                    event_management.product_grp_updated(
                        p_mp_group_id    => v_pk,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_mp_grp,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => c_rec.halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Product Group Updated successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_nullify then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (PRODUCT_GRP_NULLIFIED)...');
                    event_management.product_grp_nullified(
                        p_mp_group_id    => v_pk,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_mp_grp,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => c_rec.halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Product Group Nullified successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

            end case;

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_mp_grp,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code,
                p_halo_code_out     => v_halo_code,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mp_grp;

   -- This parses a MP JSON, which can contain references to many Groups, and links them to associated Groups (new current)
   -- N.B. Relationship between MP + MP GROUP is via LINKED_RECORDS, not Parent
   -- Decision:  Empty Group (Name + NPCG ref. only) to be sent 1st.  Products will contain references to Groups.
    procedure import_mp_grps (
        p_json_text    in clob,
        p_msg_pk       in number,
        p_mp_master_id in number,
        p_mp_revision  in number,
        p_mp_seq_num   in number
    ) is
   
      --v_operation_type           NUMBER;
        v_halo_code_grp         mpd_mp_group.halo_code%type;
        v_mp_group_id           mpd_mp_group.mpd_mp_group_id%type;
        v_grp_master_id         mpd_mp_group.master_id%type;
        v_grp_revision          mpd_mp_group.revision%type;
        v_prd_operation_type    number;
        v_prd_halo_code         mpd_mp.halo_code%type;
        v_prd_sender_local_code mpd_mp.sender_local_code%type;
    begin
        log_debug('IMPORT_MP_GRP', 'IMPORT_MP_GRPS');

      -- Clear all Groups linked to this product (all revisions?) - in a transaction, we'll roll back if error 
      -- Peter says MASTER_ID should be the parent, and LINKED_MASTER_ID the child, which means:
      --    So MASTER_ID + REVISION represent the Group
      --    and LINKED_MASTER_ID represents the Product
        delete from halo.gom_process_master_linked_records l
        where
                linked_master_id = p_mp_master_id
            and link_type_id = master.k_gpm_lr_lt_child_rec
            and reason = master.k_gpm_lr_reason_pbg_to_mp;

      --LOG_DEBUG('IMPORT_MP_GRPS', 'Processing p_MPD_MP_ID=' || p_MPD_MP_ID);
        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.halo_code_group,
                src.rn,
                src.prd_operation_type,
                src.prd_halo_code,
                src.prd_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        upper(trim(j.halo_code_group)) halo_code_group,
                        row_number()
                        over(partition by j.seq_num1,
                                          j.seq_num2,
                                   trim(j.halo_code_group)
                             order by
                                 1 nulls last
                        )                              rn,  -- No duplicate MP ref
                        j.prd_operation_type           prd_operation_type,
                        upper(trim(j.prd_halo_code))   prd_halo_code,
                        trim(j.prd_sender_local_code)  prd_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.MPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    prd_operation_type number path '$.OPERATION_TYPE',
                                    prd_halo_code varchar2 path '$.HALO_CODE',
                                    prd_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.HALO_CODE_MP_GROUPS[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            halo_code_group varchar2 path '$'
                                        )
                                )
                            )
                        j
                    where
                        j.seq_num1 = p_mp_seq_num
                ) src
            where
                    src.rn = 1
                and src.halo_code_group is not null
        ) loop
            log_debug('IMPORT_MP_GRPS', 'Processing ING HALO_CODE_GROUP=' || c_rec.halo_code_group);
            v_halo_code_grp := c_rec.halo_code_group;
            v_mp_group_id := mpd_lookups.get_mp_group_master_id(v_halo_code_grp);

         -- Business Rule:  Check the HALO_CODE was specified
            if
                v_halo_code_grp is not null
                and v_mp_group_id is null
            then
            --v_op_result_code := 901;
            --v_op_result_text := 'HALO_CODE_GROUP is invalid!';               
            --RAISE_APPLICATION_ERROR (k_EX_BUSINESS_RULE_VIOLATION, v_op_result_text);
            --LOG_ERROR ('IMPORT_MP_GRPS', 'Business Rule violation: ' || v_op_result_text);
                null;
            end if;
         
         -- Lookup the referenced Group
            v_grp_master_id := mpd_lookups.get_mp_group_master_id(p_halo_code => v_halo_code_grp);
            if v_grp_master_id is not null then
                v_grp_revision := master.get_last_revision(p_master_id => v_grp_master_id);
            end if;

         -- Business Rule:  Check the HALO_CODE was valid!
            if v_grp_master_id is null then
            --v_op_result_code := 902;
            --v_op_result_text := 'HALO_CODE ''' || v_halo_code_grp || ''' is invalid or cannot be found!';               
            --RAISE_APPLICATION_ERROR (k_EX_BUSINESS_RULE_VIOLATION, v_op_result_text);
            --LOG_ERROR ('IMPORT_MP_GRPS', 'Business Rule violation: ' || v_op_result_text);
                null;
            end if;
            log_debug('IMPORT_MP_GRPS',
                      'DEBUG Processing p_MP_Master_ID='
                      || to_char(p_mp_master_id)
                      || ', HALO_CODE_GRP='
                      || v_halo_code_grp
                      || ' having v_grp_master_id='
                      || v_grp_master_id
                      || ', v_grp_revision='
                      || v_grp_revision);

         -- Set or unset the MPs Parent PBG - 1:M
         -- Doesn't work out with MHRA data; we can set the parent anyway, but it may be overwritten
         --MASTER.SET_PARENT (p_Master_ID => v_grp_master_id, p_Revision => v_grp_revision, p_Parent_ID => p_Group_Master_ID);

         -- Relate the Product to the Group (PBG) - M:M for Martin
         -- Peter says MASTER_ID should be the parent, and LINKED_MASTER_ID the child, which means:
         --    So MASTER_ID + REVISION represent the Group
         --    and LINKED_MASTER_ID represents the Product
         -- For Link Type, use list:  SELECT LV_CHARVAL1 A, LV_NUMVAL1 B FROM GOM_LV WHERE LV_REFID = 111 ORDER BY 1 ASC
            master.link_record(
                p_master_id        => v_grp_master_id,
                p_revision         => v_grp_revision,
                p_linked_master_id => p_mp_master_id,
                p_link_type_id     => master.k_gpm_lr_lt_child_rec,
                p_reason           => master.k_gpm_lr_reason_pbg_to_mp
            );
         
         -- Call PI/SP
         -- covered by MP?
         --EVENT_MANAGEMENT.PRODUCT_GRP_LINKED (p_GRP_MASTER_ID => v_grp_master_id, p_MPD_MP_MASTER_ID => p_MP_Master_ID);
        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_product,
                p_operation_type    => v_prd_operation_type,
                p_sender_local_code => v_prd_sender_local_code,
                p_halo_code_in      => v_prd_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mp_grps;

    procedure import_mp_names (
        p_json_text  in clob,
        p_msg_pk     in number,
        p_mpd_mp_id  in number,
        p_mp_seq_num in number
    ) is

        v_mpd_st_source_id      mpd_mp_name.mpd_st_source_id%type;
        v_prd_operation_type    number;
        v_prd_halo_code         mpd_mp.halo_code%type;
        v_prd_sender_local_code mpd_mp.sender_local_code%type;
    begin
        log_debug('IMPORT_MP_NAMES',
                  'Processing p_MPD_MP_ID=' || to_char(p_mpd_mp_id));
        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.halo_code_source,
                src.name_variation,
                src.language_code,
                src.sender_local_code,
                src.rn,
                src.prd_operation_type,
                src.prd_halo_code,
                src.prd_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        upper(trim(j.halo_code_source)) halo_code_source,
                        trim(j.name_variation)          name_variation,
                        upper(trim(j.language_code))    language_code,
                        trim(j.sender_local_code)       sender_local_code,
                        row_number()
                        over(partition by j.seq_num1, j.name_variation
                             order by
                                 j.sender_local_code nulls last
                        )                               rn,  -- No duplicate HALO_CODE
                        j.prd_operation_type            prd_operation_type,
                        upper(trim(j.prd_halo_code))    prd_halo_code,
                        trim(j.prd_sender_local_code)   prd_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.MPS[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    prd_operation_type number path '$.OPERATION_TYPE',
                                    prd_halo_code varchar2 path '$.HALO_CODE',
                                    prd_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.NAMES[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                                            name_variation varchar2 path '$.NAME_VARIATION',
                                            language_code varchar2 path '$.LANGUAGE_CODE',
                                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                        )
                                )
                            )
                        j
                    where
                            j.seq_num1 = p_mp_seq_num
                        and j.name_variation is not null
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_MP_NAMES', 'Processing NAME_VARIATION=' || c_rec.name_variation);
         
         -- Grab Substance level vars for log
            v_prd_operation_type := c_rec.prd_operation_type;
            v_prd_halo_code := c_rec.prd_halo_code;
            v_prd_sender_local_code := c_rec.prd_sender_local_code;
         
         -- Translations / lookups
            v_mpd_st_source_id := mpd_lookups.get_source_id(p_halo_code => c_rec.halo_code_source);
         

         -- Translations: source lookup
            if c_rec.halo_code_source is not null then
                v_mpd_st_source_id := mpd_lookups.get_source_id(c_rec.halo_code_source);
            else
            -- Business Rule:  Check the HALO_CODE_SOURCE is present (if not, warn only)
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => v_prd_operation_type,
                    p_sender_local_code => v_prd_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_mpd_st_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => v_prd_operation_type,
                    p_sender_local_code => v_prd_sender_local_code,
                    p_halo_code_in      => v_prd_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Insert the record
            insert into mpd_mp_name tgt (
                mpd_mp_name_id,
                mpd_mp_id,
                mpd_st_source_id,
                name_variation,
                language_code,
                sender_local_code
            ) values ( seq_mpd_mp_name_pk.nextval,   -- MPD_MP_NAME_ID,
                       p_mpd_mp_id,                  -- MPD_MP_ID,
                       v_mpd_st_source_id,            -- MPD_ST_SOURCE_ID
                       c_rec.name_variation,         -- NAME_VARIATION,
                       c_rec.language_code,          -- LANGUAGE_CODE,
                       c_rec.sender_local_code       -- SENDER_LOCAL_CODE
                        );

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_product,
                p_operation_type    => v_prd_operation_type,
                p_sender_local_code => v_prd_sender_local_code,
                p_halo_code_in      => v_prd_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mp_names;

   -- Load Medicinal Product
   -- Decision:  It includes reference to Product Groups (PBGs)
   -- Decision:  It excludes reference to Licenses
    procedure import_mp (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_count             number;
        v_master_id         mpd_mp.master_id%type;
        v_revision          mpd_mp.revision%type;
        v_mp_id             mpd_mp.mpd_mp_id%type;
        v_mp_prev_id        mpd_mp.mpd_mp_id%type;
        v_auth_type_id      mpd_mp.auth_type_id%type;
        v_prd_type_id       mpd_mp.product_type_id%type;
        v_mfl_id            mpd_mp.mpd_st_mfl_id%type;
        v_mpd_st_source_id  mpd_mp.mpd_st_source_id%type;
        v_mah_org_id        mpd_mp.mah_org_id%type;
        v_owner_org_id      gom_process_master.master_orgentity_id%type;
        v_halo_code         mpd_mp.halo_code%type;
      --v_created_date           TIMESTAMP := CURRENT_TIMESTAMP;
      --v_created_by             VARCHAR2(60 CHAR) := 'CURRENT_USER TO DO';
        v_operation_type    number := 1;
        v_sender_local_code varchar2(60 char);
    begin
        log_debug('IMPORT_MP', 'BEGIN');

      -- Debug no action on MP section
        if false then
            if v_count = 0 then

            -- Debug:  Check count at level: $.HALO_message.MPD_entities[*]
                select
                    count(1)
                into v_count
                from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities[*]'
                        columns (
                            seq_num1 for ordinality
                        )
                    );

                log_debug('IMPORT_MP',
                          'Found '
                          || to_char(v_count)
                          || ' records for JSON path: $.HALO_message.MPD_entities[*]');
                if v_count = 0 then
               -- Debug:  Check count at level: $.HALO_message.MPD_entities.MPS[*]
                    select
                        count(1)
                    into v_count
                    from
                        json_table ( p_json_text, '$.HALO_message.MPD_entities.MPS[*]'
                            columns (
                                seq_num1 for ordinality
                            )
                        );

                    log_debug('IMPORT_MP',
                              'Found '
                              || to_char(v_count)
                              || ' records for JSON path: $.HALO_message.MPD_entities.MPS[*]');
                    if v_count = 0 then
                  -- Debug:  Check count at level: $.HALO_message
                        select
                            count(1)
                        into v_count
                        from
                            json_table ( p_json_text, '$.HALO_message[*]'
                                columns (
                                    seq_num1 for ordinality
                                )
                            );

                        log_debug('IMPORT_MP',
                                  'Found '
                                  || to_char(v_count)
                                  || ' records for JSON path: $.HALO_message[*]');
                        if v_count = 0 then
                     -- Debug print JSON out
                            log_debug('IMPORT_MP',
                                      'p_JSON_Text='
                                      || substr(p_json_text, 1, 1900));
                        end if;

                    end if;

                end if;

            end if;

        end if;

        for c_rec in (
            select
                j.seq_num1                       seq_num1,
                j.operation_type                 operation_type,
                upper(trim(j.halo_code))         halo_code,
                upper(trim(j.halo_code_source))  halo_code_source,
            -- HALO_CODE_PI is system derived, not imported
                upper(trim(j.halo_code_mfl))     halo_code_mfl,
                upper(trim(j.product_type_code)) product_type_code,
                upper(trim(j.auth_type_code))    auth_type_code,
                trim(j.sender_local_code)        sender_local_code,
                trim(j.info_date)                info_date,
                trim(j.product_code)             product_code,
                trim(j.full_name)                full_name,
                trim(j.invented_name_part)       invented_name_part,
                trim(j.scientific_name_part)     scientific_name_part,
                trim(j.strength_part)            strength_part,
                trim(j.pharm_form_part)          pharm_form_part,
                trim(j.formulation_part)         formulation_part,
                trim(j.intended_use_part)        intended_use_part,
                trim(j.target_pop_part)          target_pop_part,
                trim(j.container_pack_part)      container_pack_part,
                trim(j.device_part)              device_part,
                trim(j.trademark_name_part)      trademark_name_part,
                trim(j.time_period_part)         time_period_part,
                trim(j.delimiter_part)           delimiter_part,
                trim(j.product_other_name)       product_other_name,
                trim(j.product_short_name)       product_short_name,
                trim(j.product_generic_name)     product_generic_name,
                trim(j.product_company_name)     product_company_name,
                trim(j.orphan_designation_flag)  orphan_designation_flag,
                trim(j.orphan_indication_type)   orphan_indication_type,
                trim(j.orphan_procedure_num)     orphan_procedure_num,
                trim(j.orphan_auth_status)       orphan_auth_status,
                trim(j.orphan_auth_date)         orphan_auth_date,
                trim(j.orphan_designation_num)   orphan_designation_num,
                trim(j.additional_monitoring)    additional_monitoring,
                trim(j.special_measures)         special_measures,
                trim(j.paediatric_use_flag)      paediatric_use_flag,
                trim(j.mah_org_code)             mah_org_code,
                trim(j.owner_org_code)           owner_org_code,
                trim(j.effective_date)           effective_date,
                trim(j.withdrawn_date)           withdrawn_date,
                trim(j.flavour_part)             flavour_part,
                upper(trim(j.country_iso2_code)) country_iso2_code,
                trim(j.jurisdiction)             jurisdiction,
                trim(j.language_code)            language_code,
                trim(j.comment_product)          comment_product
            from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities.MPS[*]'
                        columns (
                            seq_num1 for ordinality,
                            operation_type number path '$.OPERATION_TYPE',
                            halo_code varchar2 path '$.HALO_CODE',
                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
               -- HALO_CODE_PI is system derived, not imported
                            halo_code_mfl varchar2 path '$.HALO_CODE_MFL',
                            product_type_code varchar2 path '$.PRODUCT_TYPE_CODE',
                            auth_type_code varchar2 path '$.AUTH_TYPE_CODE',
                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                            info_date date path '$.INFO_DATE',
                            product_code varchar2 path '$.PRODUCT_CODE',
                            full_name varchar2 path '$.FULL_NAME',
                            invented_name_part varchar2 path '$.INVENTED_NAME_PART',
                            scientific_name_part varchar2 path '$.SCIENTIFIC_NAME_PART',
                            strength_part varchar2 path '$.STRENGTH_PART',
                            pharm_form_part varchar2 path '$.PHARM_FORM_PART',
                            formulation_part varchar2 path '$.FORMULATION_PART',
                            intended_use_part varchar2 path '$.INTENDED_USE_PART',
                            target_pop_part varchar2 path '$.TARGET_POP_PART',
                            container_pack_part varchar2 path '$.CONTAINER_PACK_PART',
                            device_part varchar2 path '$.DEVICE_PART',
                            trademark_name_part varchar2 path '$.TRADEMARK_NAME_PART',
                            time_period_part varchar2 path '$.TIME_PERIOD_PART',
                            flavour_part varchar2 path '$.FLAVOUR_PART',
                            delimiter_part varchar2 path '$.DELIMITER_PART',
                            product_other_name varchar2 path '$.PRODUCT_OTHER_NAME',
                            product_short_name varchar2 path '$.PRODUCT_SHORT_NAME',
                            product_generic_name varchar2 path '$.PRODUCT_GENERIC_NAME',
                            product_company_name varchar2 path '$.PRODUCT_COMPANY_NAME',
                            orphan_designation_flag varchar2 path '$.ORPHAN_DESIGNATION_FLAG',
                            orphan_indication_type varchar2 path '$.ORPHAN_INDICATION_TYPE',
                            orphan_procedure_num varchar2 path '$.ORPHAN_PROCEDURE_NUM',
                            orphan_auth_status varchar2 path '$.ORPHAN_AUTH_STATUS',
                            orphan_auth_date date path '$.ORPHAN_AUTH_DATE',
                            orphan_designation_num varchar2 path '$.ORPHAN_DESIGNATION_NUM',
                            additional_monitoring varchar2 path '$.ADDITIONAL_MONITORING',
                            special_measures varchar2 path '$.SPECIAL_MEASURES',
                            paediatric_use_flag varchar2 path '$.PAEDIATRIC_USE_FLAG',
                            mah_org_code varchar2 path '$.MAH_ORG_CODE',
                            owner_org_code varchar2 path '$.OWNER_ORG_CODE',
                            effective_date date path '$.EFFECTIVE_DATE',
                            withdrawn_date date path '$.WITHDRAWN_DATE',
                            country_iso2_code varchar2 path '$.COUNTRY_ISO2_CODE',
                            jurisdiction varchar2 path '$.JURISDICTION',
                            language_code varchar2 path '$.LANGUAGE_CODE',
                            comment_product varchar2 path '$.COMMENT'
                        )
                    )
                j
        ) loop
            log_debug('IMPORT_MP', 'Processing record, OPERATION_TYPE=' || c_rec.operation_type);
      
         -- Reset variables
            v_mp_id := seq_mpd_mp_pk.nextval;
            v_mp_prev_id := null;
            v_halo_code := c_rec.halo_code;
            v_auth_type_id := null;
         --v_created_date        := NULL;  -- Testing only, remove
         --v_created_by        := NULL;  -- Testing only, remove
            v_operation_type := c_rec.operation_type;
            v_sender_local_code := c_rec.sender_local_code;

         -- Translations / lookups
            v_mfl_id := mpd_lookups.get_mfl_id(p_halo_code => c_rec.halo_code_mfl);
            v_mpd_st_source_id := mpd_lookups.get_source_id(p_halo_code => c_rec.halo_code_source);
            v_auth_type_id := nvl(
                mpd_lookups.get_auth_type_id(p_halo_code => c_rec.auth_type_code),
                mpd_lookups.k_at_authorised_id
            );

            v_prd_type_id := nvl(
                mpd_lookups.get_product_type_id(p_halo_code => c_rec.product_type_code),
                mpd_lookups.k_product_type_medicine_id
            );

            v_mah_org_id := mpd_lookups.get_org_master_id_cnn(p_halo_code => c_rec.mah_org_code);
            v_owner_org_id := mpd_lookups.get_org_master_id_cnn(p_halo_code => c_rec.owner_org_code);

         -- Business Rule:  Check the OPERATION_TYPE is present
            if c_rec.operation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_operation_type,
                    p_result_text       => 'OPERATION_TYPE is missing!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update, mpd_import_json.k_operation_type_nullify
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_operation_type,
                    p_result_text       => 'OPERATION_TYPE is invalid!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule: Check the HALO_CODE was specified
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is null )
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => v_operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_halo_code,
                    p_result_text       => 'HALO_CODE is mandatory for all Operation Types except Create!',
                    p_bad_field         => 'HALO_CODE',
                    p_bad_value         => c_rec.halo_code
                );
            end if;
   
         -- Business Rule:  Validate the Halo Code.  Find the existing MP Group for update/nullify, by specified Halo Code
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is not null )
            then
                v_master_id := mpd_lookups.get_mp_master_id(v_halo_code);
                if v_master_id is not null then
                    log_debug('IMPORT_MP',
                              'Found existing MP Group (ID='
                              || to_char(v_master_id)
                              || ') for Other operation (having HALO_CODE='
                              || v_halo_code
                              || ')');

                else
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_product,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_invalid_halo_code,
                        p_result_text       => 'HALO_CODE is invalid!',
                        p_bad_field         => 'HALO_CODE',
                        p_bad_value         => c_rec.halo_code
                    );
                end if;

            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is present
            if c_rec.halo_code_source is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_mpd_st_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the PRODUCT_TYPE_CODE is present
            if c_rec.product_type_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_prd_type_code,
                    p_result_text       => 'PRODUCT_TYPE_CODE is missing!',
                    p_bad_field         => 'PRODUCT_TYPE_CODE',
                    p_bad_value         => c_rec.product_type_code
                );
            end if;
         
         -- Business Rule:  Check the PRODUCT_TYPE_CODE is valid
            if
                c_rec.product_type_code is not null
                and v_prd_type_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_prd_type_code,
                    p_result_text       => 'PRODUCT_TYPE_CODE is invalid!',
                    p_bad_field         => 'PRODUCT_TYPE_CODE',
                    p_bad_value         => c_rec.product_type_code
                );
            end if;

         -- Business Rule:  Check the AUTH_TYPE_CODE is present
            if c_rec.auth_type_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_auth_type_code,
                    p_result_text       => 'AUTH_TYPE_CODE is missing!',
                    p_bad_field         => 'AUTH_TYPE_CODE',
                    p_bad_value         => c_rec.auth_type_code
                );
            end if;
         
         -- Business Rule:  Check the AUTH_TYPE_CODE is valid
            if
                c_rec.auth_type_code is not null
                and v_auth_type_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_auth_type_code,
                    p_result_text       => 'AUTH_TYPE_CODE is invalid!',
                    p_bad_field         => 'AUTH_TYPE_CODE',
                    p_bad_value         => c_rec.auth_type_code
                );
            end if;

         -- Business Rule:  Check the MAH_ORG_CODE is present
            if c_rec.mah_org_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_mah_org_code,
                    p_result_text       => 'MAH_ORG_CODE is missing!',
                    p_bad_field         => 'MAH_ORG_CODE',
                    p_bad_value         => c_rec.mah_org_code
                );
            end if;
         
         -- Business Rule:  Check the MAH_ORG_CODE is valid
            if
                c_rec.mah_org_code is not null
                and v_mah_org_id is null
            then
            -- Raise Business Rule k_ENTITY_TYPE_PRODUCT
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_product,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_mah_org_code,
                    p_result_text       => 'MAH_ORG_CODE is invalid!',
                    p_bad_field         => 'MAH_ORG_CODE',
                    p_bad_value         => c_rec.mah_org_code
                );
            end if;

         -- Allocate new PK
            v_mp_id := seq_mpd_mp_pk.nextval;
         
         -- By Operation Type
            case v_operation_type
                when mpd_import_json.k_operation_type_create then   -- Insert
            
               -- Create new Master record
                    v_master_id := master.create_initial_revision_mp(
                        p_title       => c_rec.full_name,
                        p_description => c_rec.full_name,
                        p_product_id  => v_mp_id,
                        p_source_key  => v_sender_local_code,
                        p_owner_id    => v_owner_org_id
                    );

                    v_revision := 1;
                when mpd_import_json.k_operation_type_update then   -- Update
            
               -- Update the Master
                    v_revision := master.create_new_revision(
                        p_master_id   => v_master_id,
                        p_deactivated => null,
                        p_product_id  => v_mp_id,
                        p_source_key  => v_sender_local_code,
                        p_owner_id    => v_owner_org_id
                    );
                when mpd_import_json.k_operation_type_nullify then   -- Nullify
            
               -- Nullify the Master
                    v_revision := master.nullify_master(
                        p_master_id  => v_master_id,
                        p_product_id => v_mp_id,
                        p_source_key => v_sender_local_code,
                        p_owner_id   => v_owner_org_id
                    );
            end case;        

         -- Assign new HALO_CODE - N.B. For Mastered entities, it's based on the Master ID
            v_halo_code := 'PRD' || trim(to_char(v_master_id)); 
         
         -- Insert MP record
            log_debug('IMPORT_MP', 'Inserting record for Master_ID='
                                   || v_master_id
                                   || ', Revision='
                                   || v_revision);
            insert into mpd_mp tgt (
                mpd_mp_id,
                mpd_st_mfl_id,
                master_id,
                revision,
                product_type_id,
                auth_type_id,
                sender_local_code,
                info_date,
                product_code,
                invented_name_part,
                scientific_name_part,
                strength_part,
                pharm_form_part,
                formulation_part,
                intended_use_part,
                target_pop_part,
                container_pack_part,
                device_part,
                trademark_name_part,
                time_period_part,
                delimiter_part,
                product_other_name,
                product_short_name,
                product_generic_name,
                orphan_designation_flag,
                orphan_indication_type,
                orphan_procedure_num,
                orphan_auth_status,
                orphan_auth_date,
                orphan_designation_num,
                additional_monitoring,
                special_measures,
                paediatric_use_flag,
                halo_code_mfl,
                effective_date,
                product_company_name,
                mpd_st_source_id,
                withdrawn_date,
                flavour_part,
                mah_org_id,
                country_iso2_code,
                jurisdiction,
                language_code,
                comment_product
            ) values ( v_mp_id,                          -- MPD_MP_ID,
                       v_mfl_id,                         -- MPD_ST_MFL_ID,
                       v_master_id,                      -- MASTER_ID,
                       v_revision,                       -- REVISION,
                       v_prd_type_id,                    -- PRODUCT_TYPE_ID,
                       v_auth_type_id,                   -- AUTH_TYPE_ID,
                       c_rec.sender_local_code,          -- SENDER_LOCAL_CODE,
                       c_rec.info_date,                  -- INFO_DATE,
                       c_rec.product_code,               -- PRODUCT_CODE,
                       c_rec.invented_name_part,         -- INVENTED_NAME_PART,
                       c_rec.scientific_name_part,       -- SCIENTIFIC_NAME_PART,
                       c_rec.strength_part,              -- STRENGTH_PART,
                       c_rec.pharm_form_part,            -- PHARM_FORM_PART,
                       c_rec.formulation_part,           -- FORMULATION_PART,
                       c_rec.intended_use_part,          -- INTENDED_USE_PART,
                       c_rec.target_pop_part,            -- TARGET_POP_PART,
                       c_rec.container_pack_part,        -- CONTAINER_PACK_PART,
                       c_rec.device_part,                -- DEVICE_PART,
                       c_rec.trademark_name_part,        -- TRADEMARK_NAME_PART,
                       c_rec.time_period_part,           -- TIME_PERIOD_PART,
                       c_rec.delimiter_part,             -- DELIMITER_PART,
                       c_rec.product_other_name,         -- PRODUCT_OTHER_NAME,
                       c_rec.product_short_name,         -- PRODUCT_SHORT_NAME,
                       c_rec.product_generic_name,       -- PRODUCT_GENERIC_NAME,
                       c_rec.orphan_designation_flag,    -- ORPHAN_DESIGNATION_FLAG,
                       c_rec.orphan_indication_type,     -- ORPHAN_INDICATION_TYPE,
                       c_rec.orphan_procedure_num,       -- ORPHAN_PROCEDURE_NUM,
                       c_rec.orphan_auth_status,         -- ORPHAN_AUTH_STATUS,
                       c_rec.orphan_auth_date,           -- ORPHAN_AUTH_DATE,
                       c_rec.orphan_designation_num,     -- ORPHAN_DESIGNATION_NUM,
                       c_rec.additional_monitoring,      -- ADDITIONAL_MONITORING,
                       c_rec.special_measures,           -- SPECIAL_MEASURES,
                       c_rec.paediatric_use_flag,        -- PAEDIATRIC_USE_FLAG,
                       c_rec.halo_code_mfl,              -- HALO_CODE_MFL,
                       c_rec.effective_date,             -- EFFECTIVE_DATE,
                       c_rec.product_company_name,       -- PRODUCT_COMPANY_NAME,
                       v_mpd_st_source_id,               -- MPD_ST_SOURCE_ID,
                       c_rec.withdrawn_date,             -- WITHDRAWN_DATE,
                       c_rec.flavour_part,               -- FLAVOUR_PART,
                       v_mah_org_id,                     -- MAH_ORG_CODE,
                       c_rec.country_iso2_code,          -- COUNTRY_ISO2_CODE,   -- DECODE TO DO
                       c_rec.jurisdiction,               -- JURISDICTION,
                       c_rec.language_code,              -- LANGUAGE_CODE
                       c_rec.comment_product             -- COMMENT_PRODUCT
                        );

         -- Import all child sections for a MP
            import_mp_names(
                p_json_text  => p_json_text,
                p_msg_pk     => p_msg_pk,
                p_mpd_mp_id  => v_mp_id,
                p_mp_seq_num => c_rec.seq_num1
            );

            import_mp_atc(
                p_json_text  => p_json_text,
                p_msg_pk     => p_msg_pk,
                p_mpd_mp_id  => v_mp_id,
                p_mp_seq_num => c_rec.seq_num1
            );

            import_mp_ind(
                p_json_text  => p_json_text,
                p_msg_pk     => p_msg_pk,
                p_mpd_mp_id  => v_mp_id,
                p_mp_seq_num => c_rec.seq_num1
            );

            import_mp_mpid(
                p_json_text  => p_json_text,
                p_msg_pk     => p_msg_pk,
                p_mpd_mp_id  => v_mp_id,
                p_mp_seq_num => c_rec.seq_num1
            );
         --IMPORT_MP_CUSTOM_FIELDS (p_JSON_Text => p_JSON_Text, p_Msg_PK => p_Msg_PK, p_MPD_MP_ID => v_mp_id, p_MP_Seq_Num => c_rec.SEQ_NUM1);
            import_mp_package(
                p_json_text  => p_json_text,
                p_msg_pk     => p_msg_pk,
                p_mpd_mp_id  => v_mp_id,
                p_mp_seq_num => c_rec.seq_num1
            );

            import_mp_pp(
                p_json_text  => p_json_text,
                p_msg_pk     => p_msg_pk,
                p_mpd_mp_id  => v_mp_id,
                p_mp_seq_num => c_rec.seq_num1
            );

            import_mp_prev_dev_prd(
                p_json_text  => p_json_text,
                p_msg_pk     => p_msg_pk,
                p_mpd_mp_id  => v_mp_id,
                p_mp_seq_num => c_rec.seq_num1
            );

            import_mp_grps(
                p_json_text    => p_json_text,
                p_msg_pk       => p_msg_pk,
                p_mp_master_id => v_master_id,
                p_mp_revision  => v_revision,
                p_mp_seq_num   => c_rec.seq_num1
            );  -- New: many Groups referenced from MP

         -- Update the MASTER_TITLE in GPM
            update gom_process_master tgt
            set
                tgt.master_title = c_rec.full_name
            where
                    tgt.master_id = v_master_id
                and tgt.revision = v_revision;

         -- Fix type to Vaccine based on ATC
            update mpd_mp tgt
            set
                tgt.product_type_id = mpd_lookups.k_product_type_vaccine_id
            where
                    tgt.product_type_id = mpd_lookups.k_product_type_medicine_id
                and tgt.mpd_mp_id = v_mp_id
                and exists (
                    select
                        1
                    from
                        mpd_mp_atc a
                    where
                            a.mpd_mp_id = tgt.mpd_mp_id
                        and ( ( a.atc_code like 'J07%' )
                              or ( a.atc_code like 'L03AX03%' )
                              or ( a.atc_code like 'L03AX12%' ) )
                );

         -- Fix missing STRENGTH_PART - use information from Ingredients section
            merge into mpd_mp tgt
            using (
                select /*+ ORDERED */
                    mp.mpd_mp_id,
                    i.low_amount_numer_value || lk.lv_charval1 strength_part
                from
                         mpd_mp mp
                    join mpd_mp_pp     pp on mp.mpd_mp_id = pp.mpd_mp_id
                    join mpd_mp_pp_ing i on pp.mpd_mp_pp_id = i.mpd_mp_pp_id
                    join gom_lv        lk on ( ( lk.lv_refid = mpd_lookups.k_gom_lv_ref_id_uom )
                                        and ( lk.lv_numval1 = i.low_amount_numer_unit_id ) ) -- 513
                where
                        i.ingredient_role_id = 1
                    and i.low_amount_numer_value > 0
                    and i.low_amount_numer_unit_id is not null
                    and i.low_amount_denom_value is null
                    and i.high_amount_numer_value is null
                    and i.high_amount_denom_value is null
                    and mp.strength_part is null
                    and mp.mpd_mp_id = v_mp_id
                    and exists (
                        select /*+ ORDERED */
                            1
                        from
                                 mpd_mp mp2
                            join mpd_mp_pp     pp2 on mp2.mpd_mp_id = pp2.mpd_mp_id
                            join mpd_mp_pp_ing i2 on pp2.mpd_mp_pp_id = i2.mpd_mp_pp_id
                        where
                                mp2.mpd_mp_id = mp.mpd_mp_id
                            and i.ingredient_role_id = 1
                        group by
                            mp2.mpd_mp_id
                        having
                            count(1) = 1
                    )
            ) src on ( src.mpd_mp_id = tgt.mpd_mp_id )
            when matched then update
            set tgt.strength_part = src.strength_part;

         -- Fix missing PHARM_FORM_PART - use information from Pharmaceutical Product
            merge into mpd_mp tgt
            using (
                select /*+ ORDERED */
                    mp.mpd_mp_id,
                    lk.pharm_form_name pharm_form_part
                from
                         mpd_mp mp
                    join mpd_mp_pp         pp on mp.mpd_mp_id = pp.mpd_mp_id
                    join mpd_st_pharm_form lk on pp.mpd_st_pharm_form_id = lk.mpd_st_pharm_form_id
                where
                    mp.pharm_form_part is null
                    and mp.mpd_mp_id = v_mp_id
                    and exists (
                        select /*+ ORDERED */
                            1
                        from
                                 mpd_mp mp2
                            join mpd_mp_pp pp2 on mp2.mpd_mp_id = pp2.mpd_mp_id
                        where
                            mp2.mpd_mp_id = mp.mpd_mp_id
                        group by
                            mp2.mpd_mp_id
                        having
                            count(1) = 1
                    )
            ) src on ( src.mpd_mp_id = tgt.mpd_mp_id )
            when matched then update
            set tgt.pharm_form_part = src.pharm_form_part;

         -- Trigger event for new/updated/nullified MP
            case c_rec.operation_type
                when mpd_import_json.k_operation_type_create then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (PRODUCT_GRP_CREATED)...');
                    event_management.product_created(
                        p_product_id     => v_mp_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_product,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => c_rec.halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Medicinal Product Inserted successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_update then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (PRODUCT_UPDATED)...');
                    event_management.product_updated(
                        p_product_id     => v_mp_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_product,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => c_rec.halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Medicinal Product Updated successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_nullify then

               -- Call PI/SP
                    log_debug('IMPORT_MP_GRP', 'Calling PI/SP Update (PRODUCT_NULLIFIED)...');
                    event_management.product_nullified(
                        p_product_id     => v_mp_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_product,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => c_rec.halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Medicinal Product Nullified successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

            end case;

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_product,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code,
                p_halo_code_out     => v_halo_code,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_mp;

   --PROCEDURE IMPORT_DEVICE_DEVID (p_JSON_Text IN CLOB, p_Msg_PK IN NUMBER, p_MPD_DEVICE_ID IN NUMBER, p_Device_Seq_Num IN NUMBER) IS
    procedure import_device_devid (
        p_json_text      in clob,
        p_msg_pk         in number,
        p_mpd_device_id  in number,
        p_device_seq_num in number,
        p_slc            in varchar2
    ) is
        v_mpd_st_source_id      number;
        v_dev_operation_type    number;
        v_dev_halo_code         mpd_mp.halo_code%type;
        v_dev_sender_local_code mpd_mp.sender_local_code%type;
    begin
        log_debug('IMPORT_DEVICE_DEVID', 'Processing p_MPD_DEVICE_ID=' || p_mpd_device_id);
        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.halo_code_source,
                src.device_nomenclature_code_system,
                src.device_nomenclature_value,
                src.sender_local_code,
                src.rn,
                src.dev_operation_type,
                src.dev_halo_code,
                src.dev_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        upper(trim(j.halo_code_source))         halo_code_source,
                        trim(j.device_nomenclature_code_system) device_nomenclature_code_system,
                        trim(j.device_nomenclature_value)       device_nomenclature_value,
                        trim(j.sender_local_code)               sender_local_code,
                        row_number()
                        over(partition by j.seq_num1, j.halo_code_source, j.device_nomenclature_code_system, j.device_nomenclature_value
                             order by
                                 j.sender_local_code nulls last
                        )                                       rn,  -- No duplicate DEVIDs
                        j.dev_operation_type                    dev_operation_type,
                        upper(trim(j.dev_halo_code))            dev_halo_code,
                        trim(j.dev_sender_local_code)           dev_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.DEVICE[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    dev_operation_type number path '$.OPERATION_TYPE',
                                    dev_halo_code varchar2 path '$.HALO_CODE',
                                    dev_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.DEVID[*]'  -- 2022/09/28:  Agreed with Simon it should be DEVIDS, not DEVID.  Will fix history.   -- DEVID in MPD_RECOVER_JSON!
                                        columns (
                                            seq_num2 for ordinality,
                                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                                            device_nomenclature_code_system varchar2 path '$.DEVICE_NOMENCLATURE_CODE_SYSTEM',
                                            device_nomenclature_value varchar2 path '$.DEVICE_NOMENCLATURE_VALUE',
                                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                        )
                                )
                            )
                        j
            --WHERE J.SEQ_NUM1 = p_Device_Seq_Num
                    where
                            upper(nvl(j.dev_sender_local_code, '1')) = upper(nvl(p_slc, '1'))
                        and j.device_nomenclature_value is not null
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_DEVICE_DEVID', 'Processing DEVICE_NOMENCLATURE_CODE_SYSTEM='
                                             || c_rec.device_nomenclature_code_system
                                             || ', DEVICE_NOMENCLATURE_VALUE='
                                             || c_rec.device_nomenclature_value);
         
         -- Grab Device level vars for log
            v_dev_operation_type := c_rec.dev_operation_type;
            v_dev_halo_code := c_rec.dev_halo_code;
            v_dev_sender_local_code := c_rec.dev_sender_local_code;
         
         -- Translations: source lookup
            v_mpd_st_source_id := mpd_lookups.get_source_id(c_rec.halo_code_source);
         

--         -- Business Rule:  Check the HALO_CODE_SOURCE is present
--         IF c_rec.HALO_CODE_SOURCE IS NULL THEN
--            -- Raise Business Rule warning
--            LOG_MSG_RESULT (p_Msg_PK => p_Msg_PK, p_Entity_Type_Code => k_ENTITY_TYPE_DEVICE, p_Operation_Type => v_dev_operation_type, p_Sender_Local_Code => v_dev_sender_local_code, p_HALO_CODE_In => v_dev_halo_code, p_HALO_CODE_Out => NULL,
--                            p_Result_Status => k_RESULT_STATUS_WARN, p_Result_Code => k_RESULT_CODE_MISSING_HALO_CODE_SOURCE, p_Result_Text => 'HALO_CODE_SOURCE is missing!', p_Bad_Field => 'HALO_CODE_SOURCE', p_Bad_Value => c_rec.HALO_CODE_SOURCE);
--         END IF;
--
--         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
--         IF c_rec.HALO_CODE_SOURCE IS NOT NULL AND v_mpd_st_source_id IS NULL THEN
--            -- Raise Business Rule violation
--            LOG_MSG_RESULT (p_Msg_PK => p_Msg_PK, p_Entity_Type_Code => k_ENTITY_TYPE_DEVICE, p_Operation_Type => v_dev_operation_type, p_Sender_Local_Code => v_dev_sender_local_code, p_HALO_CODE_In => v_dev_halo_code, p_HALO_CODE_Out => NULL,
--                            p_Result_Status => k_RESULT_STATUS_FAIL, p_Result_Code => k_RESULT_CODE_INVALID_HALO_CODE_SOURCE, p_Result_Text => 'HALO_CODE_SOURCE code ' || c_rec.HALO_CODE_SOURCE || ' is invalid!', p_Bad_Field => 'HALO_CODE_SOURCE', p_Bad_Value => c_rec.HALO_CODE_SOURCE);
--         END IF;
--
--         -- Business Rule:  Check the DEVICE_NOMENCLATURE_CODE_SYSTEM is present
--         IF c_rec.DEVICE_NOMENCLATURE_CODE_SYSTEM IS NULL THEN
--            -- Raise Business Rule warning
--            LOG_MSG_RESULT (p_Msg_PK => p_Msg_PK, p_Entity_Type_Code => k_ENTITY_TYPE_DEVICE, p_Operation_Type => v_dev_operation_type, p_Sender_Local_Code => v_dev_sender_local_code, p_HALO_CODE_In => v_dev_halo_code, p_HALO_CODE_Out => NULL,
--                            p_Result_Status => k_RESULT_STATUS_WARN, p_Result_Code => k_RESULT_CODE_MISSING_NOM_CS, p_Result_Text => 'DEVICE_NOMENCLATURE_CODE_SYSTEM is missing!', p_Bad_Field => 'DEVICE_NOMENCLATURE_CODE_SYSTEM', p_Bad_Value => c_rec.DEVICE_NOMENCLATURE_CODE_SYSTEM);
--         END IF;
--
--         -- Business Rule:  Check the DEVICE_NOMENCLATURE_VALUE is present
--         IF c_rec.DEVICE_NOMENCLATURE_VALUE IS NULL THEN
--            -- Raise Business Rule warning
--            LOG_MSG_RESULT (p_Msg_PK => p_Msg_PK, p_Entity_Type_Code => k_ENTITY_TYPE_DEVICE, p_Operation_Type => v_dev_operation_type, p_Sender_Local_Code => v_dev_sender_local_code, p_HALO_CODE_In => v_dev_halo_code, p_HALO_CODE_Out => NULL,
--                            p_Result_Status => k_RESULT_STATUS_WARN, p_Result_Code => k_RESULT_CODE_MISSING_NOM_VAL, p_Result_Text => 'DEVICE_NOMENCLATURE_VALUE is missing!', p_Bad_Field => 'DEVICE_NOMENCLATURE_VALUE', p_Bad_Value => c_rec.DEVICE_NOMENCLATURE_VALUE);
--         END IF;

         -- Insert the record
            insert into mpd_device_devid tgt (
                mpd_device_devid_id,
                mpd_device_id,
                mpd_st_source_id,
                device_nomenclature_code_system,
                device_nomenclature_value,
                sender_local_code
            ) values ( seq_mpd_device_devid_pk.nextval,         -- MPD_DEVICE_DEVID_ID,
                       p_mpd_device_id,                         -- MPD_DEVICE_ID,
                       v_mpd_st_source_id,                      -- MPD_ST_SOURCE_ID -- Needs decode!
                       c_rec.device_nomenclature_code_system,   -- DEVICE_NOMENCLATURE_CODE_SYSTEM,
                       c_rec.device_nomenclature_value,         -- DEVICE_NOMENCLATURE_VALUE,
                       c_rec.sender_local_code                  -- SENDER_LOCAL_CODE
                        );

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_device,
                p_operation_type    => v_dev_operation_type,
                p_sender_local_code => v_dev_sender_local_code,
                p_halo_code_in      => v_dev_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
         --RAISE;
    end import_device_devid;

    procedure import_device_batch (
        p_json_text      in clob,
        p_msg_pk         in number,
        p_mpd_device_id  in number,
        p_device_seq_num in number
    ) is
   
      --v_mpd_st_source_id         NUMBER;

        v_dev_operation_type    number;
        v_dev_halo_code         mpd_mp.halo_code%type;
        v_dev_sender_local_code mpd_mp.sender_local_code%type;
    begin
        log_debug('IMPORT_DEVICE_BATCH', 'Processing p_MPD_DEVICE_ID=' || p_mpd_device_id);
        for c_rec in (
            select
                src.seq_num1,
                src.seq_num2,
                src.batch_num,
                src.expiration_date,
                src.sender_local_code,
                src.rn,
                src.dev_operation_type,
                src.dev_halo_code,
                src.dev_sender_local_code
            from
                (
                    select
                        j.seq_num1,
                        j.seq_num2,
                        trim(j.batch_num)             batch_num,
                        trim(j.expiration_date)       expiration_date,
                        trim(j.sender_local_code)     sender_local_code,
                        row_number()
                        over(partition by j.seq_num1, j.batch_num
                             order by
                                 rownum
                        )                             rn,  -- No duplicate BATCH
                        j.dev_operation_type          dev_operation_type,
                        upper(trim(j.dev_halo_code))  dev_halo_code,
                        trim(j.dev_sender_local_code) dev_sender_local_code
                    from
                            json_table ( p_json_text, '$.HALO_message.MPD_entities.DEVICE[*]'
                                columns (
                                    seq_num1 for ordinality,
                                    dev_operation_type number path '$.OPERATION_TYPE',
                                    dev_halo_code varchar2 path '$.HALO_CODE',
                                    dev_sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                                    nested path '$.BATCHES[*]'
                                        columns (
                                            seq_num2 for ordinality,
                                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                                            batch_num varchar2 path '$.BATCH_NUM',
                                            expiration_date date path '$.EXPIRATION_DATE',
                                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                                        )
                                )
                            )
                        j
                    where
                            j.seq_num1 = p_device_seq_num
                        and j.batch_num is not null
                ) src
            where
                src.rn = 1
        ) loop
            log_debug('IMPORT_DEVICE_BATCH', 'Processing BATCH_NUM=' || c_rec.batch_num);
         
         -- Grab Device level vars for log
            v_dev_operation_type := c_rec.dev_operation_type;
            v_dev_halo_code := c_rec.dev_halo_code;
            v_dev_sender_local_code := c_rec.dev_sender_local_code;
         
         -- Insert the record
            insert into mpd_device_batch tgt (
                mpd_device_batch_id,
                mpd_device_id,
                batch_num,
                expiration_date,
                sender_local_code
            ) values ( seq_mpd_device_batch_pk.nextval,  -- MPD_DEVICE_BATCH_ID,
                       p_mpd_device_id,                  -- MPD_DEVICE_ID,
                       c_rec.batch_num,                  -- BATCH_NUM
                       c_rec.expiration_date,            -- EXPIRATION_DATE,
                       c_rec.sender_local_code           -- SENDER_LOCAL_CODE
                        );

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_device,
                p_operation_type    => v_dev_operation_type,
                p_sender_local_code => v_dev_sender_local_code,
                p_halo_code_in      => v_dev_halo_code,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_device_batch;

    procedure import_device (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

      --v_count_usage        NUMBER;
        v_master_id                   mpd_device.master_id%type;
        v_revision                    mpd_device.revision%type;
        v_device_id                   mpd_device.mpd_device_id%type;
        v_product_type_id             mpd_device.product_type_id%type;
        v_auth_type_id                mpd_device.auth_type_id%type;
        v_mpd_st_source_id            mpd_device.mpd_st_source_id%type;
        v_mfr_org_id                  mpd_device.mah_org_id%type;
        v_halo_code                   mpd_device.halo_code%type;
        v_operation_type              number;
        v_sender_local_code           varchar2(60 char);
        v_measuring_flag_id           number;
        v_active_flag_id              number;
        v_custom_made_flag_id         number;
        v_sterility_indicator_flag_id number;
        v_sterilisation_req_flag_id   number;
        v_dev_reg_status_id           number;
        v_dev_risk_classification_id  number;
        v_implant_flag                number;
    begin
        log_debug('IMPORT_DEVICE', 'BEGIN');
        for c_rec in (
            select
                j.seq_num1                              seq_num1,
                j.operation_type                        operation_type,
                upper(trim(j.halo_code))                halo_code,
                upper(trim(j.halo_code_source))         halo_code_source,
                upper(trim(j.product_type_code))        product_type_code,
                upper(trim(j.auth_type_code))           auth_type_code,
                trim(j.device_type_id)                  device_type_id,
                trim(j.device_type_code)                device_type_code,
                trim(j.device_type_desc)                device_type_desc,
                trim(j.device_sub_type_id)              device_sub_type_id,
                trim(j.device_sub_type_code)            device_sub_type_code,
                trim(j.device_sub_type_desc)            device_sub_type_desc,
                trim(j.device_identifier)               device_identifier,
                trim(j.udi)                             udi,
                trim(j.model_num)                       model_num,
                trim(j.listing_num)                     listing_num,
                trim(j.trademark_name)                  trademark_name,
                trim(j.device_registration_status_code) device_registration_status_code,
                trim(j.device_risk_classification_code) device_risk_classification_code,
                j.quantity_per_pkg                      quantity_per_pkg,
                j.dev_usage_count                       dev_usage_count,
                trim(j.device_availability)             device_availability,
                j.date_returned_to_mfr                  date_returned_to_mfr,
                upper(trim(j.measuring_flag))           measuring_flag,
                upper(trim(j.active_flag))              active_flag,
                upper(trim(j.custom_made_flag))         custom_made_flag,
                upper(trim(j.implantable_flag))         implantable_flag,
                upper(trim(j.sterility_indicator_flag)) sterility_indicator_flag,
                upper(trim(j.sterilisation_req_flag))   sterilisation_req_flag,
                trim(j.sterilisation_method)            sterilisation_method,
                upper(trim(j.mfr_org_code))             mfr_org_code,
                trim(j.comment_device)                  comment_device,
                trim(j.sender_local_code)               sender_local_code
            from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities.DEVICE[*]'
                        columns (
                            seq_num1 for ordinality,
                            operation_type number path '$.OPERATION_TYPE',
                            halo_code varchar2 path '$.HALO_CODE',
                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                            product_type_code varchar2 path '$.PRODUCT_TYPE_CODE',
                            auth_type_code varchar2 path '$.AUTH_TYPE_CODE',
                            device_type_id number path '$.DEVICE_TYPE_ID',
                            device_type_code varchar2 path '$.DEVICE_TYPE_CODE',
                            device_type_desc varchar2 path '$.DEVICE_TYPE_DESC',
                            device_sub_type_id number path '$.DEVICE_SUB_TYPE_ID',
                            device_sub_type_code varchar2 path '$.DEVICE_SUB_TYPE_CODE',
                            device_sub_type_desc varchar2 path '$.DEVICE_SUB_TYPE_DESC',
                            device_identifier varchar2 path '$.DEVICE_IDENTIFIER',
                            udi varchar2 path '$.UDI',
                            model_num varchar2 path '$.MODEL_NUM',
                            listing_num varchar2 path '$.LISTING_NUM',
                            trademark_name varchar2 path '$.TRADEMARK_NAME',
                            device_registration_status_code varchar2 path '$.DEVICE_REGISTRATION_STATUS_CODE',
                            device_risk_classification_code varchar2 path '$.DEVICE_RISK_CLASSIFICATION_CODE',
                            quantity_per_pkg number path '$.QUANTITY_PER_PKG',
                            dev_usage_count number path '$.DEV_USAGE_COUNT',
                            device_availability varchar2 path '$.AVAILABILITY',
                            date_returned_to_mfr date path '$.DATE_RETURNED_TO_MFR',
                            measuring_flag varchar2 path '$.MEASURING_FLAG',
                            active_flag varchar2 path '$.ACTIVE_FLAG',
                            custom_made_flag varchar2 path '$.CUSTOM_MADE_FLAG',
                            implantable_flag varchar2 path '$.IMPLANTABLE_FLAG',
                            sterility_indicator_flag varchar2 path '$.STERILITY_INDICATOR_FLAG',
                            sterilisation_req_flag varchar2 path '$.STERILISATION_REQ_FLAG',
                            sterilisation_method varchar2 path '$.STERILISATION_METHOD',
                            mfr_org_code varchar2 path '$.MFR_ORG_CODE',
                            comment_device varchar2 path '$.COMMENT',
                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE'
                        )
                    )
                j
        ) loop
            log_debug('IMPORT_DEVICE', 'Processing record, OPERATION_TYPE=' || c_rec.operation_type);
      
         -- Reset variables
            v_device_id := seq_mpd_device_pk.nextval;
         --v_device_prev_id              := NULL;
            v_halo_code := c_rec.halo_code;
            v_operation_type := c_rec.operation_type;
            v_product_type_id := nvl(
                mpd_lookups.get_product_type_id(p_halo_code => c_rec.product_type_code),
                mpd_lookups.k_product_type_device_id
            );

            v_auth_type_id := nvl(
                mpd_lookups.get_auth_type_id(p_halo_code => c_rec.auth_type_code),
                mpd_lookups.k_at_authorised_id
            );

            v_mpd_st_source_id := mpd_lookups.get_source_id(p_halo_code => c_rec.halo_code_source);
            v_measuring_flag_id := mpd_lookups.get_boolean_id(c_rec.measuring_flag);
            v_active_flag_id := mpd_lookups.get_boolean_id(c_rec.active_flag);
            v_custom_made_flag_id := mpd_lookups.get_boolean_id(c_rec.custom_made_flag);
            v_sterility_indicator_flag_id := mpd_lookups.get_boolean_id(c_rec.sterility_indicator_flag);
            v_sterilisation_req_flag_id := mpd_lookups.get_boolean_id(c_rec.sterilisation_req_flag);
            v_implant_flag := mpd_lookups.get_boolean_id(c_rec.implantable_flag);
            v_dev_reg_status_id := mpd_lookups.get_device_reg_status_id(c_rec.device_registration_status_code);
            v_dev_risk_classification_id := mpd_lookups.get_device_risk_class_id(c_rec.device_risk_classification_code);
            v_mfr_org_id := mpd_lookups.get_org_master_id_cnn(p_halo_code => c_rec.mfr_org_code);
            v_sender_local_code := c_rec.sender_local_code;
            log_debug('IMPORT_DEVICE',
                      'Incoming DEVICE_REGISTRATION_STATUS_CODE='
                      || c_rec.device_registration_status_code
                      || ', decoded to: '
                      || to_char(v_dev_reg_status_id));

            log_debug('IMPORT_DEVICE',
                      'Incoming DEVICE_RISK_CLASSIFICATION_CODE='
                      || c_rec.device_risk_classification_code
                      || ', decoded to: '
                      || to_char(v_dev_risk_classification_id));

         -- Business Rule:  Check the OPERATION_TYPE is present
            if c_rec.operation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_device,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_operation_type,
                    p_result_text       => 'OPERATION_TYPE is missing!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update, mpd_import_json.k_operation_type_nullify
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_device,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_operation_type,
                    p_result_text       => 'OPERATION_TYPE is invalid!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule: Check the HALO_CODE was specified
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is null )
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_device,
                    p_operation_type    => v_operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_halo_code,
                    p_result_text       => 'HALO_CODE is mandatory for all Operation Types except Create!',
                    p_bad_field         => 'HALO_CODE',
                    p_bad_value         => c_rec.halo_code
                );
            end if;
   
         -- Business Rule:  Validate the Halo Code.  Find the existing Device for update/nullify, by specified Halo Code
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is not null )
            then
                v_master_id := mpd_lookups.get_device_master_id_cnn(v_halo_code);
                if v_master_id is not null then
                    log_debug('IMPORT_DEVICE',
                              'Found existing Device (ID='
                              || to_char(v_master_id)
                              || ') for Other operation (having HALO_CODE='
                              || v_halo_code
                              || ')');

                else
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_device,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_invalid_halo_code,
                        p_result_text       => 'HALO_CODE is invalid!',
                        p_bad_field         => 'HALO_CODE',
                        p_bad_value         => c_rec.halo_code
                    );
                end if;

            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is present
            if c_rec.halo_code_source is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_device,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_mpd_st_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_device,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the AUTH_TYPE_CODE is present
            if c_rec.auth_type_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_device,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'AUTH_TYPE_CODE is missing!',
                    p_bad_field         => 'AUTH_TYPE_CODE',
                    p_bad_value         => c_rec.auth_type_code
                );
            end if;
         
         -- Business Rule:  Check the AUTH_TYPE_CODE is valid
            if
                c_rec.auth_type_code is not null
                and v_auth_type_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_device,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'AUTH_TYPE_CODE is invalid!',
                    p_bad_field         => 'AUTH_TYPE_CODE',
                    p_bad_value         => c_rec.auth_type_code
                );
            end if;

         -- Business Rule:  Check the PRODUCT_TYPE_CODE is present
            if c_rec.product_type_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_device,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_prd_type_code,
                    p_result_text       => 'PRODUCT_TYPE_CODE is missing!',
                    p_bad_field         => 'PRODUCT_TYPE_CODE',
                    p_bad_value         => c_rec.product_type_code
                );
            end if;
         
         -- Business Rule:  Check the PRODUCT_TYPE_CODE is valid
            if
                c_rec.product_type_code is not null
                and v_product_type_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_device,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_prd_type_code,
                    p_result_text       => 'PRODUCT_TYPE_CODE is invalid!',
                    p_bad_field         => 'PRODUCT_TYPE_CODE',
                    p_bad_value         => c_rec.product_type_code
                );
            end if;

         -- Business Rule:  Check the MFR_ORG_CODE is present
            if c_rec.mfr_org_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_device,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_mah_org_code,
                    p_result_text       => 'MFR_ORG_CODE is missing!',
                    p_bad_field         => 'MFR_ORG_CODE',
                    p_bad_value         => c_rec.mfr_org_code
                );
            end if;
         
         -- Business Rule:  Check the MFR_ORG_CODE is valid
            if
                c_rec.mfr_org_code is not null
                and v_mfr_org_id is null
            then
            -- Raise Business Rule k_ENTITY_TYPE_PRODUCT
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_device,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_mah_org_code,
                    p_result_text       => 'MFR_ORG_CODE is invalid!',
                    p_bad_field         => 'MFR_ORG_CODE',
                    p_bad_value         => c_rec.mfr_org_code
                );
            end if;
         
         -- Business Rule:  Some product name kind of attribute should be present
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_nullify )
                and ( c_rec.model_num is null )
                and ( c_rec.trademark_name is null )
                and ( c_rec.listing_num is null )
                and ( c_rec.udi is null )
                and ( c_rec.device_identifier is null )
            then
            -- Raise Business Rule k_ENTITY_TYPE_PRODUCT
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_device,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_useful_field,
                    p_result_text       => 'Missing Model Num / Trademark Name / Listing Num / UDI / Device Identifier!',
                    p_bad_field         => '*',
                    p_bad_value         => null
                );
            end if;

         -- By Operation Type
            case v_operation_type
                when mpd_import_json.k_operation_type_create then   -- Insert
            
               -- Create Master + Revision
                    v_master_id := master.create_initial_revision_device(
                        p_title       => c_rec.trademark_name,
                        p_description => c_rec.trademark_name,
                        p_source_key  => v_sender_local_code
                    );

                    v_revision := 1;
                    v_halo_code := 'DEV' || trim(to_char(v_master_id));
                    log_debug('IMPORT_DEVICE', 'Created new Master ID for Device; new v_halo_code='
                                               || v_halo_code
                                               || ', v_master_id='
                                               || v_master_id
                                               || ', v_revision='
                                               || v_revision
                                               || ', for Device TRADEMARK_NAME='
                                               || c_rec.trademark_name);
            
            -- For Update/Nullify, find existing Master ID
                else

               -- By Operation Type
                    case v_operation_type
                        when mpd_import_json.k_operation_type_update then   -- Update

                     -- Update the Master
                            v_revision := master.create_new_revision(
                                p_master_id   => v_master_id,
                                p_deactivated => 0,
                                p_product_id  => null,
                                p_source_key  => v_sender_local_code
                            );

                            log_debug('IMPORT_DEVICE',
                                      'Device insert: created new Revision='
                                      || to_char(v_revision)
                                      || ' for Update of Device (for Product having HALO_CODE='
                                      || v_halo_code
                                      || ')');

                        when mpd_import_json.k_operation_type_nullify then   -- Nullify
                     
                     -- Nullify the Master
                            v_revision := master.nullify_master(p_master_id => v_master_id);
                            log_debug('IMPORT_DEVICE',
                                      'Device insert: nullified Master_ID='
                                      || to_char(v_master_id)
                                      || ' for Nullification of Device (for Product having HALO_CODE='
                                      || v_halo_code
                                      || ')');

                    end case;
            end case;
         
         -- Insert the record in MPD_MP_GROUP
            v_device_id := seq_mpd_device_pk.nextval;

         -- Insert DEVICE record
         --LOG_DEBUG('IMPORT_DEVICE', 'Inserting record for Master_ID=' || v_master_id || ', Revision=' || v_revision);       
            insert into mpd_device tgt (
                tgt.mpd_device_id,
                tgt.master_id,
                tgt.revision,
                tgt.product_type_id,
                tgt.auth_type_id,
                tgt.mpd_st_source_id,
                tgt.mah_org_id,
                tgt.device_type_id,
                tgt.device_type_code,
                tgt.device_type_desc,
                tgt.device_sub_type_id,
                tgt.device_sub_type_code,
                tgt.device_sub_type_desc,
                tgt.device_identifier,
                tgt.registration_status_id,
                tgt.device_risk_classification_id,
                tgt.udi,
                tgt.model_num,
                tgt.trademark_name,
                tgt.quantity_per_pkg,
                tgt.listing_num,
                tgt.dev_usage_count,
                tgt.availability,
                tgt.date_returned_to_mfr,
                tgt.active_flag,
                tgt.measuring_flag,
                tgt.custom_made_flag,
                tgt.sterility_indicator_flag,
                tgt.sterilisation_req_flag,
                tgt.sterilisation_method,
                tgt.implantable_flag,
                tgt.comment_device,
                tgt.sender_local_code
            ) values ( v_device_id,
                       v_master_id,
                       v_revision,
                       v_product_type_id,
                       v_auth_type_id,
                       v_mpd_st_source_id,
                       v_mfr_org_id,
                       c_rec.device_type_id,
                       halo_db_util.limit_length(c_rec.device_type_code, 60),
                       halo_db_util.limit_length(c_rec.device_type_desc, 200),
                       c_rec.device_sub_type_id,
                       c_rec.device_sub_type_code,
                       halo_db_util.limit_length(c_rec.device_sub_type_desc, 200),
                       halo_db_util.limit_length(c_rec.device_identifier, 2000),
                       v_dev_reg_status_id,
                       v_dev_risk_classification_id,
                       halo_db_util.limit_length(c_rec.udi, 60),
                       halo_db_util.limit_length(c_rec.model_num, 100),
                       halo_db_util.limit_length(c_rec.trademark_name, 300),
                       c_rec.quantity_per_pkg,
                       halo_db_util.limit_length(c_rec.listing_num, 60),
                       c_rec.dev_usage_count,
                       halo_db_util.limit_length(c_rec.device_availability, 60),
                       c_rec.date_returned_to_mfr,
                       v_active_flag_id,
                       v_measuring_flag_id,
                       v_custom_made_flag_id,
                       v_sterility_indicator_flag_id,
                       v_sterilisation_req_flag_id,
                       halo_db_util.limit_length(c_rec.sterilisation_method, 2000),
                       v_implant_flag,
                       halo_db_util.limit_length(c_rec.comment_device, 2000),
                       halo_db_util.limit_length(c_rec.sender_local_code, 60) );

         -- Child sections
            import_device_devid(
                p_json_text      => p_json_text,
                p_msg_pk         => p_msg_pk,
                p_mpd_device_id  => v_device_id,
                p_device_seq_num => c_rec.seq_num1,
                p_slc            => c_rec.sender_local_code
            );

            import_device_batch(
                p_json_text      => p_json_text,
                p_msg_pk         => p_msg_pk,
                p_mpd_device_id  => v_device_id,
                p_device_seq_num => c_rec.seq_num1
            );

         -- Update the MASTER_TITLE in GPM
            update gom_process_master tgt
            set
                tgt.master_title = c_rec.trademark_name
            where
                    tgt.master_id = v_master_id
                and tgt.revision = v_revision;

         -- Trigger event for new/updated/nullified Device
            case c_rec.operation_type
                when mpd_import_json.k_operation_type_create then

               -- Call PI/SP
                    log_debug('IMPORT_DEVICE', 'Calling PI/SP Update (DEVICE_CREATED)...');
                    event_management.device_created(
                        p_device_id      => v_device_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_device,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => c_rec.halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Device Product Inserted successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_update then

               -- Call PI/SP
                    log_debug('IMPORT_DEVICE', 'Calling PI/SP Update (DEVICE_UPDATED)...');
                    event_management.device_updated(
                        p_device_id      => v_device_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_device,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => c_rec.halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Device Product Updated successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_nullify then

               -- Call PI/SP
                    log_debug('IMPORT_DEVICE', 'Calling PI/SP Update (DEVICE_NULLIFIED)...');
                    event_management.device_nullified(
                        p_device_id      => v_device_id,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_device,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => c_rec.halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Device Product Nullified successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

            end case;

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_device,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code,
                p_halo_code_out     => v_halo_code,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_device;

    procedure import_license (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_master_id                       mpd_mp_license.master_id%type;
        v_revision                        mpd_mp_license.revision%type;
        v_license_pk                      mpd_mp_license.mpd_mp_license_id%type;
        v_mpd_st_source_id                mpd_mp_license.mpd_st_source_id%type;
        v_application_type_id             mpd_mp_license.application_type_id%type;
        v_auth_proc_id                    mpd_mp_license.auth_procedure_id%type;
        v_auth_status_id                  mpd_mp_license.auth_status_id%type;
        v_legal_basis_id                  mpd_mp_license.legal_basis_id%type;
        v_owner_org_id                    gom_process_master.master_orgentity_id%type;
        v_mah_org_id                      mpd_mp_license.mah_org_id%type;
        v_marketing_status_id             mpd_mp_license.marketing_status_id%type;
        v_risk_of_supply_shortage_flag_id mpd_mp_license.risk_of_supply_shortage_flag%type;
        v_halo_code                       mpd_mp_license.halo_code%type;
        v_sender_local_code               mpd_mp_license.sender_local_code%type;
        v_title                           varchar2(2000 char);
        v_operation_type                  number;
    begin
        log_debug('IMPORT_LICENSE', 'BEGIN');
        for c_rec in (
            select
                j.seq_num1                               seq_num1,
                j.operation_type                         operation_type,
                upper(trim(j.halo_code))                 halo_code,
                upper(trim(j.halo_code_source))          halo_code_source,
                trim(j.application_num)                  application_num,
                upper(trim(j.application_type_code))     application_type_code,
                trim(j.application_date)                 application_date,
                upper(trim(j.auth_country_code))         auth_country_code,
                trim(j.auth_date)                        auth_date,
                trim(j.auth_num)                         auth_num,
                upper(trim(j.auth_procedure_code))       auth_procedure_code,
                trim(j.auth_procedure)                   auth_procedure,
                trim(j.auth_procedure_start_date)        auth_procedure_start_date,
                trim(j.auth_procedure_end_date)          auth_procedure_end_date,
                upper(trim(j.auth_status_code))          auth_status_code,
                trim(j.auth_jurisdiction)                auth_jurisdiction,
                trim(j.trade_name)                       trade_name,
                upper(trim(j.legal_basis_code))          legal_basis_code,
                trim(j.validity_period_start_date)       validity_period_start_date,
                trim(j.validity_period_end_date)         validity_period_end_date,
                trim(j.exclusivity_start_date)           exclusivity_start_date,
                trim(j.exclusivity_end_date)             exclusivity_end_date,
                trim(j.first_authorised_date)            first_authorised_date,
                trim(j.international_birth_date)         international_birth_date,
                upper(trim(j.mah_org_code))              mah_org_code,
                upper(trim(j.owner_org_code))            owner_org_code,
                upper(trim(j.marketing_status_code))     marketing_status_code,
                trim(j.marketing_start_date)             marketing_start_date,
                trim(j.marketing_stop_date)              marketing_stop_date,
                trim(j.risk_of_supply_shortage_flag)     risk_of_supply_shortage_flag,
                trim(j.risk_of_supply_shortage_comments) risk_of_supply_shortage_comments,
                trim(j.withdrawal_date)                  withdrawal_date,
                trim(j.sender_local_code)                sender_local_code,
                trim(j.comment_license)                  comment_license
            from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities.LICENSE[*]'
                        columns (
                            seq_num1 for ordinality,
                            operation_type number path '$.OPERATION_TYPE',
                            halo_code varchar2 path '$.HALO_CODE',
                            halo_code_source varchar2 path '$.HALO_CODE_SOURCE',
                            application_num varchar2 path '$.APPLICATION_NUM',
                            application_type_code varchar2 path '$.APPLICATION_TYPE_CODE',
                            application_date date path '$.APPLICATION_DATE',
                            auth_country_code varchar2 path '$.AUTH_COUNTRY_CODE',
                            auth_date date path '$.AUTH_DATE',
                            auth_num varchar2 path '$.AUTH_NUM',
                            auth_procedure_code varchar2 path '$.AUTH_PROCEDURE_CODE',
                            auth_procedure varchar2 path '$.AUTH_PROCEDURE',
                            auth_procedure_start_date date path '$.AUTH_PROCEDURE_START_DATE',
                            auth_procedure_end_date date path '$.AUTH_PROCEDURE_END_DATE',
                            auth_status_code varchar2 path '$.AUTH_STATUS_CODE',
                            auth_jurisdiction varchar2 path '$.AUTH_JURISDICTION',
                            trade_name varchar2 path '$.TRADE_NAME',
                            legal_basis_code varchar2 path '$.LEGAL_BASIS_CODE',
                            validity_period_start_date date path '$.VALIDITY_PERIOD_START_DATE',
                            validity_period_end_date date path '$.VALIDITY_PERIOD_END_DATE',
                            exclusivity_start_date date path '$.EXCLUSIVITY_START_DATE',
                            exclusivity_end_date date path '$.EXCLUSIVITY_END_DATE',
                            first_authorised_date date path '$.FIRST_AUTHORISED_DATE',
                            international_birth_date date path '$.INTERNATIONAL_BIRTH_DATE',
                            mah_org_code varchar2 path '$.MAH_ORG_CODE',
                            owner_org_code varchar2 path '$.OWNER_ORG_CODE',
                            marketing_status_code varchar2 path '$.MARKETING_STATUS_CODE',
                            marketing_start_date date path '$.MARKETING_START_DATE',
                            marketing_stop_date date path '$.MARKETING_STOP_DATE',
                            risk_of_supply_shortage_flag varchar2 path '$.RISK_OF_SUPPLY_SHORTAGE_FLAG',
                            risk_of_supply_shortage_comments varchar2 path '$.RISK_OF_SUPPLY_SHORTAGE_COMMENTS',
                            withdrawal_date date path '$.WITHDRAWAL_DATE',
                            sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',
                            comment_license varchar2 path '$.COMMENT'
                        )
                    )
                j
        ) loop
            log_debug('IMPORT_LICENSE', 'Processing record, OPERATION_TYPE=' || c_rec.operation_type);
      
         -- Reset variables
            v_master_id := null;
            v_revision := null;
            v_license_pk := null;
            v_halo_code := c_rec.halo_code;
            v_operation_type := c_rec.operation_type;

         -- Translations / lookups
            v_mpd_st_source_id := mpd_lookups.get_source_id(p_halo_code => c_rec.halo_code_source);
         --v_application_type_id             := MPD_LOOKUPS.GET_APPLICATION_TYPE_ID (c_rec.APPLICATION_TYPE_CODE);   -- TODO
            v_auth_proc_id := mpd_lookups.get_auth_proc_id(c_rec.auth_procedure_code);
            v_auth_status_id := mpd_lookups.get_auth_status_id(c_rec.auth_status_code);
            v_legal_basis_id := mpd_lookups.get_legal_basis_id(c_rec.legal_basis_code);
            v_mah_org_id := mpd_lookups.get_org_master_id_cnn(p_halo_code => c_rec.mah_org_code);
            v_owner_org_id := mpd_lookups.get_org_master_id_cnn(p_halo_code => c_rec.owner_org_code);
         --v_marketing_status_id             := MPD_LOOKUPS.GET_MARKETING_STATUS_ID (c_rec.MARKETTING_STATUS_CODE);   -- TODO
            v_risk_of_supply_shortage_flag_id := mpd_lookups.get_boolean_id(c_rec.risk_of_supply_shortage_flag);
            v_sender_local_code := c_rec.sender_local_code;
            v_title := c_rec.mah_org_code
                       || ' '
                       || c_rec.trade_name
                       || ' '
                       || nvl(c_rec.auth_country_code, c_rec.auth_jurisdiction)
                       || ' '
                       || nvl(c_rec.auth_procedure, c_rec.auth_procedure_code)
                       || ' '
                       || nvl(c_rec.auth_num, c_rec.application_num);

         -- Business Rule:  Check the OPERATION_TYPE is present
            if c_rec.operation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_operation_type,
                    p_result_text       => 'OPERATION_TYPE is missing!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_create, mpd_import_json.k_operation_type_update, mpd_import_json.k_operation_type_nullify
            ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_operation_type,
                    p_result_text       => 'OPERATION_TYPE is invalid!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule: Check the HALO_CODE was specified
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is null )
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => v_operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_halo_code,
                    p_result_text       => 'HALO_CODE is mandatory for all Operation Types except Create!',
                    p_bad_field         => 'HALO_CODE',
                    p_bad_value         => c_rec.halo_code
                );
            end if;
   
         -- Business Rule:  Validate the Halo Code.  Find the existing License for update/nullify, by specified Halo Code
            if
                ( v_operation_type <> mpd_import_json.k_operation_type_create )
                and ( v_halo_code is not null )
            then
                v_master_id := mpd_lookups.get_license_master_id(v_halo_code);
                if v_master_id is not null then
                    log_debug('IMPORT_LICENSE',
                              'Found existing License (Master ID='
                              || to_char(v_master_id)
                              || ') for Other operation (having HALO_CODE='
                              || v_halo_code
                              || ')');

                else
               -- Raise Business Rule violation
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_license,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => null,
                        p_result_status     => k_result_status_fail,
                        p_result_code       => k_result_code_invalid_halo_code,
                        p_result_text       => 'HALO_CODE is invalid!',
                        p_bad_field         => 'HALO_CODE',
                        p_bad_value         => c_rec.halo_code
                    );
                end if;

            end if;

         -- Business Rule:  Check the HALO_CODE_SOURCE is present
            if c_rec.halo_code_source is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is missing!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_SOURCE is valid
            if
                c_rec.halo_code_source is not null
                and v_mpd_st_source_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_halo_code_source,
                    p_result_text       => 'HALO_CODE_SOURCE is invalid!',
                    p_bad_field         => 'HALO_CODE_SOURCE',
                    p_bad_value         => c_rec.halo_code_source
                );
            end if;

         -- Business Rule:  Check the AUTH_NUM_CODE is present
            if c_rec.auth_num is null then
            -- Raise Business Rule error - Auth Num is mandatory - otherwise whats the point in a License record!
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_lic_auth_num,
                    p_result_text       => 'AUTH_NUM is missing!',
                    p_bad_field         => 'AUTH_NUM',
                    p_bad_value         => c_rec.auth_num
                );
            end if;

--         -- Business Rule:  Check the APPLICATION_TYPE_CODE is present
--         IF c_rec.APPLICATION_TYPE_CODE IS NULL THEN
--            -- Raise Business Rule warning
--            LOG_MSG_RESULT (p_Msg_PK => p_Msg_PK, p_Entity_Type_Code => k_ENTITY_TYPE_LICENSE, p_Operation_Type => c_rec.OPERATION_TYPE, p_Sender_Local_Code => v_sender_local_code, p_HALO_CODE_In => v_halo_code, p_HALO_CODE_Out => NULL,
--                            p_Result_Status => k_RESULT_STATUS_WARN, p_Result_Code => k_RESULT_CODE_MISSING_APPLICATION_TYPE_CODE, p_Result_Text => 'APPLICATION_TYPE_CODE is missing!', p_Bad_Field => 'APPLICATION_TYPE_CODE', p_Bad_Value => c_rec.APPLICATION_TYPE_CODE);
--         END IF;
--         
--         -- Business Rule:  Check the APPLICATION_TYPE_CODE is valid
--         IF c_rec.APPLICATION_TYPE_CODE IS NOT NULL AND v_application_type_id IS NULL THEN
--            -- Raise Business Rule violation
--            LOG_MSG_RESULT (p_Msg_PK => p_Msg_PK, p_Entity_Type_Code => k_ENTITY_TYPE_LICENSE, p_Operation_Type => c_rec.OPERATION_TYPE, p_Sender_Local_Code => v_sender_local_code, p_HALO_CODE_In => v_halo_code, p_HALO_CODE_Out => NULL,
--                            p_Result_Status => k_RESULT_STATUS_FAIL, p_Result_Code => k_RESULT_CODE_INVALID_APPLICATION_TYPE_CODE, p_Result_Text => 'APPLICATION_TYPE_CODE is invalid!', p_Bad_Field => 'APPLICATION_TYPE_CODE', p_Bad_Value => c_rec.APPLICATION_TYPE_CODE);
--         END IF;

         -- Business Rule:  Check the AUTH_PROCEDURE_CODE is present
            if c_rec.auth_procedure_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_auth_proc_code,
                    p_result_text       => 'AUTH_PROCEDURE_CODE is missing!',
                    p_bad_field         => 'AUTH_PROCEDURE_CODE',
                    p_bad_value         => c_rec.auth_procedure_code
                );
            end if;
         
         -- Business Rule:  Check the AUTH_PROCEDURE_CODE is valid
            if
                c_rec.auth_procedure_code is not null
                and v_auth_proc_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_auth_proc_code,
                    p_result_text       => 'AUTH_PROCEDURE_CODE is invalid!',
                    p_bad_field         => 'AUTH_PROCEDURE_CODE',
                    p_bad_value         => c_rec.auth_procedure_code
                );
            end if;

         -- Business Rule:  Check the AUTH_STATUS_CODE is present
            if c_rec.auth_status_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_auth_status_code,
                    p_result_text       => 'AUTH_STATUS_CODE is missing!',
                    p_bad_field         => 'AUTH_STATUS_CODE',
                    p_bad_value         => c_rec.auth_status_code
                );
            end if;
         
         -- Business Rule:  Check the AUTH_STATUS_CODE is valid
            if
                c_rec.auth_status_code is not null
                and v_auth_status_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_auth_status_code,
                    p_result_text       => 'AUTH_STATUS_CODE is invalid!',
                    p_bad_field         => 'AUTH_STATUS_CODE',
                    p_bad_value         => c_rec.auth_status_code
                );
            end if;

         -- Business Rule:  Check the LEGAL_BASIS_CODE is present
            if c_rec.legal_basis_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_legal_basis_code,
                    p_result_text       => 'LEGAL_BASIS_CODE is missing!',
                    p_bad_field         => 'LEGAL_BASIS_CODE',
                    p_bad_value         => c_rec.legal_basis_code
                );
            end if;
         
         -- Business Rule:  Check the LEGAL_BASIS_CODE is valid
            if
                c_rec.legal_basis_code is not null
                and v_legal_basis_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_legal_basis_code,
                    p_result_text       => 'LEGAL_BASIS_CODE is invalid!',
                    p_bad_field         => 'LEGAL_BASIS_CODE',
                    p_bad_value         => c_rec.legal_basis_code
                );
            end if;

         -- Business Rule:  Check the MAH_ORG_CODE is present
            if c_rec.mah_org_code is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_mah_org_code,
                    p_result_text       => 'MAH_ORG_CODE is missing!',
                    p_bad_field         => 'MAH_ORG_CODE',
                    p_bad_value         => c_rec.mah_org_code
                );
            end if;
         
         -- Business Rule:  Check the MAH_ORG_CODE is valid
            if
                c_rec.mah_org_code is not null
                and v_mah_org_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_mah_org_code,
                    p_result_text       => 'MAH_ORG_CODE is invalid!',
                    p_bad_field         => 'MAH_ORG_CODE',
                    p_bad_value         => c_rec.mah_org_code
                );
            end if;

--         -- Business Rule:  Check the MARKETING_STATUS_CODE is present
--         IF c_rec.MARKETING_STATUS_CODE IS NULL THEN
--            -- Raise Business Rule warning
--            LOG_MSG_RESULT (p_Msg_PK => p_Msg_PK, p_Entity_Type_Code => k_ENTITY_TYPE_LICENSE, p_Operation_Type => c_rec.OPERATION_TYPE, p_Sender_Local_Code => v_sender_local_code, p_HALO_CODE_In => v_halo_code, p_HALO_CODE_Out => NULL,
--                            p_Result_Status => k_RESULT_STATUS_WARN, p_Result_Code => k_RESULT_CODE_MISSING_MARKETING_STATUS_CODE, p_Result_Text => 'MARKETING_STATUS_CODE is missing!', p_Bad_Field => 'MARKETING_STATUS_CODE', p_Bad_Value => c_rec.MARKETING_STATUS_CODE);
--         END IF;
--         
--         -- Business Rule:  Check the MARKETING_STATUS_CODE is valid
--         IF c_rec.MARKETING_STATUS_CODE IS NOT NULL AND v_marketing_status_id IS NULL THEN
--            -- Raise Business Rule violation
--            LOG_MSG_RESULT (p_Msg_PK => p_Msg_PK, p_Entity_Type_Code => k_ENTITY_TYPE_LICENSE, p_Operation_Type => c_rec.OPERATION_TYPE, p_Sender_Local_Code => v_sender_local_code, p_HALO_CODE_In => v_halo_code, p_HALO_CODE_Out => NULL,
--                            p_Result_Status => k_RESULT_STATUS_FAIL, p_Result_Code => k_RESULT_CODE_INVALID_MARKETING_STATUS_CODE, p_Result_Text => 'MARKETING_STATUS_CODE is invalid!', p_Bad_Field => 'MARKETING_STATUS_CODE', p_Bad_Value => c_rec.MARKETING_STATUS_CODE);
--         END IF;

         -- Business Rule:  Check the RISK_OF_SUPPLY_SHORTAGE_FLAG is present
            if c_rec.risk_of_supply_shortage_flag is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_ross_flag,
                    p_result_text       => 'RISK_OF_SUPPLY_SHORTAGE_FLAG is missing!',
                    p_bad_field         => 'RISK_OF_SUPPLY_SHORTAGE_FLAG',
                    p_bad_value         => c_rec.risk_of_supply_shortage_flag
                );
            end if;
         
         -- Business Rule:  Check the RISK_OF_SUPPLY_SHORTAGE_FLAG is valid
            if
                c_rec.risk_of_supply_shortage_flag is not null
                and v_risk_of_supply_shortage_flag_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_ross_flag,
                    p_result_text       => 'RISK_OF_SUPPLY_SHORTAGE_FLAG is invalid!',
                    p_bad_field         => 'RISK_OF_SUPPLY_SHORTAGE_FLAG',
                    p_bad_value         => c_rec.risk_of_supply_shortage_flag
                );
            end if;

         -- By Operation Type
            case v_operation_type
                when mpd_import_json.k_operation_type_create then   -- Insert

               -- Create Master + Revision
                    v_master_id := master.create_initial_revision_license(
                        p_title       => v_title,
                        p_description => v_title,
                        p_source_key  => v_sender_local_code,
                        p_owner_id    => v_owner_org_id
                    );

                    v_revision := 1;
                    log_debug('IMPORT_LICENSE',
                              'License: created Initial Revision Master_ID='
                              || to_char(v_master_id)
                              || ', Revision='
                              || to_char(v_revision)
                              || ' for Insert of License: '
                              || v_title);
            
            -- For Update/Nullify, find existing Master ID
                else

               -- By Operation Type
                    case v_operation_type
                        when mpd_import_json.k_operation_type_update then   -- Update

                     -- Update the Master
                            v_revision := master.create_new_revision(
                                p_master_id   => v_master_id,
                                p_deactivated => 0,
                                p_product_id  => null,
                                p_source_key  => v_sender_local_code,
                                p_owner_id    => v_owner_org_id
                            );

                            log_debug('IMPORT_LICENSE',
                                      'License insert: created new Revision='
                                      || to_char(v_revision)
                                      || ' for Update of License (for Product having HALO_CODE='
                                      || v_halo_code
                                      || ')');

                        when mpd_import_json.k_operation_type_nullify then   -- Nullify

                     -- Nullify the Master
                            v_revision := master.nullify_master(
                                p_master_id  => v_master_id,
                                p_product_id => null,
                                p_source_key => null,
                                p_owner_id   => v_owner_org_id
                            );

                            log_debug('IMPORT_LICENSE',
                                      'License insert: nullified Master_ID='
                                      || to_char(v_master_id)
                                      || ' for Nullification of License (for Product having HALO_CODE='
                                      || v_halo_code
                                      || ')');

                    end case;
            end case;

         -- Assign new HALO_CODE - N.B. For Mastered entities, it's based on the Master ID
            v_halo_code := 'LIC' || trim(to_char(v_master_id));
         
         -- Insert LICENSE record
         --LOG_DEBUG('IMPORT_LICENSE', 'Inserting record for Master_ID=' || v_master_id || ', Revision=' || v_revision);
            v_license_pk := seq_mpd_mp_license_pk.nextval;
            insert into mpd_mp_license tgt (
                tgt.mpd_mp_license_id,
                tgt.mpd_st_source_id,
                tgt.master_id,
                tgt.revision,
                tgt.application_num,
                tgt.application_type_id,
                tgt.application_date,
                tgt.auth_country_code,
                tgt.auth_date,
                tgt.auth_num,
                tgt.auth_procedure_id,
                tgt.auth_procedure,
                tgt.auth_procedure_start_date,
                tgt.auth_procedure_end_date,
                tgt.auth_status_id,
                tgt.auth_jurisdiction,
                tgt.trade_name,
                tgt.legal_basis_id,
                tgt.validity_period_start_date,
                tgt.validity_period_end_date,
                tgt.exclusivity_start_date,
                tgt.exclusivity_end_date,
                tgt.first_authorised_date,
                tgt.international_birth_date,
                tgt.mah_org_id,
                tgt.marketing_status_id,
                tgt.marketing_start_date,
                tgt.marketing_stop_date,
                tgt.risk_of_supply_shortage_flag,
                tgt.risk_of_supply_shortage_comments,
                tgt.withdrawal_date,
                tgt.sender_local_code,
                tgt.comment_license
            ) values ( v_license_pk,                             -- MPD_MP_LICENSE_ID
                       v_mpd_st_source_id,                       -- MPD_ST_SOURCE_ID
                       v_master_id,                              -- MASTER_ID,
                       v_revision,                               -- REVISION,
                       c_rec.application_num,                    -- APPLICATION_NUM,
                       v_application_type_id,                    -- APPLICATION_TYPE_ID / APPLICATION_TYPE_CODE,
                       c_rec.application_date,                   -- APPLICATION_DATE,
                       c_rec.auth_country_code,                  -- AUTH_COUNTRY_CODE,
                       c_rec.auth_date,                          -- AUTH_DATE,
                       c_rec.auth_num,                           -- AUTH_NUM,
                       v_auth_proc_id,                           -- AUTH_PROCEDURE_ID / AUTH_PROCEDURE_CODE,
                       c_rec.auth_procedure,                     -- AUTH_PROCEDURE,
                       c_rec.auth_procedure_start_date,          -- AUTH_PROCEDURE_START_DATE,
                       c_rec.auth_procedure_end_date,            -- AUTH_PROCEDURE_END_DATE,
                       v_auth_status_id,                         -- AUTH_STATUS_ID / AUTH_STATUS_CODE,
                       c_rec.auth_jurisdiction,                  -- AUTH_JURISDICTION,
                       c_rec.trade_name,                         -- TRADE_NAME,
                       v_legal_basis_id,                         -- LEGAL_BASIS_ID / LEGAL_BASIS_CODE,
                       c_rec.validity_period_start_date,         -- VALIDITY_PERIOD_START_DATE,
                       c_rec.validity_period_end_date,           -- VALIDITY_PERIOD_END_DATE,
                       c_rec.exclusivity_start_date,             -- EXCLUSIVITY_START_DATE,
                       c_rec.exclusivity_end_date,               -- EXCLUSIVITY_END_DATE,
                       c_rec.first_authorised_date,              -- FIRST_AUTHORISED_DATE,
                       c_rec.international_birth_date,           -- INTERNATIONAL_BIRTH_DATE,
                       v_mah_org_id,                             -- MAH_ORG_ID / MAH_ORG_CODE,
                       v_marketing_status_id,                    -- MARKETING_STATUS_ID / MARKETING_STATUS_CODE,
                       c_rec.marketing_start_date,               -- MARKETING_START_DATE,
                       c_rec.marketing_stop_date,                -- MARKETING_STOP_DATE,
                       v_risk_of_supply_shortage_flag_id,        -- RISK_OF_SUPPLY_SHORTAGE_FLAG,
                       c_rec.risk_of_supply_shortage_comments,   -- RISK_OF_SUPPLY_SHORTAGE_COMMENTS,
                       c_rec.withdrawal_date,                    -- WITHDRAWAL_DATE,
                       c_rec.sender_local_code,                  -- SENDER_LOCAL_CODE,
                       c_rec.comment_license                     -- COMMENT_LICENSE
                        );
         -- Fields checked 2022/05/18
         -- APPLICATION_DATE, APPLICATION_NUM, APPLICATION_TYPE_ID, AUTH_COUNTRY_CODE, AUTH_DATE, AUTH_JURISDICTION, AUTH_NUM, AUTH_PROCEDURE, AUTH_PROCEDURE_END_DATE, AUTH_PROCEDURE_ID, AUTH_PROCEDURE_START_DATE,
         -- AUTH_STATUS_ID, COMMENT_LICENSE, EXCLUSIVITY_END_DATE, EXCLUSIVITY_START_DATE, FIRST_AUTHORISED_DATE, HALO_CODE, INTERNATIONAL_BIRTH_DATE, LEGAL_BASIS_ID, MAH_ORG_ID, MARKETING_START_DATE, MARKETING_STATUS_ID, MARKETING_STOP_DATE,
         -- MASTER_ID, MPD_MP_LICENSE_ID, MPD_ST_SOURCE_ID, REVISION, RISK_OF_SUPPLY_SHORTAGE_COMMENTS, RISK_OF_SUPPLY_SHORTAGE_FLAG, SENDER_LOCAL_CODE, TRADE_NAME, VALIDITY_PERIOD_END_DATE, VALIDITY_PERIOD_START_DATE, WITHDRAWAL_DATE

         -- Update the MASTER_TITLE in GPM
            update gom_process_master tgt
            set
                tgt.master_title = v_title
            where
                    tgt.master_id = v_master_id
                and tgt.revision = v_revision;

         -- Trigger event for new/updated/nullified License
            case c_rec.operation_type
                when mpd_import_json.k_operation_type_create then

               -- Call PI/SP
                    log_debug('IMPORT_LICENSE', 'Calling PI/SP Update (LICENSE_CREATED)...');
                    event_management.license_created(
                        p_license_id     => v_license_pk,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_license,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'License Inserted successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_update then

               -- Call PI/SP
                    log_debug('IMPORT_LICENSE', 'Calling PI/SP Update (LICENSE_UPDATED)...');
                    event_management.license_updated(
                        p_license_id     => v_license_pk,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_license,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'License Updated successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_nullify then

               -- Call PI/SP
                    log_debug('IMPORT_LICENSE', 'Calling PI/SP Update (LICENSE_NULLIFIED)...');
                    event_management.license_nullified(
                        p_license_id     => v_license_pk,
                        p_mpd_message_id => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_license,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code,
                        p_halo_code_out     => v_halo_code,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'License Nullified successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

            end case;

        end loop;

    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_license,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code,
                p_halo_code_out     => v_halo_code,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end import_license;

   -- Set License links
    procedure link_mp_license (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_mp_master_id      number;
        v_lic_master_id     number;
        v_halo_code_mp      mpd_mp_license.halo_code%type;
        v_halo_code_license mpd_mp_license.halo_code%type;
        v_sender_local_code varchar2(60 char);
        v_operation_type    number := mpd_import_json.k_operation_type_link;
    begin
        log_debug('LINK_MP_LICENSE', 'BEGIN');
        for c_rec in (
            select
                j.seq_num1                       seq_num1,
                j.operation_type                 operation_type,
                upper(trim(j.halo_code_mp))      halo_code_mp,
                upper(trim(j.halo_code_license)) halo_code_license
            from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities.LINK_MP_LICENSE[*]'
                        columns (
                            seq_num1 for ordinality,
                            operation_type number path '$.OPERATION_TYPE',
                            halo_code_mp varchar2 path '$.HALO_CODE_MP',
                            halo_code_license varchar2 path '$.HALO_CODE_LICENSE'
                        )
                    )
                j
        ) loop
            log_debug('LINK_MP_LICENSE', 'Processing record, OPERATION_TYPE=' || c_rec.operation_type);
      
         -- Reset variables
            v_halo_code_mp := c_rec.halo_code_mp;
            v_halo_code_license := c_rec.halo_code_license;
            v_operation_type := c_rec.operation_type;
            v_mp_master_id := mpd_lookups.get_mp_master_id(v_halo_code_mp);
            v_lic_master_id := mpd_lookups.get_license_master_id(v_halo_code_license);

         -- Business Rule:  Check the OPERATION_TYPE is present
            if c_rec.operation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_link_mp_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code_mp,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_operation_type,
                    p_result_text       => 'OPERATION_TYPE is missing!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_link, mpd_import_json.k_operation_type_unlink ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_link_mp_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code_mp,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_operation_type,
                    p_result_text       => 'OPERATION_TYPE is invalid!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the HALO_CODE_MP is present
            if c_rec.halo_code_mp is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_link_mp_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code_mp,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_parent_halo_code,
                    p_result_text       => 'HALO_CODE_MP is missing!',
                    p_bad_field         => 'HALO_CODE_MP',
                    p_bad_value         => c_rec.halo_code_mp
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_MP is valid
            if
                c_rec.halo_code_mp is not null
                and v_mp_master_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_link_mp_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code_mp,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_parent_halo_code,
                    p_result_text       => 'HALO_CODE_MP is invalid!',
                    p_bad_field         => 'HALO_CODE_MP',
                    p_bad_value         => c_rec.halo_code_mp
                );
            end if;

         -- Business Rule:  Check the HALO_CODE_LICENSE is present
            if c_rec.halo_code_license is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_link_mp_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code_mp,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_parent_halo_code,
                    p_result_text       => 'HALO_CODE_LICENSE is missing!',
                    p_bad_field         => 'HALO_CODE_LICENSE',
                    p_bad_value         => c_rec.halo_code_license
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_LICENSE is valid
            if
                c_rec.halo_code_license is not null
                and v_lic_master_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_link_mp_license,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code_mp,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_parent_halo_code,
                    p_result_text       => 'HALO_CODE_LICENSE is invalid!',
                    p_bad_field         => 'HALO_CODE_LICENSE',
                    p_bad_value         => c_rec.halo_code_license
                );
            end if;

         
         -- By Operation Type
            case v_operation_type
                when mpd_import_json.k_operation_type_link then

               -- Relate the Product to the License - M:M for Martin
               -- For Link Type, use list:  SELECT LV_CHARVAL1 A, LV_NUMVAL1 B FROM GOM_LV WHERE LV_REFID = 111 ORDER BY 1 ASC
                    log_debug('LINK_MP_LICENSE',
                              'Linking Product Master_ID='
                              || to_char(v_mp_master_id)
                              || ', License Master_ID='
                              || to_char(v_lic_master_id));

                    master.link_record(
                        p_master_id        => v_mp_master_id,
                        p_revision         => null,
                        p_linked_master_id => v_lic_master_id,
                        p_link_type_id     => master.k_gpm_lr_lt_child_rec,
                        p_reason           => master.k_gpm_lr_reason_mp_to_license
                    );

                when mpd_import_json.k_operation_type_unlink then

               -- For Link Type, use list:  SELECT LV_CHARVAL1 A, LV_NUMVAL1 B FROM GOM_LV WHERE LV_REFID = 111 ORDER BY 1 ASC
                    log_debug('LINK_MP_LICENSE',
                              'Unlinking Product Master_ID='
                              || to_char(v_mp_master_id)
                              || ', License Master_ID='
                              || to_char(v_lic_master_id));

                    master.unlink_record(
                        p_master_id        => v_mp_master_id,
                        p_revision         => null,
                        p_linked_master_id => v_lic_master_id,
                        p_link_type_id     => master.k_gpm_lr_lt_child_rec
                    );

            end case;
         
         -- Trigger event for new/updated/nullified License
            case c_rec.operation_type
                when mpd_import_json.k_operation_type_link then

               -- Call PI/SP
                    log_debug('LINK_MP_LICENSE', 'Calling PI/SP Update (MP_LICENSE_LINKED)...');
                    event_management.mp_license_linked(
                        p_license_master_id => v_lic_master_id,
                        p_mpd_mp_master_id  => v_mp_master_id,
                        p_mpd_message_id    => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_link_mp_license,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code_mp,
                        p_halo_code_out     => v_halo_code_mp,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Product Linked to License successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

                when mpd_import_json.k_operation_type_unlink then

               -- Call PI/SP
                    log_debug('LINK_MP_LICENSE', 'Calling PI/SP Update (MP_LICENSE_UNLINKED)...');
                    event_management.mp_license_unlinked(
                        p_license_master_id => v_lic_master_id,
                        p_mpd_mp_master_id  => v_mp_master_id,
                        p_mpd_message_id    => p_msg_pk
                    );

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_link_mp_license,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code_mp,
                        p_halo_code_out     => v_halo_code_mp,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Product Unlinked from License successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );

            end case;

        end loop;

        log_debug('LINK_MP_LICENSE', 'END');
    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_link_mp_license,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code_mp,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end link_mp_license;

   -- Set Group to Medicinal Product links
    procedure link_grp_mp (
        p_json_text in clob,
        p_msg_pk    in number
    ) is

        v_grp_master_id     number;
        v_mp_master_id      number;
        v_halo_code_grp     mpd_mp_group.halo_code%type;
        v_halo_code_mp      mpd_mp.halo_code%type;
        v_sender_local_code varchar2(60 char);
        v_operation_type    number := mpd_import_json.k_operation_type_link;
    begin
        log_debug('LINK_GRP_MP', 'BEGIN');
        for c_rec in (
            select
                j.seq_num1                     seq_num1,
                j.operation_type               operation_type,
                upper(trim(j.halo_code_group)) halo_code_group,
                upper(trim(j.halo_code_mp))    halo_code_mp
            from
                    json_table ( p_json_text, '$.HALO_message.MPD_entities.LINK_GRP_MP[*]'
                        columns (
                            seq_num1 for ordinality,
                            operation_type number path '$.OPERATION_TYPE',
                            halo_code_group varchar2 path '$.HALO_CODE_GROUP',
                            halo_code_mp varchar2 path '$.HALO_CODE_MP'
                        )
                    )
                j
        ) loop
            log_debug('LINK_GRP_MP', 'Processing record, OPERATION_TYPE=' || c_rec.operation_type);
      
         -- Reset variables
            v_halo_code_grp := c_rec.halo_code_group;
            v_halo_code_mp := c_rec.halo_code_mp;
            v_operation_type := c_rec.operation_type;
            v_grp_master_id := mpd_lookups.get_mp_group_master_id(v_halo_code_grp);
            v_mp_master_id := mpd_lookups.get_mp_master_id(v_halo_code_mp);

         -- Business Rule:  Check the HALO_CODE_GROUP is present
            if c_rec.halo_code_group is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_link_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code_mp,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_parent_halo_code,
                    p_result_text       => 'HALO_CODE_GROUP is missing!',
                    p_bad_field         => 'HALO_CODE_GROUP',
                    p_bad_value         => c_rec.halo_code_group
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_GROUP is valid
            if
                c_rec.halo_code_group is not null
                and v_grp_master_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_link_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code_mp,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_parent_halo_code,
                    p_result_text       => 'HALO_CODE_GROUP is invalid!',
                    p_bad_field         => 'HALO_CODE_GROUP',
                    p_bad_value         => c_rec.halo_code_group
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is present
            if c_rec.operation_type is null then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_link_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code_mp,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_missing_operation_type,
                    p_result_text       => 'OPERATION_TYPE is missing!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the OPERATION_TYPE is valid
            if c_rec.operation_type not in ( mpd_import_json.k_operation_type_link, mpd_import_json.k_operation_type_unlink ) then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_link_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code_mp,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_operation_type,
                    p_result_text       => 'OPERATION_TYPE is invalid!',
                    p_bad_field         => 'OPERATION_TYPE',
                    p_bad_value         => c_rec.operation_type
                );
            end if;

         -- Business Rule:  Check the HALO_CODE_MP is present
            if c_rec.halo_code_mp is null then
            -- Raise Business Rule warning
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_link_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code_mp,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_warn,
                    p_result_code       => k_result_code_missing_parent_halo_code,
                    p_result_text       => 'HALO_CODE_MP is missing!',
                    p_bad_field         => 'HALO_CODE_MP',
                    p_bad_value         => c_rec.halo_code_mp
                );
            end if;
         
         -- Business Rule:  Check the HALO_CODE_MP is valid
            if
                c_rec.halo_code_mp is not null
                and v_mp_master_id is null
            then
            -- Raise Business Rule violation
                log_msg_result(
                    p_msg_pk            => p_msg_pk,
                    p_entity_type_code  => k_entity_type_link_mp_grp,
                    p_operation_type    => c_rec.operation_type,
                    p_sender_local_code => v_sender_local_code,
                    p_halo_code_in      => v_halo_code_mp,
                    p_halo_code_out     => null,
                    p_result_status     => k_result_status_fail,
                    p_result_code       => k_result_code_invalid_parent_halo_code,
                    p_result_text       => 'HALO_CODE_MP is invalid!',
                    p_bad_field         => 'HALO_CODE_MP',
                    p_bad_value         => c_rec.halo_code_mp
                );
            end if;

         
         -- By Operation Type
            case v_operation_type
                when mpd_import_json.k_operation_type_link then

               -- Relate the Product to the GROUP - M:M for Martin
               -- For Link Type, use list:  SELECT LV_CHARVAL1 A, LV_NUMVAL1 B FROM GOM_LV WHERE LV_REFID = 111 ORDER BY 1 ASC
                    log_debug('LINK_GRP_MP',
                              'Linking Product Master_ID='
                              || to_char(v_mp_master_id)
                              || ', Group Master_ID='
                              || to_char(v_grp_master_id));

                    master.link_record(
                        p_master_id        => v_grp_master_id,
                        p_revision         => null,
                        p_linked_master_id => v_mp_master_id,
                        p_link_type_id     => master.k_gpm_lr_lt_child_rec,
                        p_reason           => master.k_gpm_lr_reason_pbg_to_mp
                    );

                when mpd_import_json.k_operation_type_unlink then

               -- For Link Type, use list:  SELECT LV_CHARVAL1 A, LV_NUMVAL1 B FROM GOM_LV WHERE LV_REFID = 111 ORDER BY 1 ASC
                    log_debug('LINK_GRP_MP',
                              'Unlinking Product Master_ID='
                              || to_char(v_mp_master_id)
                              || ', Group Master_ID='
                              || to_char(v_grp_master_id));

                    master.unlink_record(
                        p_master_id        => v_grp_master_id,
                        p_revision         => null,
                        p_linked_master_id => v_mp_master_id,
                        p_link_type_id     => master.k_gpm_lr_lt_child_rec
                    );

            end case;
         
         -- Trigger event for new/updated/nullified GROUP
            case c_rec.operation_type
                when mpd_import_json.k_operation_type_link then

               -- Call PI/SP
               --LOG_DEBUG ('LINK_GRP_MP', 'Calling PI/SP Update (GROUP_MP_LINKED)...');
               --EVENT_MANAGEMENT.GROUP_MP_LINKED (p_GROUP_MASTER_ID => v_grp_master_id, p_MPD_MP_MASTER_ID => v_MP_master_id);

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_link_mp_grp,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code_mp,
                        p_halo_code_out     => v_halo_code_mp,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Group Linked to Product successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );
                when mpd_import_json.k_operation_type_unlink then

               -- Call PI/SP
               --LOG_DEBUG ('LINK_GRP_MP', 'Calling PI/SP Update (GROUP_MP_UNLINKED)...');
               --EVENT_MANAGEMENT.GROUP_MP_UNLINKED (p_GROUP_MASTER_ID => v_grp_master_id, p_MPD_MP_MASTER_ID => v_MP_master_id);

               -- Log success result
                    log_msg_result(
                        p_msg_pk            => p_msg_pk,
                        p_entity_type_code  => k_entity_type_link_mp_grp,
                        p_operation_type    => v_operation_type,
                        p_sender_local_code => v_sender_local_code,
                        p_halo_code_in      => v_halo_code_mp,
                        p_halo_code_out     => v_halo_code_mp,
                        p_result_status     => k_result_status_pass,
                        p_result_code       => k_result_code_pass,
                        p_result_text       => 'Group Unlinked from Product successfully!',
                        p_bad_field         => null,
                        p_bad_value         => null
                    );
            end case;

        end loop;

        log_debug('LINK_GRP_MP', 'END');
    exception
        when ex_business_rule_violation then
         -- Stop processing the message
            raise;
        when others then
         -- Log Unexpected error
            log_msg_result(
                p_msg_pk            => p_msg_pk,
                p_entity_type_code  => k_entity_type_link_mp_grp,
                p_operation_type    => v_operation_type,
                p_sender_local_code => v_sender_local_code,
                p_halo_code_in      => v_halo_code_mp,
                p_halo_code_out     => null,
                p_result_status     => k_result_status_error,
                p_result_code       => sqlcode,
                p_result_text       => sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace(),
                p_bad_field         => null,
                p_bad_value         => null
            );

         -- Stop processing the message
            raise;
    end link_grp_mp;

   -- Single entry point for all MPD Submissions
    function import_mpd_msg (
        p_mpd_msg_json in clob
    ) return clob is
   
      --v_exception_code       NUMBER;
      --v_exception_text       VARCHAR2(2000 CHAR);
        v_ack_json clob;
        v_msg_pk   number;
    begin
      -- Save it in MPD_MESSAGE
        log_info('IMPORT_MPD_MSG', 'MPG Message processing started...');
        v_msg_pk := seq_mpd_message_pk.nextval;
        insert /*+ NOPARALLEL NO_CPU_COSTING NO_STATEMENT_QUEUING */ into mpd_message tgt (
            mpd_message_id,
            content_request,
            session_id,
            request_timestamp,
            sender
        ) values ( v_msg_pk,
                   case
                       when k_save_msg_clobs = 1 then
                           p_mpd_msg_json
                       else
                           null
                   end,
                   dbms_session.unique_session_id,
                   current_timestamp,
                   null ); --SENDER  --TODO: SENDER?
        commit;

      -- We will roll back the entire message in case of any failure - otherwise the sender has a hard job to unravel the mess
        savepoint before_import_entities;
      
      -- Import each type of entity
        begin
            log_info('IMPORT_MPD_MSG', 'Processing Entities in message...');
            import_organisation(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );
            import_source(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );
            import_admin_route(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );
            import_pharm_form(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );
            import_atc(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );
            import_mfl(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );
            import_substance(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );
            import_mp(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );
            import_device(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );
            import_manual_sp(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );     -- Deprecated in favor of Scientific Ingredient Group, which is mastered business data
            import_manual_pi(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );     -- Deprecated in favor of Product Group, which is mastered business data
            import_sci_ing_grp(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );   -- Replaces Manual SP
            import_mp_grp(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );        -- Replaced Manual PI
            import_license(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );       -- Actual License definition (independent of Product)
            link_mp_license(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );      -- Link or unlink License to Product
            link_grp_mp(
                p_json_text => p_mpd_msg_json,
                p_msg_pk    => v_msg_pk
            );          -- Link or unlink Group to Product
        exception
            when ex_business_rule_violation then
            -- Business Rule violations = already logged
                log_warn('IMPORT_MPD_MSG', 'Processing Entities in message...  A Business Rule violation occurred, rolling back!');
                rollback to before_import_entities;
            when others then
            -- Unhandled exceptions = already logged
            -- Abort and roll back
                log_error('IMPORT_MPD_MSG',
                          'Processing Entities in message...  An unexpected error occurred, rolling back!  Error was: '
                          || sqlerrm
                          || chr(13)
                          || chr(10)
                          || dbms_utility.format_error_backtrace());

                rollback to before_import_entities;
        end;

      -- Build the Ack
        log_info('IMPORT_MPD_MSG', 'Assembling acknowledgment...');
        v_ack_json := build_msg_ack(p_msg_pk => v_msg_pk);

      -- Mark the message as processed
        log_info('IMPORT_MPD_MSG', 'Updating message with acknowledgment...');
        update /*+ NOPARALLEL NO_CPU_COSTING NO_STATEMENT_QUEUING */ mpd_message tgt
        set
            tgt.response_timestamp = current_timestamp,
            tgt.content_response = v_ack_json
        where
            tgt.mpd_message_id = v_msg_pk;

        commit;
        log_info('IMPORT_MPD_MSG', 'MPG Message processing completed!');
        return v_ack_json;
    exception
        when others then
         -- Log Error
            log_error('IMPORT_MPD_MSG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end import_mpd_msg;

    procedure recover_devids is
    begin
      -- Reprocess DEVIDs
        for c_rec in (
            select
                m.content_request,
                r.mpd_message_id,
                d.mpd_device_id,
                r.sender_local_code
            from
                     halo.mpd_message m
                join halo.mpd_message_result r on m.mpd_message_id = r.mpd_message_id
                join halo.mpd_device         d on r.halo_code_out = d.halo_code
                join halo.gom_process_master gpm on d.master_id = gpm.master_id
                                                    and d.revision = gpm.revision
                                                    and gpm.current_revision = 1
            where
                    r.entity_type_code = 'DEV'
                and r.result_status = 'PASS'
                and not exists (
                    select
                        1
                    from
                        halo.mpd_device_devid did
                    where
                        did.mpd_device_id = d.mpd_device_id
                )
        ) loop
            import_device_devid(
                p_json_text      => c_rec.content_request,
                p_msg_pk         => c_rec.mpd_message_id,
                p_mpd_device_id  => c_rec.mpd_device_id,
                p_device_seq_num => null,
                p_slc            => c_rec.sender_local_code
            );

            commit;
        end loop;
    end recover_devids;

    procedure reprocess_missing_org_msgs (
        p_last_status in varchar2,
        p_from_date   in timestamp,
        p_to_date     in timestamp,
        p_reuse_msg   in boolean
    ) is

        v_response_json clob;
        v_status_code   number;
        v_last_status   varchar2(30 char) := nvl(
            upper(trim(p_last_status)),
            'UNSUCCESSFUL'
        );
    begin
        log_debug('REPROCESS_MISSING_ORG_MSGS', 'BEGIN');
        log_info('REPROCESS_MISSING_ORG_MSGS', 'MPD Message processing started...');
        for c_msg in (
         -- Find all Organisation messages
            select
                m.mpd_message_id,
                m.content_request,
                r.sender_local_code
            from
                     mpd_message m
                join mpd_message_result r on m.mpd_message_id = r.mpd_message_id
            where
                    r.entity_type_code = 'ORG'
                and r.result_status = case v_last_status
                    when 'ALL'          then
                        r.result_status  -- Do all
                    when 'UNSUCCESSFUL' then
                            case r.result_status
                                when 'ERROR' then
                                    'ERROR'
                                when 'FAIL'  then
                                    'FAIL'
                                else
                                    v_last_status
                            end  -- Do ERROR + FAIL
                    else
                        v_last_status   -- Do specified status only
                                      end
                and m.content_request is not null
                and r.halo_code_out is not null
                and not exists (
                    select
                        1
                    from
                        gom_orgentities o
                    where
                        o.halo_code = r.halo_code_out
                )
                and m.request_timestamp between nvl(p_from_date, m.request_timestamp) and nvl(p_to_date, m.request_timestamp)
         --AND SENDER....
            order by
                m.mpd_message_id,
                r.mpd_message_result_id
        ) loop
            if nvl(p_reuse_msg, k_reprocess_reuse_failed_msg_default) then
            -- Reuse existing message (pass PK to p_MPD_Message_ID, don't use p_MPD_Msg_JSON)
                log_info('REPROCESS_MISSING_ORG_MSGS',
                         'Reprocessing message MPD_MESSAGE_ID=' || to_char(c_msg.mpd_message_id));
                mpd_import_json.import_mpd_msg_int(
                    p_mpd_message_id => c_msg.mpd_message_id,
                    p_reponse_json   => v_response_json,
                    p_status_code    => v_status_code
                );

            else
            -- Send as new, separate message (pass content to p_MPD_Msg_JSON, dont use p_MPD_Message_ID)
                log_info('REPROCESS_MISSING_ORG_MSGS',
                         'Resending message MPD_MESSAGE_ID=' || to_char(c_msg.mpd_message_id));
                mpd_import_json.import_mpd_msg(
                    p_mpd_msg_json => c_msg.content_request,
                    p_reponse_json => v_response_json,
                    p_status_code  => v_status_code
                );

            end if;
        end loop;

        log_debug('REPROCESS_MISSING_ORG_MSGS', 'END');
    end reprocess_missing_org_msgs;

   -- This puts back Original MASTER_ID after restoring lost Organisations
    procedure restore_halo_codes_from_reloaded is
        v_rows_affected number;
    begin
        log_debug('RESTORE_HALO_CODES_FROM_RELOADED', 'BEGIN');

      -- Disable FK on GOM_ORGENTITIES, so that the MASTER_IDs can be updated in both GOM_PROCESS_MASTER + GOM_ORGENTITIES
        log_debug('RESTORE_HALO_CODES_FROM_RELOADED', 'Disabling FK on GOM_ORGENTITIES, so that the MASTER_IDs can be updated in both GOM_PROCESS_MASTER + GOM_ORGENTITIES...'
        );
        halo_db_util.exec_no_err_commit(k_module_name, k_package_name, 'RESTORE_HALO_CODES_FROM_RELOADED', 'ALTER TABLE GOM_ORGENTITIES MODIFY CONSTRAINT GOM_ORGENTITIES_FK DISABLE'
        );

      -- Roll back to here if it fails
        savepoint pre_restore_org_halo_codes;

      -- Update MASTER_ID + REVISION in GOM_PROCESS_MASTER (unless they still exist) 
        log_debug('RESTORE_HALO_CODES_FROM_RELOADED', 'Updating MASTER_ID in GOM_PROCESS_MASTER to correspond to restored ORGENTITIES_ID values, for records missing from GOM_PROCESS_MASTER...'
        );
        merge into gom_process_master tgt
        using (
            with orig as (
            -- Old missing
                select
                    r.mpd_message_result_id,
                    r.sender_local_code,
                    r.halo_code_out                       halo_code_orig,
                    to_number(substr(r.halo_code_out, 4)) master_id
                from
                         mpd_message m
                    join mpd_message_result r on m.mpd_message_id = r.mpd_message_id
                where
                        r.entity_type_code = 'ORG'
                    and r.halo_code_out is not null
                    and r.result_status = 'PASS'
                    and not exists (
                        select
                            1
                        from
                            gom_orgentities o
                        where
                            o.halo_code = r.halo_code_out
                    )
            ), reloaded as (
            -- New reloaded
                select
                    r.mpd_message_result_id,
                    r.sender_local_code,
                    r.halo_code_out                       halo_code_tmp,
                    to_number(substr(r.halo_code_out, 4)) master_id
                from
                         mpd_message m
                    join mpd_message_result r on m.mpd_message_id = r.mpd_message_id
                where
                        r.entity_type_code = 'ORG'
                    and r.halo_code_out is not null
                    and r.result_status = 'PASS'
                    and exists (
                        select
                            1
                        from
                            gom_orgentities o
                        where
                            o.halo_code = r.halo_code_out
                    )
            )
            select
                gpm.rowid          rid, --GPM.MASTER_ID, GPM.REVISION,
                orig.master_id     master_id_orig,
                orig.halo_code_orig,
                reloaded.master_id master_id_tmp,
                reloaded.halo_code_tmp,
                reloaded.mpd_message_result_id
            from
                     orig
                join reloaded on orig.sender_local_code = reloaded.sender_local_code
                join gom_process_master gpm on reloaded.master_id = gpm.master_id
            where
                    reloaded.mpd_message_result_id > orig.mpd_message_result_id
                and not exists (
                    select
                        1
                    from
                        gom_process_master tgt2
                    where
                        tgt2.master_id = orig.master_id
                )
        ) src on ( src.rid = tgt.rowid )
        when matched then update
        set tgt.master_id = src.master_id_orig,
            tgt.revision = 1,
            tgt.last_modified_date = current_timestamp;

        v_rows_affected := sql%rowcount;
        log_info('RESTORE_HALO_CODES_FROM_RELOADED',
                 'Updating MASTER_ID in GOM_PROCESS_MASTER to correspond to restored ORGENTITIES_ID values, for records missing from GOM_PROCESS_MASTER...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');

      -- Update ORGENTITIES_ID + REVISION in GOM_ORGENTITIES
        log_debug('RESTORE_HALO_CODES_FROM_RELOADED', 'Updating ORGENTITIES_ID in GOM_ORGENTITIES to correspond to restored ORGENTITIES_ID values, for records missing from GOM_ORGENTITIES...'
        );
        merge into gom_orgentities tgt
        using (
            with orig as (
            -- Old missing
                select
                    r.mpd_message_result_id,
                    r.sender_local_code,
                    r.halo_code_out                       halo_code_orig,
                    to_number(substr(r.halo_code_out, 4)) master_id  --ORGENTITIES_ID
                from
                         mpd_message m
                    join mpd_message_result r on m.mpd_message_id = r.mpd_message_id
                where
                        r.entity_type_code = 'ORG'
                    and r.halo_code_out is not null
            --AND    R.RESULT_STATUS IN ('ERROR', 'FAIL')
                    and r.result_status = 'PASS'
                    and not exists (
                        select
                            1
                        from
                            gom_orgentities o
                        where
                            o.halo_code = r.halo_code_out
                    )
            ), reloaded as (
            -- New reloaded
                select
                    r.mpd_message_result_id,
                    r.sender_local_code,
                    r.halo_code_out                       halo_code_tmp,
                    to_number(substr(r.halo_code_out, 4)) master_id
                from
                         mpd_message m
                    join mpd_message_result r on m.mpd_message_id = r.mpd_message_id
                where
                        r.entity_type_code = 'ORG'
                    and r.halo_code_out is not null
            --AND    R.RESULT_STATUS IN ('ERROR', 'FAIL')
                    and r.result_status = 'PASS'
                    and exists (
                        select
                            1
                        from
                            gom_orgentities o
                        where
                            o.halo_code = r.halo_code_out
                    )
            )
            select
                goe.rowid          rid,
                orig.master_id     master_id_orig,
                orig.halo_code_orig,
                reloaded.master_id master_id_tmp,
                reloaded.halo_code_tmp,
                reloaded.mpd_message_result_id
            from
                     orig
                join reloaded on orig.sender_local_code = reloaded.sender_local_code
                join gom_orgentities goe on reloaded.master_id = goe.orgentities_id
            where
                reloaded.mpd_message_result_id > orig.mpd_message_result_id
        ) src on ( src.rid = tgt.rowid )
        when matched then update
        set tgt.orgentities_id = src.master_id_orig,
            tgt.revision = 1,
            tgt.last_modified_date = current_timestamp;

        log_info('RESTORE_HALO_CODES_FROM_RELOADED',
                 'Updating ORGENTITIES_ID in GOM_ORGENTITIES to correspond to restored ORGENTITIES_ID values, for records missing from GOM_ORGENTITIES...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');

      -- Mark New reloaded leftovers as duff
        log_debug('RESTORE_HALO_CODES_FROM_RELOADED', 'Updating MPD_MESSAGE with comments marking these records as defunct...');
        update mpd_message tgt
        set
            tgt.comment_msg = 'Redundant msg from Org restore on 2023-07-03 12:45.  The Org HALO_CODEs in the table MPD_MESSAGE_RESULT no longer exist in GOM_ORGENTITIES, because once reloaded those in GOM_ORGENTITIES had their HALO_CODEs updated to prior values.'
            ,
            tgt.last_modified_date = current_timestamp
        where
            exists (
                select
                    1
                from
                         mpd_message m
                    join mpd_message_result r on m.mpd_message_id = r.mpd_message_id
                where
                        r.entity_type_code = 'ORG'
                    and r.halo_code_out is not null
         --AND    R.RESULT_STATUS IN ('ERROR', 'FAIL')
                    and r.result_status = 'PASS'
                    and m.mpd_message_id = tgt.mpd_message_id
                    and not exists (
                        select
                            1
                        from
                            gom_orgentities o
                        where
                            o.halo_code = r.halo_code_out
                    )
                    and exists (
                        select
                            1
                        from
                            gom_process_master o
                        where
                            o.master_id = to_number(substr(r.halo_code_out, 4))
                    )
            );

        log_info('RESTORE_HALO_CODES_FROM_RELOADED',
                 'Updating MPD_MESSAGE with comments marking these records as defunct...  ...'
                 || to_char(v_rows_affected)
                 || ' records updated!');

      -- All good - commit!
        commit;
        halo_db_util.exec_no_err_commit(k_module_name, k_package_name, 'RESTORE_HALO_CODES_FROM_RELOADED', 'ALTER TABLE GOM_ORGENTITIES MODIFY CONSTRAINT GOM_ORGENTITIES_FK ENABLE NOVALIDATE'
        );
        halo_db_util.exec_no_err_commit(k_module_name, k_package_name, 'RESTORE_HALO_CODES_FROM_RELOADED', 'ALTER TABLE GOM_ORGENTITIES MODIFY CONSTRAINT GOM_ORGENTITIES_FK ENABLE VALIDATE'
        );
    exception
        when others then
            rollback to pre_restore_org_halo_codes;
            log_error('RESTORE_HALO_CODES_FROM_RELOADED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            halo_db_util.exec_no_err_commit(k_module_name, k_package_name, 'RESTORE_HALO_CODES_FROM_RELOADED', 'ALTER TABLE GOM_ORGENTITIES MODIFY CONSTRAINT GOM_ORGENTITIES_FK ENABLE NOVALIDATE'
            );
            halo_db_util.exec_no_err_commit(k_module_name, k_package_name, 'RESTORE_HALO_CODES_FROM_RELOADED', 'ALTER TABLE GOM_ORGENTITIES MODIFY CONSTRAINT GOM_ORGENTITIES_FK ENABLE VALIDATE'
            );
    end restore_halo_codes_from_reloaded;

   -- This procedure is called by the ad-hoc background job, for ad-hoc fixes as needed
    procedure do_all is
    begin
        log_debug('DO_ALL', 'BEGIN');
      --RECOVER_DEVIDS;
        reprocess_missing_org_msgs(
            p_last_status => 'PASS',
            p_from_date   => null,
            p_to_date     => null,
            p_reuse_msg   => false
        );

        log_info('DO_ALL', 'END');
    end do_all;

    procedure job_schedule is
    begin
        log_debug('JOB_SCHEDULE', 'Calling HALO_DB_UTIL.JOB_SCHEDULE with "'
                                  || k_job_name
                                  || '" and "'
                                  || k_job_str
                                  || '"...');

        halo_db_util.job_schedule(k_job_name, k_job_str, 'PLSQL_BLOCK');
    end job_schedule;

    procedure start_scheduled_job is
    begin
        log_debug('START_SCHEDULED_JOB', 'Calling HALO_DB_UTIL.START_SCHEDULED_JOB...');
        halo_db_util.start_scheduled_job(k_job_name);
    end start_scheduled_job;

    procedure stop_scheduled_job is
    begin
        halo_db_util.stop_scheduled_job(k_job_name);
    end stop_scheduled_job;

    procedure do_all_background is
    begin
        log_debug('DO_ALL_BACKGROUND', 'Calling JOB_SCHEDULE...');
        job_schedule;
        log_debug('DO_ALL_BACKGROUND', 'Calling START_SCHEDULED_JOB...');
        start_scheduled_job;
    end do_all_background;

end mpd_recover_json;
/

