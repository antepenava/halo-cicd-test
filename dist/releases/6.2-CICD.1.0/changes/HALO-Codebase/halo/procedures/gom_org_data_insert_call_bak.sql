-- liquibase formatted sql
-- changeset HALO:1764246501361 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_org_data_insert_call_bak.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_org_data_insert_call_bak.sql:null:5d0a396c2b44db4c094f3566db6876bef7618b01:create

create or replace procedure halo.gom_org_data_insert_call_bak (
    p_json_text in clob,
    p_response  out clob
) is
/******************************************************************************************************************
File Name     : GOM_ORG_DATA_INSERT_MIG
Purpose       : To importOrganisation (Company) JSON data to HALO
Input         : JSON Format data
Change Log    : Praveen Gupta, 05-JUL-2022 Created
******************************************************************************************************************/
    v_master_id         gom_orgentities.orgentities_id%type;
    v_revision          gom_orgentities.revision%type;
    v_prev_revision     gom_orgentities.revision%type;
    v_parent_org_id     number;
    v_halo_code         gom_orgentities.e2b_identifier%type;
    v_org_type_id       gom_orgentities.orgentities_type%type;
    v_created_date      timestamp := current_timestamp;
    v_created_by        varchar2(60 char) := 'CURRENT_USER TO DO';
    v_nullified_date    timestamp;
    v_nullified_by      varchar2(60 char);
    v_operation_type    number;
    v_sender_local_code varchar2(60 char);
    l_wf_id             number;
    l_ext_wf_id         number;
    l_status            clob;
    v_errorstring       clob;
    v_orgentities_id    number;
begin
    select
        wf_id
    into l_wf_id
    from
        gom_wf
    where
        upper(wf_name) = 'IMPORTED COMPANIES';

    select
        wf_id
    into l_ext_wf_id
    from
        gom_wf
    where
        upper(wf_name) = 'ENTITIES (EXTERNAL)';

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
                        operation_type number path '$.OPERATION_TYPE',
                        halo_code varchar2 path '$.HALO_CODE',
                        halo_code_parent varchar2 path '$.HALO_CODE_PARENT',    -- Added
                        organisation_type varchar2 path '$.ORGANISATION_TYPE',   -- Supplied by dynamic name;  will decode to ID
                        routing_id varchar2 path '$.IDENTIFIER',          -- ROUTING_ID     
                        organisation_name varchar2 path '$.ORGANISATION',   -- ORGANISATION_NAME   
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
                        sender_local_code varchar2 path '$.SENDER_LOCAL_CODE',   -- SENDER_LOCAL_CODE
                        isactive varchar2 path '$.ISACTIVE',            -- ISACTIVE
                        isreportingdestination varchar2 path '$.ISREPORTINGDESTINATION',-- ISREPORTINGDESTINATION
                        otheridentifier varchar2 path '$.OTHERIDENTIFIER.OTHERID',       -- ISREPORTINGDESTINATION
                        workflowtype varchar2 path '$.WORKFLOWTYPE',-- ISREPORTINGDESTINATION
                        orgsource varchar2 path '$.SOURCE'
                    )
                )
            j
    ) loop
        halo_db_logger.write_log('ORG', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                 'Importing Org ' || c_rec.organisation_name);

        begin --START gom_process_master new record
            gom_create_new_record(
                p_parent_id      => null,
                p_wf_coreprocess => 2,
                p_org_dest_id    => null, --l_destination_master_id,   
                p_orgentity_id   => null,
                p_territory_id   => null,
                p_product_id     => null,
                p_title          => c_rec.organisation_name,
                p_master_url     => null,
                p_wf_id          => l_wf_id,
                p_description    => null,
                p_type           => 1,
                p_comments       => null,
                p_new_record     => v_master_id,
                p_schedule       => null,
                p_contents       => null,
                p_wf_task_id     => null,
                p_source_id      => c_rec.sender_local_code, --C_REC.ROUTING_ID,
                p_source_notes   => c_rec.comment_org
            );

        exception
            when others then
                l_status := 'master ID: '
                            || v_master_id
                            || '. '
                            || sqlerrm
                            || chr(13)
                            || chr(10)
                            || dbms_utility.format_error_backtrace();

                p_response := l_status;
                halo_db_logger.write_log('REST', 'HALO', 'ORGANISATION', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                         'Error while creating process master record for organisation.');
                return;
        end; --FINISH gom_process_master new record   
         -- Reset variables
         --v_parent_org_id       := MPD_LOOKUPS.GET_ORG_MASTER_ID (c_rec.HALO_CODE_PARENT);
        v_parent_org_id := v_orgentities_id;
        v_nullified_date := null;
        v_nullified_by := null;
        v_operation_type := c_rec.operation_type;
        v_org_type_id := mpd_lookups.get_org_type_id(
            p_org_type_name => c_rec.organisation_type,
            p_wf_id         => l_ext_wf_id
        );

        v_sender_local_code := c_rec.sender_local_code;         
        --v_operation_type := MPD_LOOKUPS.k_MPD_OPERATION_UPDATE;
        v_revision := 1;      
        -- Always assign new HALO_CODE
        v_halo_code := 'ORG' || trim(to_char(v_master_id));
        update gom_orgentities tgt
        set
            tgt.revision = v_revision,
            tgt.parent_id = v_parent_org_id,
            tgt.current_revision = 1,
            tgt.orgentities_type = v_org_type_id,
