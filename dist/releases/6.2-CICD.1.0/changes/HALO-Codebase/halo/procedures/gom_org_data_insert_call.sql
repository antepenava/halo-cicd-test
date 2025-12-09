-- liquibase formatted sql
-- changeset HALO:1764246501180 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_org_data_insert_call.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_org_data_insert_call.sql:null:05b45a9260f032a89398e0a2fe7a48b58ace6f98:create

create or replace procedure halo.gom_org_data_insert_call /******************************************************************************************************************
	File Name     : GOM_ORG_DATA_INSERT_CALL
	Purpose       : To import ORGANIZATION JSON data to HALO
	Input         : JSON Format data
	Change Log    : Praveen Gupta, 05-JUL-2022 Created 
                    Sudarshan Hegde,04-AUG-2022 Created Jira ID: HLP-1963 HLP-1986
                    Sudarshan Hegde,11-AUG-2022 HLP-2016
					Sudarshan Hegde,22-Aug-2022 HLP-2112
                    Sudarshan Hegde,25-Aug-2022 HLP-2158
                    Sudarshan Hegde,27-Sep-2022 HLP-1876 - to put master id's revision 
                    JD,13-Jun-2025 HLP-13564 - select root organization for the current entity instead of defaulting to value 1 
	******************************************************************************************************************/ (
    p_json_text in clob,
    p_response  out clob
) is

    v_master_id         gom_orgentities.orgentities_id%type;
    v_revision          gom_orgentities.revision%type;
    v_prev_revision     gom_orgentities.revision%type;
    v_root_org_id       number;
    v_parent_org_id     number;
    v_parent_org_rev    number;
    v_halo_code         gom_orgentities.e2b_identifier%type;
    v_org_type_id       gom_orgentities.orgentities_type%type;
    v_created_date      timestamp := current_timestamp;
    v_created_by        varchar2(60 char) := 'CURRENT_USER TO DO';
    v_nullified_date    timestamp;
    v_nullified_by      varchar2(60 char);
    v_operation_type    number;
    v_sender_local_code varchar2(60 char);
    l_ext_wf_id         number;
    l_imp_wf_id         number;
    v_errorstring       varchar2(2000);
    wf_ext_name         varchar2(300) := '';
    wf_imp_name         varchar2(300) := '';
    l_object            json_object_t;
    l_arrayobj          json_array_t;
    l_key_list          json_key_list;
    l_element           json_element_t;
    keydata             varchar(255);
    valuedata           varchar(255);
    v_countrycode       number;