--            TGT.E2B_IDENTIFIER=C_REC.ROUTING_ID,
            --TGT.ORGENTITIES_NAME=C_REC.ORGANISATION_NAME,       
            tgt.orgentities_name = c_rec.title
                                   || ' '
                                   || c_rec.givenname
                                   || ' '
                                   || c_rec.middlename
                                   || ' '
                                   || c_rec.familyname,
            tgt.e2b_department = c_rec.department,
            tgt.e2b_title = c_rec.title,
            tgt.e2b_givenname = c_rec.givenname,
            tgt.e2b_middlename = c_rec.middlename,
            tgt.e2b_familyname = c_rec.familyname,
            tgt.orgentities_address = c_rec.streetaddress,
            tgt.orgentities_city = c_rec.city,
            tgt.e2b_state = c_rec.state,
            tgt.e2b_postcode = c_rec.postcode,
            tgt.e2b_countrycode = c_rec.countrycode,
            tgt.orgentities_phone = c_rec.tel,
            tgt.e2b_telextension = c_rec.telextension,
            tgt.e2b_telcountrycode = c_rec.telcountrycode,
            tgt.orgentities_fax = c_rec.fax,
            tgt.e2b_faxextension = c_rec.faxextension,
            tgt.e2b_faxcountrycode = c_rec.faxcountrycode,
            tgt.e2b_emailaddress = c_rec.emailaddress,
            tgt.comment_org = c_rec.comment_org,
            tgt.orgentities_createtime = v_created_date,
            tgt.orgentities_lastchanged = v_created_date,
            tgt.sender_local_code = c_rec.sender_local_code
        where
            tgt.orgentities_id = v_master_id;
         -- Populate GOM_ORGENTITY_X_ORGENTITY with parent/child relationship with linked_id as child
        if v_parent_org_id is not null then
            insert into gom_orgentity_x_orgentity tgt (
                tgt.oxo_id,
                tgt.oxo_orgentity_id,
                tgt.oxo_orgentity_linked_id,
                tgt.oxo_orgentity_revision
            ) values ( gom_orgentity_x_orgentity_seq.nextval,
                       v_parent_org_id,
                       v_master_id,
                       v_revision );

        end if;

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
    when others then
        v_errorstring := substr(sqlerrm, 1, 1000)
                         || 'Master_id'
                         || v_master_id;
        p_response := v_errorstring;
        l_status := v_errorstring;
        select
            json_object(
                'Master id' value v_master_id,
                'status' value 'FAIL',
                'error_message' value v_errorstring
            )
        into p_response
        from
            dual;

        halo_db_logger.write_log('ORG', 'HALO', 'AGREEMENT', 'GOM_ORG_DATA_INSERT_CALL', 4,
                                 l_status); 
      -- Stop processing the message
        raise;
end gom_org_data_insert_call_bak;
/