begin
    --HALO_DB_LOGGER.WRITE_LOG ('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,'INCOMING JSON: '|| p_JSON_Text);
    begin
        select
            root_orgentity_id
        into v_root_org_id
        from
            gom_halo_entities
        where
            entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

    exception
        when others then
            halo_db_logger.write_log('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                     'No root organization defined for current entity');
            return;
    end;

    for c_rec in (
        select
            j.seq_num1                       seq_num1,
                   --J.OPERATION_TYPE                      OPERATION_TYPE,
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
            trim(j.sender_local_code)        sender_local_code,
            j.isactive                       isactive,
            j.isreportingdestination         isreportingdestination,
            j.otheridentifier                otheridentifier,
            j.workflowtype                   workflowtype,
            j.orgsource                      orgsource
        from
                json_table ( p_json_text, '$.HALO_message.MPD_entities.ORGANISATION[*]'
                    columns (
                        seq_num1 for ordinality,
                  --OPERATION_TYPE            NUMBER   PATH '$.OPERATION_TYPE',
                        halo_code varchar2 path '$.HALO_CODE',
                        halo_code_parent varchar2 path '$.HALO_CODE_PARENT', -- Added
                        organisation_type varchar2 path '$.ORGANISATION_TYPE',                                              -- Supplied by dynamic name;  will decode to ID
                        routing_id varchar2 path '$.IDENTIFIER',                                                     -- ROUTING_ID
                        organisation_name varchar2 path '$.ORGANISATION',                                                   -- ORGANISATION_NAME
                        department varchar2 path '$.DEPARTMENT',                                                     -- DEPARTMENT
                        title varchar2 path '$.TITLE',                                                          -- TITLE
                        givenname varchar2 path '$.GIVENNAME',                                                      -- GIVENNAME
                        middlename varchar2 path '$.MIDDLENAME',                                                     -- MIDDLENAME
                        familyname varchar2 path '$.FAMILYNAME',                                                     -- FAMILYNAME
                        streetaddress varchar2 path '$.STREETADDRESS',                                                  -- STREETADDRESS
                        city varchar2 path '$.CITY',                                                           -- CITY
                        state varchar2 path '$.STATE',                                                          -- STATE
                        postcode varchar2 path '$.POSTCODE',                                                       -- POSTCODE
                        countrycode varchar2 path '$.COUNTRYCODE',                                                    -- COUNTRYCODE
                        tel varchar2 path '$.TEL',                                                            -- TEL
                        telextension varchar2 path '$.TELEXTENSION',                                                   -- TELEXTENSION
                        telcountrycode varchar2 path '$.TELCOUNTRYCODE',                                                 -- TELCOUNTRYCODE
                        fax varchar2 path '$.FAX',                                                            -- FAX
                        faxextension varchar2 path '$.FAXEXTENSION',                                                   -- FAXEXTENSION
                        faxcountrycode varchar2 path '$.FAXCOUNTRYCODE',                                                 -- FAXCOUNTRYCODE
                        emailaddress varchar2 path '$.EMAILADDRESS',                                                   -- EMAILADDRESS
                        comment_org varchar2 path '$.COMMENT',                                                        -- COMMENT
                        sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',                                              -- SENDER_LOCAL_CODE
                        isactive varchar2 path '$.ISACTIVE',                                                       -- ISACTIVE
                        isreportingdestination varchar2 path '$.ISREPORTINGDESTINATION',                                         -- ISREPORTINGDESTINATION
                        otheridentifier varchar2 format json path '$.OTHERIDENTIFIER',                                    -- OTHERIDENTIFIER 
                        workflowtype varchar2 path '$.WORKFLOWTYPE',                                                   -- ISREPORTINGDESTINATION
                        orgsource varchar2 path '$.SOURCE'
                    )
                )
            j
    ) loop
        --LOG_DEBUG('IMPORT_ORGANISATION', 'Org: Processing record, OPERATION_TYPE=' || c_rec.OPERATION_TYPE);
        halo_db_logger.write_log('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                 'Importing Org ' || c_rec.organisation_name);

        begin
            wf_ext_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'EXTERNAL_WORKFLOW');
            select
                wf_id
            into l_ext_wf_id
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

                halo_db_logger.write_log('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                         v_errorstring);
                raise;
        end;

        begin
            wf_imp_name := gom_get_common_profile_value('ORG_WORKFLOWS', 'IMPORTED_WORKFLOW');
            select
                wf_id
            into l_imp_wf_id
            from
                gom_wf
            where
                upper(wf_name) = upper(wf_imp_name);

        exception
            when others then
                v_errorstring := 'Configuration missing. Could not find value for EXTERNAL_WORKFLOW under parameter ORG_WORKFLOWS. '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                         v_errorstring);
                raise;
        end;
        -- Reset variables
        v_master_id := null;
        v_revision := null;
        v_halo_code := c_rec.halo_code;
        v_nullified_date := null;
        v_nullified_by := null;
        --v_operation_type      := c_rec.OPERATION_TYPE;
        v_org_type_id := mpd_lookups.get_org_type_id(
            p_org_type_name => upper(trim(c_rec.organisation_type)),
            p_wf_id         => l_imp_wf_id
        ); --MASTER.k_WF_ORG_EXT_ID);
        v_sender_local_code := c_rec.sender_local_code;
        if c_rec.halo_code_parent is null then
            v_parent_org_id := v_root_org_id;
        else
            begin
                v_parent_org_id := mpd_lookups.get_org_masterid_from_sourceid(c_rec.halo_code_parent);
            exception
                when others then
                    halo_db_logger.write_log('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                             'Invalid parent org.');
                    return;
            end;
        end if;
        -- Business Rule:  Check the ORGANISATION_TYPE was specified
        if c_rec.organisation_type is null then
            -- Raise Business Rule violation
            halo_db_logger.write_log('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                     'ORGANISATION_TYPE is missing');
            return;
        end if;
        -- Business Rule:  Check the ORGANISATION_TYPE is valid
        if v_org_type_id is null then
            -- Raise Business Rule violation
            halo_db_logger.write_log('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                     'ORGANISATION_TYPE is invalid, Organisation Type:'
                                     || c_rec.organisation_type
                                     || '. Wf_id:'
                                     || l_ext_wf_id);

            return;
        end if;

        if c_rec.countrycode is not null then
            begin
                select
                    territory_id
                into v_countrycode
                from
                    view_territories_incl_alt
                where
                    ( upper(territory) = c_rec.countrycode
                      or upper(iso2char) = upper(c_rec.countrycode) )
                    and rownum = 1;

            exception
                when no_data_found then
                    v_countrycode := null;
                    halo_db_logger.write_log('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                             'No country found in configuration for country code:' || c_rec.countrycode);

            end;
        end if;
        -- Business Rule:  Check the SENDER_LOCAL_CODE was specified
        if v_sender_local_code is null then
            halo_db_logger.write_log('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                     'SENDER_LOCAL_CODE is missing');
            return;
        else
            v_master_id := mpd_lookups.get_org_masterid_from_sourceid(v_sender_local_code);
            if v_master_id > 0 then
                --LOG_DEBUG ('IMPORT_ORGANISATION', 'Found existing Organisation (Master ID=' || to_char(v_master_id) || ') for Other operation (having HALO_CODE=' || v_halo_code || ')');
                halo_db_logger.write_log('ORG',
                                         'HALO',
                                         'ORGANISATION',
                                         'GOM_ORG_DATA_INSERT_CALL',
                                         4,
                                         'Found existing Organisation (Master ID='
                                         || to_char(v_master_id)
                                         || ') for SENDER_LOCAL_CODE='
                                         || v_sender_local_code
                                         || ')');

                if upper(c_rec.isactive) = 'Y' then
                    v_operation_type := 2; --UPDATE
                else
                    v_operation_type := 5; --NULLIFY
                end if;

            else
                v_operation_type := 1; --INSERT
            end if;

        end if;
        -- For Update/Nullify, find existing Master ID
        -- For Create, check anyway for existing Master ID
        --WHEN MPD_LOOKUPS.k_MPD_OPERATION_CREATE THEN
        case
            when v_operation_type = 1 then
                gom_create_new_record(
                    p_wf_coreprocess => 2,
                    p_title          => c_rec.organisation_name,
                    p_orgentity_id   => v_root_org_id,
                    p_wf_id          => l_imp_wf_id,
                    p_description    => c_rec.organisation_name,
                    p_new_record     => v_master_id,
                    p_source_id      => v_sender_local_code,
                    p_source_notes   => c_rec.comment_org,
                    p_type           => v_org_type_id
                );

                v_revision := 1;
                halo_db_logger.write_log('ORG',
                                         'HALO',
                                         'ORGANISATION',
                                         'GOM_ORG_DATA_INSERT_CALL',
                                         4,
                                         'Org insert: created Initial Revision Master_ID='
                                         || to_char(v_master_id)
                                         || ', Revision='
                                         || to_char(v_revision)
                                         || ' for Insert of Organisation (having specified SENDER_LOCAL_CODE='
                                         || to_char(v_sender_local_code)
                                         || ')');
            -- Always assign new HALO_CODE
                v_halo_code := 'ORG' || trim(to_char(v_master_id));
            -- For Update/Nullify, find existing Master ID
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
                    tgt.orgentities_postal,
                    tgt.orgentities_country,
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
                ) values ( v_master_id,
                           v_revision,
                           v_parent_org_id,
                           1,
                           v_org_type_id,
                           c_rec.routing_id,
                           1,
                           c_rec.organisation_name,
                           c_rec.department,
                           c_rec.title,
                           c_rec.givenname,
                           c_rec.middlename,
                           c_rec.familyname,
                           c_rec.streetaddress,
                           c_rec.city,
                           c_rec.state,
                           c_rec.postcode,
                           v_countrycode,
                           c_rec.tel,
                           c_rec.telextension,
                           c_rec.telcountrycode,
                           c_rec.fax,
                           c_rec.faxextension,
                           c_rec.faxcountrycode,
                           c_rec.emailaddress,
                           c_rec.comment_org,
                           v_created_date,
                           v_created_date,
                           v_sender_local_code );

                update gom_orgentities tgt
                set
                    tgt.current_revision = 0
                where
                        tgt.orgentities_id = v_master_id
                    and tgt.revision < v_revision
                    and tgt.current_revision = 1;

            when v_operation_type in ( 2, 5 ) then -- Update
                if ( v_operation_type = 2 ) then
                -- Update the Master
                    v_revision := master.create_new_revision(
                        p_master_id   => v_master_id,
                        p_deactivated => null,
                        p_product_id  => null,
                        p_source_key  => v_sender_local_code
                    );

                    halo_db_logger.write_log('ORG',
                                             'HALO',
                                             'ORGANISATION',
                                             'GOM_ORG_DATA_INSERT_CALL',
                                             4,
                                             'Org insert: created new Revision='
                                             || to_char(v_revision)
                                             || ' for Update of Organisation (having specified SENDER_LOCAL_CODE='
                                             || to_char(c_rec.sender_local_code)
                                             || ')');

                elsif ( v_operation_type = 5 ) then
                    v_revision := master.nullify_master(p_master_id => v_master_id);
                    halo_db_logger.write_log('ORG',
                                             'HALO',
                                             'ORGANISATION',
                                             'GOM_ORG_DATA_INSERT_CALL',
                                             4,
                                             'Org insert: nullified Master_ID='
                                             || to_char(v_master_id)
                                             || ' for Nullification of Organisation (having specified SENDER_LOCAL_CODE='
                                             || to_char(v_sender_local_code)
                                             || ')');

                end if;
            -- Insert Organisation record
        -- GOM_CREATE_NEW_RECORD already inserts it, so we should update this version
        --LOG_DEBUG('IMPORT_ORGANISATION', 'Inserting record in GOM_ORGENTITIES for Master_ID=' || v_master_id || ', Revision=' || v_revision);
                halo_db_logger.write_log('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                         'Inserting record in GOM_ORGENTITIES for Master_ID='
                                         || v_master_id
                                         || ', Revision='
                                         || v_revision);

                insert into gom_orgentities tgt (
                    tgt.orgentities_id,
                    tgt.revision,
                    tgt.parent_id,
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
                    tgt.orgentities_postal,
                    tgt.orgentities_country,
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
                ) values ( v_master_id,
                           v_revision,
                           v_parent_org_id,
                           v_org_type_id,
                           c_rec.routing_id,
                           1,
                           c_rec.organisation_name,
                           c_rec.department,
                           c_rec.title,
                           c_rec.givenname,
                           c_rec.middlename,
                           c_rec.familyname,
                           c_rec.streetaddress,
                           c_rec.city,
                           c_rec.state,
                           c_rec.postcode,
                           v_countrycode,
                           c_rec.tel,
                           c_rec.telextension,
                           c_rec.telcountrycode,
                           c_rec.fax,
                           c_rec.faxextension,
                           c_rec.faxcountrycode,
                           c_rec.emailaddress,
                           c_rec.comment_org,
                           v_created_date,
                           v_created_date,
                           v_sender_local_code );

                update gom_orgentities tgt
                set
                    tgt.current_revision = 0
                where
                        tgt.orgentities_id = v_master_id
                    and tgt.revision < v_revision
                    and tgt.current_revision = 1;

        end case;
        -- Update the MASTER_TITLE in GPM
        update gom_process_master tgt
        set
            tgt.master_title = c_rec.organisation_name
        where
                tgt.master_id = v_master_id
            and tgt.revision = v_revision;
        -- TO DO:  Update CURRENT_REVISION of prior records?
        -- TO DO:  Set org type to MAH (for Authorised) / Sponsor (for Investigational)
        -- Allow root to access this Org
        -- ORA-02291: integrity constraint (HALO.GOM_ORGENTITY_X_ORGENTITY_FK) violated - parent key not found
        -- ORA-06512: at \"HALO.MPD_IMPORT_JSON\", line 538
        /*
        IF FALSE THEN
        INSERT INTO GOM_ORGENTITY_X_ORGENTITY TGT
        (TGT.OXO_ID, TGT.OXO_ORGENTITY_ID, TGT.OXO_ORGENTITY_LINKED_ID, TGT.OXO_ORGENTITY_REVISION)
        VALUES
        (GOM_ORGENTITY_X_ORGENTITY_SEQ.nextVal, 1, v_master_id, v_revision);
        END IF;
        */
        -- Populate GOM_ORGENTITY_X_ORGENTITY with parent/child relationship with linked_id as child
        if v_parent_org_id is not null then
            begin
                select
                    revision
                into v_parent_org_rev
                from
                    gom_orgentities
                where
                        current_revision = 1
                    and orgentities_id = v_parent_org_id
                    and rownum = 1;

                insert into gom_orgentity_x_orgentity tgt (
                    tgt.oxo_id,
                    tgt.oxo_orgentity_id,
                    tgt.oxo_orgentity_linked_id,
                    tgt.oxo_orgentity_revision
                ) values ( gom_orgentity_x_orgentity_seq.nextval,
                           v_parent_org_id,
                           v_master_id,
                           v_parent_org_rev );

            exception
                when others then
                    halo_db_logger.write_log('ORG',
                                             'HALO',
                                             'ORGANISATION',
                                             'GOM_ORG_DATA_INSERT_CALL',
                                             4,
                                             'Inserting into GOM_ORGENTITY_X_ORGENTITY FOR parent_org_id  : '
                                             || v_parent_org_id
                                             || ', master_id:'
                                             || v_master_id
                                             || '. '
                                             || sqlerrm
                                             || chr(13)
                                             || chr(10)
                                             || dbms_utility.format_error_backtrace());

                    raise;
            end;
        end if;

        begin -- HLP-1962 Insert into GOM_MASTER_METADATA for OTHERID tag data
            if ( c_rec.otheridentifier is not null ) then
                halo_db_logger.write_log('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                         'OTHERIDENTIFIER DATA : ' || c_rec.otheridentifier);

                l_arrayobj := json_array_t(c_rec.otheridentifier);
                if ( l_arrayobj.get_size > 0 ) then
                    for indx in 0..l_arrayobj.get_size - 1 loop
                        l_element := l_arrayobj.get(indx);
                        l_object := treat(l_element as json_object_t);
                        l_key_list := l_object.get_keys;
                        if ( l_key_list.count > 0 ) then
                            for counter in 1..l_key_list.count loop
                                halo_db_logger.write_log('ORG',
                                                         'HALO',
                                                         'ORGANISATION',
                                                         'GOM_ORG_DATA_INSERT_CALL',
                                                         4,
                                                         'OTHERIDENTIFIER INSERT VALUES:'
                                                         || to_char(l_key_list(counter))
                                                         || '-'
                                                         || l_object.get_string(l_key_list(counter)));

                                keydata := to_char(l_key_list(counter));
                                valuedata := l_object.get_string(l_key_list(counter));
                                insert into gom_master_metadata (
                                    master_id,
                                    master_revision,
                                    dataelement_name,
                                    dataelement_value
                                ) values ( v_master_id,
                                           v_revision,
                                           keydata,
                                           valuedata );

                            end loop;
                        end if;

                    end loop;
                end if;

            end if;
        exception
            when others then
                v_errorstring := 'Inserting into GOM_MASTER_METADATA FOR other id, master ID: '
                                 || v_master_id
                                 || '. MASTER_REVISION:'
                                 || v_revision
                                 || '. '
                                 || sqlerrm
                                 || chr(13)
                                 || chr(10)
                                 || dbms_utility.format_error_backtrace();

                halo_db_logger.write_log('ORG',
                                         'HALO',
                                         'ORGANISATION',
                                         'GOM_ORG_DATA_INSERT_CALL',
                                         4,
                                         v_errorstring || dbms_utility.format_error_backtrace());

                raise;
        end;

    end loop;

    select
        json_object(
            'master_id' value v_master_id
        )
           -- 'status' VALUE CASE WHEN LENGTH(L_STATUS)>0 THEN 'FAIL' ELSE 'PASS' END,
            --  'error_message' VALUE l_status)
    into p_response
    from
        dual;

exception
    /*
    WHEN EX_BUSINESS_RULE_VIOLATION THEN
    -- Stop processing the message
    RAISE;
    */
    when others then
    -- Log Unexpected error
    -- Stop processing the message
        v_errorstring := sqlerrm
                         || chr(13)
                         || chr(10)
                         || dbms_utility.format_error_backtrace()
                         || 'Master_id'
                         || v_master_id;

        select
            json_object(
                'Master id' value v_master_id,
                'status' value 'FAIL',
                'error_message' value v_errorstring
            )
        into p_response
        from
            dual;

        halo_db_logger.write_log('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                 v_errorstring);
        raise;
end gom_org_data_insert_call;
/

