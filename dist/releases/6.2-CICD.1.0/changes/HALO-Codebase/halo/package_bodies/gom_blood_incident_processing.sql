-- liquibase formatted sql
-- changeset HALO:1764324683603 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\gom_blood_incident_processing.sql
-- sqlcl_snapshot src/database/halo/package_bodies/gom_blood_incident_processing.sql:null:69f19d8efd7548fb329064a12843455dc735a82b:create

create or replace package body halo.gom_blood_incident_processing is
/******************************************************************************
   NAME:       GOM_BLOOD_INCIDENT_PROCESSING
   PURPOSE:    Import Haemovigilance Incidents
   AUTHOR:     Hitesh Bhojwani (initial author)

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2025-07-08  JD         HLP-13780 MHRA Bloods Backport
******************************************************************************/

    function get_codelist_id (
        p_ref_id       in number,
        p_decode_value in varchar2
    ) return number is  
/******************************************************************************************************************
File Name     : GOM_BLOOD_INCIDENT_PROCESSING.SQL
Purpose       : To get the codelist id from GOM_LV for the refrenced list
Input         : 
Change History
******************************************************************************************************************/
        v_code_value number;
    begin
        begin
          -- added upper function as part of cust - 342
            select
                lv_numval1
            into v_code_value
            from
                gom_lv
            where
                    lv_refid = p_ref_id
                and upper(lv_charval1) = upper(p_decode_value)
            order by
                lv_numval1 asc;

        exception
            when no_data_found then
                v_code_value := null;
            when others then
                raise;
        end;

        return v_code_value;
    exception
        when no_data_found then
            v_code_value := null;
        when others then
            v_code_value := null;
    end get_codelist_id;

    function split_n_get_comma_sep_codelist (
        p_ref_id        in number,
        p_source_string in varchar2,
        p_delimiter     in varchar2 default ','
    ) return varchar2 is   
/******************************************************************************************************************
File Name     : GOM_BLOOD_INCIDENT_PROCESSING.SQL
Purpose       : To get the comma seprated codelist 
Input         : 
Change History
******************************************************************************************************************/
        v_result     varchar2(2000);
        v_com_sep_id varchar2(2000) := null;
        v_counter    number := 0;
    begin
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
                        lv_refid = p_ref_id
                    and upper(lv_charval1) in (
                        select
                            upper(trim(regexp_substr(p_source_string, '[^'
                                                                      || p_delimiter
                                                                      || ']+', 1, level)))
                        from
                            dual
                        connect by
                            regexp_substr(p_source_string, '[^'
                                                           || p_delimiter
                                                           || ']+', 1, level) is not null
                    )
            ) loop
                if ( v_counter = 0 ) then
                    v_com_sep_id := rec.id;
                    dbms_output.put_line('V_COM_SEP_ID 1-' || v_com_sep_id);
                else
                    v_com_sep_id := v_com_sep_id
                                    || ':'
                                    || rec.id;
                    dbms_output.put_line('V_COM_SEP_ID 2-' || v_com_sep_id);
                end if;

                v_counter := v_counter + 1;
            end loop;

            v_result := v_com_sep_id;
        else
            v_result := null;
        end if;

        dbms_output.put_line('v_result 2-' || v_result);
        return v_result;
    end split_n_get_comma_sep_codelist;

    procedure gom_incident_import_log_proc (
                                        --p_batch_id NUMBER,
        p_incident_number varchar2,
        p_is_migrated     number,
        p_master_id       number,
        p_master_type     number,
        p_import_status   varchar2,
        p_error_message   clob,
        p_revision        number,
        p_doc_json        clob,
        p_incident_json   clob
    ) is
/******************************************************************************************************************
File Name     : GOM_BLOOD_INCIDENT_PROCESSING.SQL
Purpose       : This procedure is for the logging purpose
Input         : 
Change History
******************************************************************************************************************/
        v_count number;
        pragma autonomous_transaction;
    begin
        select
            count(*)
        into v_count
        from
            gom_incident_import_log
        where
                incident_number = p_incident_number
            and master_id = p_master_id
            and master_type = p_master_type;

        if v_count = 0 then
            insert into gom_incident_import_log (
                incident_number,
                is_migrated,
                master_id,
                master_type,
                revision,
                doc_json,
                import_status,
                error_message,
                import_date,
                incident_json
            ) values ( p_incident_number,
                       p_is_migrated,
                       p_master_id,
                       p_master_type,
                       p_revision,
                       p_doc_json,
                       p_import_status,
                       p_error_message,
                       sysdate,
                       p_incident_json );

        else
            update gom_incident_import_log
            set
                import_status = p_import_status,
                error_message = p_error_message,
                doc_json = p_doc_json,
                incident_json = p_incident_json,
                is_migrated = p_is_migrated
            where
                    incident_number = p_incident_number
                and master_id = p_master_id
                and master_type = p_master_type;

        end if;

        commit;
    end gom_incident_import_log_proc;

--------------------------------------------------------- FOR ATTACHMENT RECORD-----------------------------------------------------------------------------        

    procedure gom_insert_blood_incident_data_attachment (
        p_json_text          in clob,
        p_is_migrated        in number,
        p_master_id_existing in number,
        p_incident_number    in varchar2
    ) is
/******************************************************************************************************************
File Name      : GOM_BLOOD_INCIDENT_PROCESSING.SQL
Purpose        : To insert Attachments into HALO 
Input          : p_json_text :- Input JSON
                 p_master_id_existing :- Master_id of the case created in HALO
                 p_incident_number :- Incident Number
Output         :
Change History : Created by Vartika Gupta - 19 Feb,24 
******************************************************************************************************************/
        v_json_text                clob;
        v_incident_number          varchar2(50);
        v_attachmenttype           varchar2(100);
        v_wf_id_footnote           number;
        v_wf_task_id_footnote      number;
        v_countattachment_footnote number := 0;
        v_master_id_footnotes      number;
        v_master_id_existing       number;
        v_case_master_id           number;
        v_status                   varchar2(2000);
        v_id                       number;
        v_countattachment          number;
        v_master_type              number := 0;
        v_doc_json                 clob := null;
        v_hasfile                  varchar2(10) := 0;
        v_attachment_id            varchar2(100);
        v_attachment_url           clob := null;
        v_object_store_ref_key     varchar2(500);
        v_is_migrated              number := 0;
        v_footnote_type            number := 0;
        v_wf_coreprocess           number := 0;
        l_blob                     blob;
        v_comments                 clob := null;

       --Creating Attachment record
    begin
        halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 1,
                                 'Start procedure GOM_INSERT_BLOOD_INCIDENT_DATA_ATTACHMENT ' || p_master_id_existing);

        v_json_text := p_json_text;
        v_master_id_existing := p_master_id_existing;
        v_incident_number := p_incident_number;
        v_is_migrated := p_is_migrated;
        for case_rec_attach in (
            select
                *
            from
                json_table ( to_clob(v_json_text), '$."attachments"[*]'
                    columns (
                        attachmenttype varchar2 path '$.attachmenttype',
                        id varchar2 path '$.id',
                        name varchar2 path '$.name',
                        title varchar2 path '$.title',
                        description varchar2 path '$.description',
                        comments clob path '$.comments',
                        userfirstname varchar2 path '$.userFirstName',
                        userlastname varchar2 path '$.userLastName',
                        useremailaddress varchar2 path '$.userEmailAddress',
                        createdat varchar2 path '$.createdAt',
                        hasfile varchar2 path '$.hasFile',
                        azurefilename varchar2 path '$.azureFileName',
                        azurefilepath varchar2 path '$.azureFilePath',
                        attachmentgeturl varchar2 path '$.attachmentgeturl'
                    )
                )
        ) loop
            v_attachmenttype := case_rec_attach.attachmenttype;
            v_hasfile := case_rec_attach.hasfile;

                --When attachmement is of footnotes
            if v_attachmenttype is null
               or upper(v_attachmenttype) = 'FOOTNOTE' then
                begin
                    begin
                        select
                            wf_id,
                            wf_coreprocess
                        into
                            v_wf_id_footnote,
                            v_wf_coreprocess
                        from
                            gom_wf
                        where
                            wf_name = 'Footnote';

                    exception
                        when others then
                            v_wf_id_footnote := null;
                    end;

                        --Selecting WF_TASK_ID
                    begin
                        select
                            wf_task_id
                        into v_wf_task_id_footnote
                        from
                            gom_wf_tasks
                        where
                                wf_id = v_wf_id_footnote
                            and wf_task_name = 'Receive Footnote';---need to confirm
                    exception
                        when others then
                            v_wf_id_footnote := null;
                    end;

                    select
                        count(*)
                    into v_countattachment_footnote
                    from
                             gom_incident_attachment_log gat
                        join gom_process_master gpm on gat.master_id = gpm.master_id
                    where
                            upper(attachment_id) = upper(case_rec_attach.id)
                        --AND UPPER(filename) = UPPER(case_rec_attach.name) -- commented for cust 994 
                        and gpm.source_system_ref = v_incident_number
                        and gpm.master_deactivated = 0;

                    begin
                        select
                            lv_numval1
                        into v_footnote_type
                        from
                            gom_lv
                        where
                            upper(lv_charval1) = 'FOOTNOTE';

                    end;       

                       -- When footnote record does not exist else ignore if already exists
                    if v_countattachment_footnote = 0 then

                            --Create new record in GOM_PROCESS_MASTER
                        begin
                                --SELECT "GOM_PROCESS_MASTER_SEQ".NEXTVAL INTO v_master_id_footnotes FROM dual;

                            gom_create_new_record(
                                p_parent_id      => v_master_id_existing,
                                p_wf_coreprocess => v_wf_coreprocess, 
                                                         --p_title => 'Receive Footnote for '||v_incident_number, --case_rec_attach.description,--'Migrated Case: ' ||case_rec.file_ref_mdr,
                                p_title          =>
                                         case
                                             when case_rec_attach.description is null then
                                                 'No Description Provided'
                                             else
                                                 substr(case_rec_attach.description, 1, 255)
                                         end, -- Cust 957
                                p_wf_id          => v_wf_id_footnote,
                                p_description    =>
                                               case
                                                   when v_is_migrated <> 1 then
                                                       case_rec_attach.createdat
                                                   else
                                                       to_char(to_date(case_rec_attach.createdat, 'DD/MM/YYYY'), 'YYYY-MM-DD')
                                               end,
                                p_new_record     => v_master_id_footnotes,
                                p_type           => v_footnote_type,
                                p_contents       => case_rec_attach.comments, -- Cust 404
                                p_wf_task_id     => v_wf_task_id_footnote--update footnote task id
                                                         --p_revision => 1, 
                                                         --p_master_workflow_complete => 1
                            );

                            update gom_process_master
                            set
                                source_system_ref = v_incident_number
                            where
                                    master_id = v_master_id_footnotes
                                and revision = 1
                                and master_deactivated = 0;

                        exception
                            when others then
                                v_status := 'Error in creating new record in GOM_PROCESS_MASTER for incident_no- '
                                            || v_incident_number
                                            || 'and master_id- '
                                            || v_master_id_footnotes
                                            || 'error- '
                                            || sqlerrm;

                                halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                         v_status);
                                goto next_loop;
                        end;

                        v_case_master_id := v_master_id_footnotes;
                        v_master_type := 1;
                        begin
                            v_id := null;
                            l_blob :=
                                case
                                    when v_is_migrated = 1
                                         or case_rec_attach.attachmentgeturl is null then
                                        null
                                    else
                                        gom_download_url_object_blob(p_object_url => case_rec_attach.attachmentgeturl)
                                end;

                            gom_add_attachment(
                                p_master_id            => v_master_id_footnotes,
                                p_revision             => 1,
                                p_object_store_ref_key => null,-- v_s3folder || '/' || GET_UNIQUE_KEY (v_master_id) || '/' || case_rec.AZURE_FILE_NAME,
                                p_filename             => case_rec_attach.name,--case_rec_attach.AZURE_FILE_NAME,
                                               -----p_title => case_rec_attach.name,-- update as part of cust-342
                                p_title                =>
                                         case
                                             when v_is_migrated = 1 then
                                                 case_rec_attach.name
                                             else
                                                 case_rec_attach.title
                                         end, --case when v_is_migrated = 1 then 'Migrated Content title not provided' ELSE case_rec_attach.title   END, -- cust 1015
                                p_description          => case_rec_attach.description, -- case_rec_attach.id, -- update as part of cust-1235
                                p_author               => case_rec_attach.userfirstname
                                            || ' '
                                            || case_rec_attach.userlastname,
                                p_comments             => null, ----Cust404 changes
                                p_related_narrative    => '',
                                p_blob                 => l_blob,
                                p_id                   => v_id
                            );

                            begin  -- Added as a part of cust 1235                         
                                insert into gom_incident_attachment_log (
                                    incident_number,
                                    master_id,
                                    attachment_id,
                                    attachment_url,
                                    is_processed
                                ) values ( v_incident_number,
                                           v_master_id_footnotes,
                                           case_rec_attach.id,
                                           case_rec_attach.name,
                                           1 );

                            end;

                        exception
                            when others then
                                v_status := 'Error in creating new record in GOM_ATTACHMENT for incident_no- '
                                            || v_incident_number
                                            || 'and master_id- '
                                            || v_master_id_footnotes
                                            || 'error- '
                                            || sqlerrm;

                                halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                         v_status);
                                goto next_loop;
                        end; 

                        --Check if incoming incident is from REDANT 
                        if v_is_migrated = 0 then
                            --Check if atatchment has file or not
                            if upper(v_hasfile) = 'TRUE'
                            or v_hasfile is null then
                                begin
                                    v_attachment_id := case_rec_attach.id;
                                    select
                                        object_store_ref_key
                                    into v_object_store_ref_key
                                    from
                                        gom_attachment
                                    where
                                        master_id = v_master_id_footnotes;

                                    v_attachment_url := gom_s3_presigned_url(
                                        p_object       => v_object_store_ref_key,
                                        p_strip_quotes => 1,
                                        p_type         => 'POST'
                                    );

                                exception
                                    when others then
                                        v_status := 'Error in generating attachmentURLs for incident_no- '
                                                    || v_incident_number
                                                    || 'and master_id- '
                                                    || v_master_id_footnotes
                                                    || 'error- '
                                                    || sqlerrm;

                                        halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                                 v_status);
                                        goto next_loop;
                                end;

                            else
                                v_doc_json := null;
                            end if; 

                            --When incoming incident is from Migration
                        else
                            -- Create Doc JSON response for migration
                            null;
                        end if;

                    else
                        null;
                    end if;

                end; 

                --When attachment is of the Notification or Confirmation
            else
                select
                    count(*)
                into v_countattachment
                from
                         gom_incident_attachment_log gat
                    join gom_process_master gpm on gat.master_id = gpm.master_id
                where
                        upper(attachment_id) = upper(case_rec_attach.id)
                    and upper(to_char(attachment_url)) = upper(case_rec_attach.name)
                    and gpm.source_system_ref = v_incident_number
                    and gpm.master_deactivated = 0;

                v_case_master_id := v_master_id_existing;
                v_master_type := 0;

                    --When attachment of Notification and Confirmation does not exists
                if v_countattachment = 0 then
                    begin
                        v_id := null;
                        l_blob :=
                            case
                                when v_is_migrated = 1
                                     or case_rec_attach.attachmentgeturl is null then
                                    null
                                else
                                    gom_download_url_object_blob(p_object_url => case_rec_attach.attachmentgeturl)
                            end;

                        gom_add_attachment(
                            p_master_id            => v_case_master_id,
                            p_revision             => 1,
                            p_object_store_ref_key => null,-- v_s3folder || '/' || GET_UNIQUE_KEY (v_master_id) || '/' || case_rec.AZURE_FILE_NAME,
                            p_filename             => case_rec_attach.name,
                                               -----p_title => case_rec_attach.name,-- update as part of cust-342
                            p_title                =>
                                     case
                                         when v_is_migrated = 1 then
                                             case_rec_attach.name
                                         else
                                             case_rec_attach.title
                                     end,--case when v_is_migrated = 1 then 'Migrated Content title not provided' ELSE case_rec_attach.title   END, -- cust 1015
                            p_description          => case_rec_attach.description, -- case_rec_attach.id, -- update as part of cust-1235
                            p_author               => case_rec_attach.userfirstname
                                        || ' '
                                        || case_rec_attach.userlastname,
                            p_comments             => v_attachmenttype,--case_rec_attach.comments,-- cust 988
                            p_related_narrative    => case_rec_attach.azurefilepath,
                            p_blob                 => l_blob,
                            p_id                   => v_id
                        );

                        begin  -- Added as a part of cust 1235                         
                            insert into gom_incident_attachment_log (
                                incident_number,
                                master_id,
                                attachment_id,
                                attachment_url,
                                is_processed
                            ) values ( v_incident_number,
                                       v_case_master_id,
                                       case_rec_attach.id,
                                       case_rec_attach.name,
                                       1 );

                        end;

                    exception
                        when others then
                            v_status := 'l_blob is NULL: '
                                        ||
                                case
                                    when l_blob is null then
                                        'TRUE'
                                    else
                                        'FALSE'
                                end
                                        || 'Error in creating new record in GOM_ATTACHMENT for incident_no- '
                                        || v_incident_number
                                        || 'and master_id- '
                                        || v_case_master_id
                                        || 'error- '
                                        || sqlerrm;

                            halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                     v_status);
                            goto next_loop;
                    end;

                    if v_is_migrated = 0 then
                        if upper(v_hasfile) = 'TRUE'
                        or v_hasfile is null then
                            begin
                                v_attachment_id := case_rec_attach.id;
                                select
                                    object_store_ref_key
                                into v_object_store_ref_key
                                from
                                    gom_attachment
                                where
                                        master_id = v_case_master_id
                                    and description = case_rec_attach.id;

                                v_attachment_url := gom_s3_presigned_url(
                                    p_object       => v_object_store_ref_key,
                                    p_strip_quotes => 1,
                                    p_type         => 'POST'
                                );

                            exception
                                when others then
                                    v_status := 'Error in generating attachmentURLs for incident_no- '
                                                || v_incident_number
                                                || 'and master_id- '
                                                || v_master_id_footnotes
                                                || 'error- '
                                                || sqlerrm;

                                    halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                             v_status);
                                    goto next_loop;
                            end;

                        else
                                    -- Create Doc JSON response for migration
                            v_doc_json := null;
                        end if;

                    else
                        null;
                    end if;

                else
                    null;
                end if;

            end if;

            << next_loop >> if v_case_master_id is not null then
                gom_incident_import_log_proc(
                    p_incident_number => v_incident_number,
                    p_is_migrated     => v_is_migrated,
                    p_master_id       => v_case_master_id,
                    p_master_type     => v_master_type,
                    p_import_status   =>
                                     case
                                         when v_status is null then
                                             'PASS'
                                         else
                                             'FAIL'
                                     end,
                    p_error_message   => v_status,
                    p_revision        => 1,
                    p_doc_json        => null,
                    p_incident_json   => v_json_text
                );

--           IF v_attachment_id is not null then                                
--               INSERT INTO GOM_INCIDENT_ATTACHMENT_LOG (INCIDENT_NUMBER, MASTER_ID, ATTACHMENT_ID, ATTACHMENT_URL, IS_PROCESSED)
--                VALUES(v_incident_number,v_case_master_id, v_attachment_id, v_attachment_url,0);                              
--           END IF;
            end if;

--       Begin
--            INSERT INTO GOM_PROCESS_MASTER_LINKED_RECORDS
--            (MASTER_ID, REVISION, LINKED_MASTER_ID, LINK_TYPE_ID, REASON) 
--            VALUES 
--            (v_master_id_existing, 1, v_case_master_id, 2, 'Auto-linked as Footnote is received');
--       END;

            commit;
        end loop;

        halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                 'Successful execution of GOM_INSERT_BLOOD_INCIDENT_DATA_ATTACHMENT');
    exception
        when others then
            v_status := 'Error in creating Attachment record for incident_no- '
                        || v_incident_number
                        || 'and master_id- '
                        || v_case_master_id
                        || 'error- '
                        || sqlerrm;

            halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                     v_status);
    end gom_insert_blood_incident_data_attachment;

--------------------------------------------------------- FOR INCIDENT RECORD-----------------------------------------------------------------------------        
    procedure gom_insert_blood_incident_data (
        p_json_text       in clob,
        p_incident_number in varchar2
    ) is
/******************************************************************************************************************
File Name      : GOM_BLOOD_INCIDENT_PROCESSING.SQL
Purpose        : This procedure parses the input JSON to create and update Incident record in HALO
Input          : p_json_text :- Input JSON
Output         : p_incident_number :- Incident Number
Change History : Created by Vartika Gupta - 19 Feb,24 
******************************************************************************************************************/

        v_json_text                clob;
        v_incident_count           number := 0;
        v_cnf_submitted            date;
        v_status                   varchar2(2000);
        v_reporttype               varchar2(50);
        v_master_id                number;
        v_wf_id                    number;
        v_wf_task_id               number;
        v_submittedcnf             date;
        v_incident_number          varchar2(50);
        v_id                       number;
        v_attachmenttype           varchar2(100);
        v_master_id_footnotes      number;
        v_case_master_id           number;
        v_master_id_existing       number;
        v_countattachment          number := 0;
        v_countattachment_footnote number := 0;
        v_wf_id_footnote           number;
        v_wf_task_id_footnote      number;
        v_new_record               number;
        v_reportedlocally          number := null;
        v_bereported               number := null;
        v_componenttransfused      number := null;
        v_eventconfirmed           number := null;
        v_excluded                 number := null;
        v_deviation                number;
        v_imputabilityntf          number;
        v_component                varchar2(4000);
        v_component_codelist       varchar2(4000);
        v_specification            number;
        v_sex                      number;
        v_reactiontypentf          number;
        v_reactionconfirmed        number;
        v_reactiontypecnf          number := null;
        v_component_cnf            varchar2(4000);
        v_component_codelist_cnf   varchar2(4000);
        v_clinicaloutcome          number;
        v_imputabilitycnf          number;
        v_is_migrated              number(1) := 0;
        v_attachment               clob;
        v_doc_response             clob := null;
        v_count_conf               number := 0;
        v_referredtoinspectorate   number;
        v_eventinvolvingother      number;
        v_eventinvolvinghe         number;
        v_eventstoragesc           number;
        v_reportexcludedrsn        number;
        v_casestatus               varchar2(100);
        v_reactiontypechange       number;
        v_notification_report      number;
        v_confirmation_report      number;
        v_othercheck               number(1) := 0;
        v_con_othercheck           number(1) := 0;
        v_org_master_id            number := 0;
        v_linkedest_master_id      number := 0;
        v_further_details          clob;
        v_reactiontypentfnull      number;
        v_component_codelistother  number;
        v_wf_coreprocess           number := 0;
        --v_case_status VARCHAR2(4000);
    begin
        halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 1,
                                 'Start procedure GOM_INSERT_BLOOD_INCIDENT_DATA');
        v_incident_number := p_incident_number;
        v_json_text := p_json_text;

        --Selecting the reportType  
        begin
            select
                reporttype
            into v_reporttype
            from
                json_table ( v_json_text, '$' null on error
                    columns (
                        reporttype varchar2 path '$.reportType'
                    )
                );

        exception
            when others then
                v_status := 'Error in parsing the reportType from JSON'
                            || 'error- '
                            || sqlerrm;
                halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                         v_status);
        end;

        --Check if Incident is from Migration or Integration
        begin
            select
                is_migrated
            into v_is_migrated
            from
                json_table ( v_json_text, '$' null on error
                    columns (
                        is_migrated varchar2 path '$.is_migrated'
                    )
                );

            if v_is_migrated is not null then
                v_is_migrated := 1;
            else
                v_is_migrated := 0;
            end if;

        exception
            when others then
                v_is_migrated := 0;
        end;

        begin

            --When reportType in Event 
            if v_reporttype = 'sabreSAE'
            or v_reporttype = 'Event' then
                begin
                    for case_rec in (
                        select
                            *
                        from
                            json_table ( to_clob(v_json_text), '$."report"[*]'
                                columns (
                                    incident_no varchar2 path '$.hvrId',
                                    reportstatus varchar2 path '$.reportStatus',
                                    casestatus varchar2 path '$.caseStatus',
                                    reportexcluded varchar2 path '$.reportExcluded',
                                    regulatorstatus varchar2 path '$.regulatorStatus',
                                    reporterstatus varchar2 path '$.reporterStatus',
                                    submittedntf varchar2 path '$.submittedNtf',
                                    submittedcnf varchar2 path '$.submittedCnf',
                                    orgcode varchar2 path '$.orgCode',
                                    orgname varchar2 path '$.orgName',
                                    orgaddress varchar2 path '$.orgAddress',
                                    reporteridntf varchar2 path '$.reporterIdNtf',
                                    reporterphonentf varchar2 path '$.reporterPhoneNtf',
                                    reporternamentf varchar2 path '$.reporterNameNtf',
                                    reporteremailntf varchar2 path '$.reporterEmailNtf',
                                    reporterpositionntf varchar2 path '$.reporterPositionNtf',
                                    reporteridcnf varchar2 path '$.reporterIdCnf',
                                    reporternamecnf varchar2 path '$.reporterNameCnf',
                                    reporteremailcnf varchar2 path '$.reporterEmailCnf',
                                    reporterphonecnf varchar2 path '$.reporterPhoneCnf',
                                    reporterpositioncnf varchar2 path '$.reporterPositionCnf',
                                    localreferencenumber varchar2 path '$.localReferenceNumber',
                                    hospitalconsultant varchar2 path '$.hospitalConsultant',
                                    incidentlocation varchar2 path '$.incidentLocation',
                                    linkedestablishment varchar2 path '$.linkedEstablishment',
                                    incidenttype varchar2 path '$.incidentType',
                                    reportedlocally varchar2 path '$.reportedLocally',
                                    bereported varchar2 path '$.beReported',
                                    bename varchar2 path '$.beName',
                                    beconsultant varchar2 path '$.beConsultant',
                                    eventdatentf varchar2 path '$.eventDateNtf',
                                    deviation varchar2 path '$.deviation',
                                    deviationother varchar2 path '$.deviationOther',
                                    specification varchar2 path '$.specification',
                                    specificationother varchar2 path '$.specificationOther',
                                    component format json path '$.component',
                                    component_mig varchar2 path '$.component_mig',--REmoved FORMAT JSON for migration -- Added as part of CUST - 414
                                    componenttransfused varchar2 path '$.componentTransfused',
                                    furtherdetails clob path '$.furtherDetails',
                                    dob varchar2 path '$.dob',
                                    age varchar2 path '$.age',
                                    sex varchar2 path '$.sex',
                                    eventconfirmeddate varchar2 path '$.eventConfirmedDate',
                                    eventdatecnf varchar2 path '$.eventDateCnf',
                                    eventconfirmed varchar2 path '$.eventConfirmed',
                                    rootcauseanalysis clob path '$.rootCauseAnalysis',
                                    correctivemeasures clob path '$.correctiveMeasures',
                                    reviewedbyntf varchar2 path '$.reviewedByNtf',
                                    reviewedonntf varchar2 path '$.reviewedOnNtf',
                                    reviewedbycnf varchar2 path '$.reviewedByCnf',
                                    reviewedoncnf varchar2 path '$.reviewedOnCnf',
                                    referredtoinspectorate varchar2 path '$.referredToInspectorate',
                                    reportexcludedrsn varchar2 path '$.reportExcludedRsn',
                                    reportexcludedother varchar2 path '$.reportExcludedOther',
                                    eventinvolvingother varchar2 path '$.eventInvolvingOther',--
                                    eventinvolvinghe varchar2 path '$.eventInvolvingHE',--
                                    eventstoragesc varchar2 path '$.eventStorageSC',--
                                    mhracomments varchar2 path '$.mhraComments',
                                    shotstatus varchar2 path '$.shotStatus',
                                    hvrdatetimestamp varchar2 path '$.hvrDateTimeStamp'
                                )
                            )
                    ) loop

                        ---convert input 'YesNo' fields into 1 nad 0 using decode
                        begin
                            select
                                decode(case_rec.reportedlocally, 'Yes', 1, 'No', 0)
                            into v_reportedlocally
                            from
                                dual;

                            select
                                decode(case_rec.bereported, 'Yes', 1, 'No', 0)
                            into v_bereported
                            from
                                dual;

                            select
                                decode(case_rec.componenttransfused, 'Yes', 1, 'No', 0,
                                       null, 3)
                            into v_componenttransfused
                            from
                                dual;-- value 3 added as a part of Cust -393 
                            select
                                decode(case_rec.eventconfirmed, 'Yes', 1, 'No', 0)
                            into v_eventconfirmed
                            from
                                dual;

                            select
                                decode(case_rec.reportexcluded, 'Yes', 1, 'No', 0)
                            into v_excluded
                            from
                                dual;

                            select
                                decode(case_rec.referredtoinspectorate, 'Yes', 1, 'No', 0)
                            into v_referredtoinspectorate
                            from
                                dual;

                        exception
                            when others then
                                null;
                        end;

                        --Convert Codelist ID for fields
                        begin
                            select
                                get_codelist_id(104203, case_rec.deviation)
                            into v_deviation
                            from
                                dual;
                            --SELECT GET_CODELIST_ID(104202,case_rec.incidentLocation)INTO v_incidentLocation FROM dual;
                            select
                                get_codelist_id(104204, case_rec.specification)
                            into v_specification
                            from
                                dual;

                            select
                                get_codelist_id(511, case_rec.sex)
                            into v_sex
                            from
                                dual;

                            select
                                get_codelist_id(104206, case_rec.eventinvolvingother)
                            into v_eventinvolvingother
                            from
                                dual;

                            select
                                get_codelist_id(104208, case_rec.eventstoragesc)
                            into v_eventstoragesc
                            from
                                dual;

                            select
                                get_codelist_id(104207, case_rec.eventinvolvinghe)
                            into v_eventinvolvinghe
                            from
                                dual;

                            select
                                get_codelist_id(104201, case_rec.reportexcludedrsn)
                            into v_reportexcludedrsn
                            from
                                dual;

                        exception
                            when others then
                                null;
                        end;

                        begin
                            if v_is_migrated = 0 then
                                select
                                    trim(replace(
                                        rtrim(
                                            ltrim(case_rec.component, '["'),
                                            '"]'
                                        ),
                                        '","',
                                        ','
                                    ))
                                into v_component
                                from
                                    dual;

                            else
                                select
                                    trim(replace(
                                        rtrim(
                                            ltrim(case_rec.component_mig, '["'),
                                            '"]'
                                        ),
                                        '","',
                                        ','
                                    ))
                                into v_component
                                from
                                    dual;

                            end if;

                            select
                                split_n_get_comma_sep_codelist(104205, v_component, ',')
                            into v_component_codelist
                            from
                                dual;

                        end;

                        -- fetching master_id for Reporting organization(organization name)--
                        begin
                            v_org_master_id := mpd_lookups.get_org_masterid_from_sourceid(case_rec.orgcode);
                            if v_org_master_id is null then
                                begin
                                    select
                                        gm.master_id
                                    into v_org_master_id
                                    from
                                        gom_process_master gm
                                    where
                                        gm.master_wf_id in ( 2780 )
                                        and gm.current_revision = 1
                                        and nvl(gm.master_deactivated, 0) = 0
                                        and gm.master_type in (
                                            select
                                                type_id
                                            from
                                                view_master_types
                                            where
                                                    type = 'Haemovigilance Organization'
                                                and wf_id = 2780
                                        )
                                        and upper(master_title) = upper(case_rec.orgname);

                                exception
                                    when others then
                                        halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                                 'Invalid parent orgname.');
                                        v_org_master_id := case_rec.orgcode;
                                end;

                            end if;

                        exception
                            when others then
                                halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                         'Invalid orgcode.');
                                v_org_master_id := case_rec.orgcode;
                        end;



                        --Selecting WF_ID for WF-SAE processing 
                        begin
                            begin
                                select
                                    wf_id,
                                    wf_coreprocess
                                into
                                    v_wf_id,
                                    v_wf_coreprocess
                                from
                                    gom_wf
                                where
                                    wf_name = 'SAE processing';

                            exception
                                when others then
                                    v_wf_id := null;
                                    v_wf_coreprocess := null;
                            end;

                           --Selecting WF_TASK_ID
                            v_casestatus := case_rec.casestatus;
                            begin
                                if
                                    case_rec.submittedcnf is null
                                    and v_is_migrated = 1
                                then
                                    select
                                        wf_task_id
                                    into v_wf_task_id
                                    from
                                        gom_wf_tasks
                                    where
                                            wf_id = v_wf_id
                                        and wf_task_name = 'Await confirmation report';

                                elsif upper(v_casestatus) = upper('CLOSED') then
                                    select
                                        wf_task_id
                                    into v_wf_task_id
                                    from
                                        gom_wf_tasks
                                    where
                                            wf_id = v_wf_id
                                        and wf_task_name = 'Close Report';---need to confirm
                                else
                                    select
                                        wf_task_id
                                    into v_wf_task_id
                                    from
                                        gom_wf_tasks
                                    where
                                            wf_id = v_wf_id
                                        and wf_task_name = 'Intake';

                                end if;
                            exception
                                when others then
                                    v_wf_task_id := null;
                            end;
                            ----CUST-168-----
                            begin
                                select
                                    lv_numval1
                                into v_notification_report
                                from
                                    gom_lv
                                where
                                        lv_refid = 10
                                    and lv_numval2 = v_wf_id
                                    and upper(lv_charval1) = 'NOTIFICATION REPORT';

                                select
                                    lv_numval1
                                into v_confirmation_report
                                from
                                    gom_lv
                                where
                                        lv_refid = 10
                                    and lv_numval2 = v_wf_id
                                    and upper(lv_charval1) = 'CONFIRMATION REPORT';

                            exception
                                when others then
                                    v_notification_report := null;
                                    v_confirmation_report := null;
                            end;

                        end;
                        -- Check if coponents not present in halo list than value should add on furtherdetails section--
                        begin
                            select distinct
                                1
                            into v_othercheck
                            from
                                (
                                    select
                                        upper(trim(regexp_substr(v_component, '[^'
                                                                              || ','
                                                                              || ']+', 1, level))) as val
                                    from
                                        dual
                                    connect by
                                        regexp_substr(v_component, '[^'
                                                                   || ','
                                                                   || ']+', 1, level) is not null
                                )
                            where
                                val not in (
                                    select
                                        upper(lv_charval1)
                                    from
                                        gom_lv
                                    where
                                        lv_refid = 104205
                                );

                        exception
                            when others then
                                null;
                        end;

                        -- Requirement change by Assad (Add value in further details field if value not present in halo list) 
                        begin
                            select
                                case
                                    when v_othercheck = 1
                                         and v_componenttransfused = 3 then
                                        case_rec.furtherdetails
                                        || chr(13)
                                        || chr(13)
                                        || 'Implicated Components :'
                                        || coalesce(v_component, 'NULL')
                                        || chr(13)
                                        || chr(13)
                                        || 'Blood Component Transfused : '
                                        || ' Unknown'
                                    when v_othercheck = 1          then
                                        case_rec.furtherdetails
                                        || chr(13)
                                        || chr(13)
                                        || 'Implicated Components :'
                                        || coalesce(v_component, 'NULL')
                                    when v_componenttransfused = 3 then
                                        case_rec.furtherdetails
                                        || chr(13)
                                        || chr(13)
                                        || 'Blood Component Transfused : '
                                        || ' Unknown'
                                    else
                                        case_rec.furtherdetails
                                end
                            into v_further_details
                            from
                                dual;

                        exception
                            when others then
                                v_further_details := case_rec.furtherdetails;
                        end;

                        begin
                            select
                                lv_numval1
                            into v_component_codelistother
                            from
                                gom_lv
                            where
                                    lv_refid = 104205
                                and lv_charval1 = 'Other';

                        end;
                        select
                            count(*)
                        into v_incident_count
                        from
                            gom_process_master
                        where
                                source_system_ref = case_rec.incident_no
                            and master_deactivated = 0
                            and master_wf_id = v_wf_id; -- TODO: add worflow id here.

                        --When case is not created for the incoming Incident No
                        if v_incident_count = 0 then
                            begin
                                --SELECT "GOM_PROCESS_MASTER_SEQ".NEXTVAL INTO v_master_id FROM dual;

                                gom_create_new_record(
                                    p_parent_id      => null,
                                    p_wf_coreprocess => v_wf_coreprocess,
                                    p_title          =>
                                             case
                                                 when v_is_migrated = 1 then
                                                     'Migrated Incident ' || case_rec.incident_no
                                                 else
                                                     case_rec.incident_no
                                             end,--'Migrated Case: ' ||case_rec.file_ref_mdr,
                                    p_wf_id          => v_wf_id,
                                    p_description    => null,
                                    p_type           => v_notification_report,
                                    p_new_record     => v_master_id,
                                    p_wf_task_id     => v_wf_task_id,
                                    p_source_id      => case_rec.incident_no,
                                    p_source_notes   => case_rec.mhracomments
                                                         -- p_revision => 1,
                                                          --p_master_workflow_complete => 1,
                                );
                                -- commented as this is not required all below fields are taken care in the above procedure
                                /*UPDATE gom_process_master SET source_system_ref = case_rec.incident_no, master_notes = case_rec.mhraComments
                                WHERE master_id = v_master_id AND revision = 1
                                AND master_deactivated= 0;*/
                            exception
                                when others then
                                    v_status := 'Error in creating new record in GOM_PROCESS_MASTER for incident_no- '
                                                || case_rec.incident_no
                                                || 'and master_id- '
                                                || v_master_id
                                                || 'error- '
                                                || sqlerrm;

                                    halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                             v_status);
                                    goto next_loop;
                            end;

                            v_case_master_id := v_master_id;

                            --Insert record in gom_process_child 
                            begin
                                gom_create_child_record(
                                    p_child_id          => v_master_id,
                                    p_page_id           => 5040,
                                    p_child_revision    => 1,
                                    p_child_num_7       => v_excluded,
                                    p_child_char255_12  => case_rec.regulatorstatus,
                                    p_child_char255_13  => case_rec.reporterstatus,
                                    p_child_date_1      => to_date(case_rec.submittedntf, 'YYYY-MM-DD'),
                                    p_child_date_2      => to_date(case_rec.submittedcnf, 'YYYY-MM-DD'),
                                    p_child_num_2       => v_org_master_id,
                                    p_child_char255_1   => case_rec.reporternamentf,
                                    p_child_char255_2   => case_rec.reporterphonentf,
                                    p_child_char255_3   => case_rec.reporteremailntf,
                                    p_child_char255_4   => case_rec.reporterpositionntf,
                                    p_child_char255_27  => case_rec.reporteridntf,
                                    p_child_char255_28  => case_rec.reporteridcnf,
                                    p_child_char255_17  => case_rec.reporternamecnf,
                                    p_child_char255_19  => case_rec.reporterphonecnf,
                                    p_child_char255_18  => case_rec.reporteremailcnf,
                                    p_child_char255_20  => case_rec.reporterpositioncnf,
                                    p_child_char4000_1  => case_rec.localreferencenumber,
                                    p_child_char255_5   => case_rec.hospitalconsultant,
                                    p_child_char255_25  => case_rec.incidentlocation,
                                                            --p_child_num_3 => V_LINKEDEST_MASTER_ID, 
                                    p_child_char255_26  => case_rec.linkedestablishment,
                                                            -- case_rec.incidentType, 
                                    p_child_num_4       => v_reportedlocally,
                                    p_child_num_5       => v_bereported,
                                    p_child_char255_7   => case_rec.beconsultant,
                                    p_child_char255_6   => case_rec.bename,
                                    p_child_date_5      => to_date(case_rec.eventdatentf, 'YYYY-MM-DD'),
                                    p_child_num_16      => v_deviation, --select lv_charval1 a, LV_NUMVAL1 b from gom_lv where lv_refid = 104203 ORDER BY LV_SORTORDER, UPPER(LV_CHARVAL1);
                                    p_child_char255_16  => case_rec.deviationother,
                                    p_child_num_17      => v_specification,
                                    p_child_char4000_2  => case_rec.specificationother,
                                    p_child_char4000_3  =>
                                                        case
                                                            when v_othercheck = 1
                                                                 and v_is_migrated = 1 then
                                                                v_component_codelist
                                                                || ':'
                                                                || v_component_codelistother
                                                            else
                                                                v_component_codelist
                                                        end,--select lv_charval1 a, LV_NUMVAL1 b from gom_lv where lv_refid = 104205 and LV_NUMVAL2 = 1 ORDER BY LV_SORTORDER, UPPER(LV_CHARVAL1);
                                    p_child_num_21      => v_componenttransfused,
                                    p_child_clob        =>
                                                  case
                                                      when v_is_migrated = 1 then
                                                          v_further_details
                                                      else
                                                          to_clob(case_rec.furtherdetails)
                                                  end,
                                    p_child_date_6      => to_date(case_rec.dob, 'YYYY-MM-DD'),
                                    p_child_num_18      => case_rec.age,
                                    p_child_num_19      => v_sex,
                                    p_child_date_7      => to_date(case_rec.eventconfirmeddate, 'YYYY-MM-DD'),
                                    p_child_date_8      => to_date(case_rec.eventdatecnf, 'YYYY-MM-DD'),
                                    p_child_num_20      => v_eventconfirmed,
                                    p_child_clob_1      => case_rec.rootcauseanalysis,
                                    p_child_clob_2      => case_rec.correctivemeasures,
                                    p_child_num_8       => v_referredtoinspectorate,
                                    p_child_num_9       => v_reportexcludedrsn,
                                    p_child_num_10      => v_eventinvolvingother,
                                    p_child_num_11      => v_eventinvolvinghe,
                                    p_child_num_12      => v_eventstoragesc,
                                    p_child_char255_8   => case_rec.reviewedbyntf,
                                    p_child_date_3      => to_date(case_rec.reviewedonntf, 'YYYY-MM-DD'),
                                    p_child_char255_9   => case_rec.reviewedbycnf,
                                    p_child_date_4      => to_date(case_rec.reviewedoncnf, 'YYYY-MM-DD'),
                                    p_child_char255_11  => case_rec.reportexcludedother,
                                    p_child_char255_14  => case_rec.shotstatus,
                                    p_child_timestamp_1 => to_timestamp(case_rec.hvrdatetimestamp, 'YYYY-MM-DD"T"HH24:MI:SS.FF3"Z"')
                                );
                            exception
                                when others then
                                    v_status := 'Error in creating new record in GOM_PROCESS_CHILD for incident_no- '
                                                || case_rec.incident_no
                                                || 'and master_id- '
                                                || v_master_id
                                                || 'error- '
                                                || sqlerrm;

                                    halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                             v_status);
                                    goto next_loop;
                            end;

                        --When case already existing in HALO
                        else
                            begin
                                select
                                    master_id
                                into v_master_id_existing
                                from
                                    gom_process_master
                                where
                                        source_system_ref = case_rec.incident_no
                                    and master_deactivated = 0
                                    and current_revision = 1
                                    and master_wf_id = v_wf_id;

                            exception
                                when others then
                                    v_status := 'Could not find Master_id in GOM_PROCESS_MASTER for incident_no- '
                                                || case_rec.incident_no
                                                || 'and master_id- '
                                                || v_master_id
                                                || 'error- '
                                                || sqlerrm;

                                    halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                             v_status);
                            end;

                            v_case_master_id := v_master_id_existing;
                            begin
                                select
                                    child_date_2
                                into v_submittedcnf
                                from
                                    gom_process_child
                                where
                                        child_id = v_master_id_existing
                                    and child_revision = 1
                                    and page_id = 5040;

                            exception
                                when others then
                                    v_submittedcnf := null;
                            end; 

                            -- When previous report was not Confirmation and current report is confirmation only the update the confirmation data.
                            if
                                v_submittedcnf is null
                                and case_rec.submittedcnf is not null
                            then
                                update gom_process_master
                                set
                                    master_type = v_confirmation_report
                                where
                                        master_id = v_master_id_existing
                                    and current_revision = 1;

                                --Create Confirmation record in GOM_PROCESS_CHILD
                                select
                                    count(*)
                                into v_count_conf
                                from
                                    gom_process_child
                                where
                                        child_id = v_master_id_existing
                                    and child_revision = 1
                                    and page_id = 5040;

                                if v_count_conf > 0 then
                                    begin
                                        update gom_process_child
                                        set 
                                                                --child_num_7 = v_excluded,
                                            child_char255_12 = case_rec.regulatorstatus,
                                            child_char255_13 = case_rec.reporterstatus,
                                            child_date_1 = to_date(case_rec.submittedntf, 'YYYY-MM-DD'),
                                            child_date_2 = to_date(case_rec.submittedcnf, 'YYYY-MM-DD'),
                                            child_num_2 = v_org_master_id,
                                            child_char255_1 = case_rec.reporternamentf,
                                            child_char255_3 = case_rec.reporteremailntf,
                                            child_char255_4 = case_rec.reporterpositionntf,
                                            child_char255_27 = case_rec.reporteridntf,
                                            child_char255_28 = case_rec.reporteridcnf,
                                            child_char255_17 = case_rec.reporternamecnf,
                                            child_char255_19 = case_rec.reporterphonecnf,
                                            child_char255_18 = case_rec.reporteremailcnf,
                                            child_char255_20 = case_rec.reporterpositioncnf,
                                            child_char4000_1 = case_rec.localreferencenumber,
                                            child_char255_5 = case_rec.hospitalconsultant,
                                            child_char255_25 = case_rec.incidentlocation,
                                            child_char255_26 = case_rec.linkedestablishment,
                                            child_num_4 = v_reportedlocally,
                                            child_num_5 = v_bereported,
                                            child_char255_7 = case_rec.beconsultant,
                                            child_char255_6 = case_rec.bename,
                                            child_date_5 = to_date(case_rec.eventdatentf, 'YYYY-MM-DD'),
                                            child_num_16 = v_deviation,
                                            child_char255_16 = case_rec.deviationother,
                                            child_num_17 = v_specification,
                                            child_char4000_2 = case_rec.specificationother,
                                            child_char4000_3 =
                                                case
                                                    when v_othercheck = 1
                                                         and v_is_migrated = 1 then
                                                        v_component_codelist
                                                        || ':'
                                                        || v_component_codelistother
                                                    else
                                                        v_component_codelist
                                                end,
                                            child_num_21 = v_componenttransfused,
                                            child_clob =
                                                case
                                                    when v_is_migrated = 1 then
                                                        v_further_details
                                                    else
                                                        to_clob(case_rec.furtherdetails)
                                                end,
                                            child_date_6 = to_date(case_rec.dob, 'YYYY-MM-DD'),
                                            child_num_18 = case_rec.age,
                                            child_num_19 = v_sex,
                                            child_date_7 = to_date(case_rec.eventconfirmeddate, 'YYYY-MM-DD'),
                                            child_date_8 = to_date(case_rec.eventdatecnf, 'YYYY-MM-DD'),
                                            child_num_20 = v_eventconfirmed,
                                            child_clob_1 = case_rec.rootcauseanalysis,
                                            child_clob_2 = case_rec.correctivemeasures,
                                                            --Below commented fields is not send by VH so not required to update in confirmation for integration
                                                               -- child_num_8 = v_referredToInspectorate, 
                                                                --child_num_9 = v_reportExcludedRsn,
                                                                --child_num_10 = v_eventInvolvingOther, 
                                                                --child_num_11 = v_eventInvolvingHE, 
                                                                --child_num_12 = v_eventStorageSC, 
                                                                --child_char255_8 = case_rec.reviewedByNtf,
                                                                --child_date_3 = TO_DATE(case_rec.reviewedOnNtf, 'YYYY-MM-DD'),
                                                                --child_char255_9 = case_rec.reviewedByCnf,
                                                                --child_date_4 = TO_DATE(case_rec.reviewedOnCnf, 'YYYY-MM-DD'),
                                                                --child_char255_11 = case_rec.reportExcludedOther,
                                            child_char255_14 = case_rec.shotstatus,
                                            child_timestamp_1 = to_timestamp(case_rec.hvrdatetimestamp, 'YYYY-MM-DD"T"HH24:MI:SS.FF3"Z"'
                                            )
                                        where
                                                child_id = v_master_id_existing
                                            and child_current_revision = 1
                                            and page_id = 5040;

                                    exception
                                        when others then
                                            v_status := 'Error in creating new record in GOM_PROCESS_CHILD for incident_no- '
                                                        || case_rec.incident_no
                                                        || 'and master_id- '
                                                        || v_master_id_existing
                                                        || 'error- '
                                                        || sqlerrm;

                                            halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA'
                                            , 4,
                                                                     v_status);
                                            goto next_loop;
                                    end;
                                else
                                    v_status := 'No Notification record exist in GOM_PROCESS_CHILD for incident_no- '
                                                || case_rec.incident_no
                                                || 'and master_id- '
                                                || v_master_id_existing
                                                || 'error- '
                                                || sqlerrm;

                                    halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                             v_status);
                                    goto next_loop;
                                end if;

                            --When Confirmation Already exist in HALO for the case and hence there will be no action assuming it is for footnote 
                            else
                                null;
                            end if;

                        end if;

                    end loop;

                end;
-------------------------------------------------------- FOR REACTION RECORD-------------------------------------------------------------------------------------       
            --When reportType in Reaction 
            elsif v_reporttype = 'sabreSAR'
            or v_reporttype = 'Reaction' then
                begin
                    for case_rec in (
                        select
                            *
                        from
                            json_table ( to_clob(v_json_text), '$."report"[*]'
                                columns (
                                    incident_no varchar2 path '$.hvrId',
                                    reportstatus varchar2 path '$.reportStatus',
                                    casestatus varchar2 path '$.caseStatus',
                                    reportexcluded varchar2 path '$.reportExcluded',
                                    regulatorstatus varchar2 path '$.regulatorStatus',
                                    reporterstatus varchar2 path '$.reporterStatus',
                                    submittedntf varchar2 path '$.submittedNtf',
                                    submittedcnf varchar2 path '$.submittedCnf',
                                    orgcode varchar2 path '$.orgCode',
                                    orgname varchar2 path '$.orgName',
                                    orgaddress varchar2 path '$.orgAddress',
                                    reporteridntf varchar2 path '$.reporterIdNtf',
                                    reporternamentf varchar2 path '$.reporterNameNtf',
                                    reporterphonentf varchar2 path '$.reporterPhoneNtf',
                                    reporteremailntf varchar2 path '$.reporterEmailNtf',
                                    reporterpositionntf varchar2 path '$.reporterPositionNtf',
                                    reporteridcnf varchar2 path '$.reporterIdCnf',
                                    reporternamecnf varchar2 path '$.reporterNameCnf',
                                    reporterphonecnf varchar2 path '$.reporterPhoneCnf',
                                    reporteremailcnf varchar2 path '$.reporterEmailCnf',
                                    reporterpositioncnf varchar2 path '$.reporterPositionCnf',
                                    reactionconfirmeddate varchar2 path '$.reactionConfirmedDate',
                                    reactiondatecnf varchar2 path '$.reactionDateCnf',
                                    reactionconfirmed varchar2 path '$.reactionConfirmed',
                                    localreferencenumber varchar2 path '$.localReferenceNumber',
                                    hospitalconsultant varchar2 path '$.hospitalConsultant',
                                    incidentlocation varchar2 path '$.incidentLocation',
                                    linkedestablishment varchar2 path '$.linkedEstablishment',
                                    incidenttype varchar2 path '$.incidentType',
                                    reportedlocally varchar2 path '$.reportedLocally',
                                    bereported varchar2 path '$.beReported',
                                    bename varchar2 path '$.beName',
                                    beconsultant varchar2 path '$.beConsultant',
                                    --transfusionDateTime VARCHAR2 PATH '$.transfusionDateTime',-- for migration
                                    transfusiondate varchar2 path '$.transfusionDate',---- added for integration 
                                    transfusiontime varchar2 path '$.transfusionTime',---- added for integration 
                                    reactionstartdate varchar2 path '$.reactionStartDate',
                                    reactionenddate varchar2 path '$.reactionEndDate',
                                    reactiontypentf varchar2 path '$.reactionTypeNtf',
                                    reactiontypeotherntf varchar2 path '$.reactionTypeOtherNtf',
                                    imputabilityntf varchar2 path '$.imputabilityNtf',
                                    componentntf format json path '$.componentNtf',
                                    componentntf_mig varchar2 path '$.componentNtf_mig',-- Removed FORMAT JSON for migration  -- Added as part of CUST - 414
                                    componentotherntf varchar2 path '$.componentOtherNtf',
                                    furtherdetails clob path '$.furtherDetails',
                                    dob varchar2 path '$.dob',
                                    age varchar2 path '$.age',
                                    sex varchar2 path '$.sex',
                                    reactiontypechange varchar2 path '$.reactionTypeChange',
                                    reactiontypecnf varchar2 path '$.reactionTypeCnf',
                                    reactiontypeothercnf varchar2 path '$.reactionTypeOtherCnf',
                                    componentcnf format json path '$.componentCnf',
                                    componentcnf_mig varchar2 path '$.componentCnf_mig',-- Removed FORMAT JSON for migration  -- Added as part of CUST - 414
                                    componentothercnf varchar2 path '$.componentOtherCnf',
                                    clinicaloutcome varchar2 path '$.clinicalOutcome',
                                    imputabilitycnf varchar2 path '$.imputabilityCnf',
                                    report clob path '$.report',
                                    reviewedbyntf varchar2 path '$.reviewedByNtf',
                                    reviewedonntf varchar2 path '$.reviewedOnNtf',
                                    reviewedbycnf varchar2 path '$.reviewedByCnf',
                                    reviewedoncnf varchar2 path '$.reviewedOnCnf',
                                    referredtoinspectorate varchar2 path '$.referredToInspectorate',
                                    reportexcludedrsn varchar2 path '$.reportExcludedRsn',
                                    reportexcludedother varchar2 path '$.reportExcludedOther',
                                    eventinvolvingother varchar2 path '$.eventInvolvingOther',--
                                    eventinvolvinghe varchar2 path '$.eventInvolvingHE',--
                                    eventstoragesc varchar2 path '$.eventStorageSC',--
                                    mhracomments varchar2 path '$.mhraComments',
                                    shotstatus varchar2 path '$.shotStatus',
                                    hvrdatetimestamp varchar2 path '$.hvrDateTimeStamp'
                                )
                            )
                    ) loop
                        v_incident_number := case_rec.incident_no;

                        ---convert input 'YesNo' fields into 1 nad 0 using decode
                        begin
                            select
                                decode(case_rec.reportedlocally, 'Yes', 1, 'No', 0)
                            into v_reportedlocally
                            from
                                dual;

                            select
                                decode(case_rec.bereported, 'Yes', 1, 'No', 0)
                            into v_bereported
                            from
                                dual;

                            select
                                decode(case_rec.reportexcluded, 'Yes', 1, 'No', 0)
                            into v_excluded
                            from
                                dual;

                            select
                                decode(case_rec.reactionconfirmed, 'Yes', 1, 'No', 0)
                            into v_reactionconfirmed
                            from
                                dual;

                            select
                                decode(case_rec.referredtoinspectorate, 'Yes', 1, 'No', 0)
                            into v_referredtoinspectorate
                            from
                                dual;

                            select
                                decode(case_rec.reactiontypechange, 'Yes', 1, 'No', 0,
                                       null, 3)
                            into v_reactiontypechange
                            from
                                dual;-- value 3 added as a part of Cust -393 
                        exception
                            when others then
                                null;
                        end;

                        --Convert Codelist ID for fields
                        begin
                            select
                                get_codelist_id(104211, case_rec.imputabilityntf)
                            into v_imputabilityntf
                            from
                                dual;
                            --SELECT GET_CODELIST_ID(104202,case_rec.incidentLocation)INTO v_incidentLocation FROM dual;
                            select
                                get_codelist_id(104209, case_rec.reactiontypentf)
                            into v_reactiontypentf
                            from
                                dual;

                            select
                                get_codelist_id(511, case_rec.sex)
                            into v_sex
                            from
                                dual;

                            select
                                get_codelist_id(104209, case_rec.reactiontypecnf)
                            into v_reactiontypecnf
                            from
                                dual;

                            select
                                get_codelist_id(104210, case_rec.clinicaloutcome)
                            into v_clinicaloutcome
                            from
                                dual;

                            select
                                get_codelist_id(104211, case_rec.imputabilitycnf)
                            into v_imputabilitycnf
                            from
                                dual;

                            select
                                get_codelist_id(104206, case_rec.eventinvolvingother)
                            into v_eventinvolvingother
                            from
                                dual;

                            select
                                get_codelist_id(104208, case_rec.eventstoragesc)
                            into v_eventstoragesc
                            from
                                dual;

                            select
                                get_codelist_id(104207, case_rec.eventinvolvinghe)
                            into v_eventinvolvinghe
                            from
                                dual;

                            select
                                get_codelist_id(104201, case_rec.reportexcludedrsn)
                            into v_reportexcludedrsn
                            from
                                dual;

                        exception
                            when others then
                                null;
                        end;

                        --Convert Input JSON array field into comma seprated value
                        begin
                            if v_is_migrated = 0 then
                                select
                                    trim(replace(
                                        rtrim(
                                            ltrim(case_rec.componentntf, '["'),
                                            '"]'
                                        ),
                                        '","',
                                        ','
                                    ))
                                into v_component
                                from
                                    dual;

                                select
                                    trim(replace(
                                        rtrim(
                                            ltrim(case_rec.componentcnf, '["'),
                                            '"]'
                                        ),
                                        '","',
                                        ','
                                    ))
                                into v_component_cnf
                                from
                                    dual;

                            else
                                select
                                    trim(replace(
                                        rtrim(
                                            ltrim(case_rec.componentntf_mig, '["'),
                                            '"]'
                                        ),
                                        '","',
                                        ','
                                    ))
                                into v_component
                                from
                                    dual;

                                select
                                    trim(replace(
                                        rtrim(
                                            ltrim(case_rec.componentcnf_mig, '["'),
                                            '"]'
                                        ),
                                        '","',
                                        ','
                                    ))
                                into v_component_cnf
                                from
                                    dual;

                            end if;

                            select
                                split_n_get_comma_sep_codelist(104205, v_component, ',')
                            into v_component_codelist
                            from
                                dual;

                            select
                                split_n_get_comma_sep_codelist(104205, v_component_cnf, ',')
                            into v_component_codelist_cnf
                            from
                                dual;

                        end;

                        begin
                            v_org_master_id := mpd_lookups.get_org_masterid_from_sourceid(case_rec.orgcode);
                            if v_org_master_id is null then
                                begin
                                    select
                                        gm.master_id
                                    into v_org_master_id
                                    from
                                        gom_process_master gm
                                    where
                                        gm.master_wf_id in ( 2780 )
                                        and gm.current_revision = 1
                                        and nvl(gm.master_deactivated, 0) = 0
                                        and gm.master_type in (
                                            select
                                                type_id
                                            from
                                                view_master_types
                                            where
                                                    type = 'Haemovigilance Organization'
                                                and wf_id = 2780
                                        )
                                        and upper(master_title) = upper(case_rec.orgname);

                                exception
                                    when others then
                                        halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                                 'Invalid parent orgname.');
                                        v_org_master_id := case_rec.orgcode;
                                end;

                            end if;

                        exception
                            when others then
                                halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                         'Invalid orgcode.');
                                v_org_master_id := case_rec.orgcode;
                        end;


                        --Selecting WF_ID for WF-SAE processing 
                        begin
                            begin
                                select
                                    wf_id,
                                    wf_coreprocess
                                into
                                    v_wf_id,
                                    v_wf_coreprocess
                                from
                                    gom_wf
                                where
                                    wf_name = 'SAR processing';

                            exception
                                when others then
                                    v_wf_id := null;
                                    v_wf_coreprocess := null;
                            end;

                           --Selecting WF_TASK_ID
                            v_casestatus := case_rec.casestatus;
                            begin
                                if
                                    case_rec.submittedcnf is null
                                    and v_is_migrated = 1
                                then
                                    select
                                        wf_task_id
                                    into v_wf_task_id
                                    from
                                        gom_wf_tasks
                                    where
                                            wf_id = v_wf_id
                                        and wf_task_name = 'Await confirmation report'; -- CUST 1350
                                elsif upper(v_casestatus) = upper('CLOSED') then
                                    select
                                        wf_task_id
                                    into v_wf_task_id
                                    from
                                        gom_wf_tasks
                                    where
                                            wf_id = v_wf_id
                                        and wf_task_name = 'Close Report';---need to confirm
                                else
                                    select
                                        wf_task_id
                                    into v_wf_task_id
                                    from
                                        gom_wf_tasks
                                    where
                                            wf_id = v_wf_id
                                        and wf_task_name = 'Intake';

                                end if;
                            exception
                                when others then
                                    v_wf_task_id := null;
                            end;

                             ----CUST-168-----
                            begin
                                select
                                    lv_numval1
                                into v_notification_report
                                from
                                    gom_lv
                                where
                                        lv_refid = 10
                                    and lv_numval2 = v_wf_id
                                    and upper(lv_charval1) = 'NOTIFICATION REPORT';

                                select
                                    lv_numval1
                                into v_confirmation_report
                                from
                                    gom_lv
                                where
                                        lv_refid = 10
                                    and lv_numval2 = v_wf_id
                                    and upper(lv_charval1) = 'CONFIRMATION REPORT';

                            exception
                                when others then
                                    v_notification_report := null;
                                    v_confirmation_report := null;
                            end;

                        end;

                        begin
                            select distinct
                                1
                            into v_othercheck
                            from
                                (
                                    select
                                        upper(trim(regexp_substr(v_component, '[^'
                                                                              || ','
                                                                              || ']+', 1, level))) as val
                                    from
                                        dual
                                    connect by
                                        regexp_substr(v_component, '[^'
                                                                   || ','
                                                                   || ']+', 1, level) is not null
                                )
                            where
                                val not in (
                                    select
                                        upper(lv_charval1)
                                    from
                                        gom_lv
                                    where
                                        lv_refid = 104205
                                );

                        exception
                            when others then
                                null;
                        end;

                        begin
                            select distinct
                                1
                            into v_con_othercheck
                            from
                                (
                                    select
                                        upper(trim(regexp_substr(v_component_cnf, '[^'
                                                                                  || ','
                                                                                  || ']+', 1, level))) as val
                                    from
                                        dual
                                    connect by
                                        regexp_substr(v_component_cnf, '[^'
                                                                       || ','
                                                                       || ']+', 1, level) is not null
                                )
                            where
                                val not in (
                                    select
                                        upper(lv_charval1)
                                    from
                                        gom_lv
                                    where
                                        lv_refid = 104205
                                );

                        exception
                            when others then
                                null;
                        end;
                           -- Requirement change by Assad (Add value in further details field if value not present in halo list) 
                        begin
                            select
                                case
                                    when v_othercheck = 1
                                         and v_reactiontypechange = 3 then
                                        case_rec.furtherdetails
                                        || chr(13)
                                        || chr(13)
                                        || 'Adverse Reaction related to :'
                                        || coalesce(v_component, 'NULL')
                                        || chr(13)
                                        || chr(13)
                                        || 'Change of Reaction Type : '
                                        || ' Unknown'
                                    when v_othercheck = 1 then
                                        case_rec.furtherdetails
                                        || chr(13)
                                        || chr(13)
                                        || 'Adverse Reaction related to :'
                                        || coalesce(v_component, 'NULL')
                                    when v_reactiontypechange = 3
                                         and case_rec.submittedcnf is not null then
                                        case_rec.furtherdetails
                                        || chr(13)
                                        || chr(13)
                                        || 'Change of Reaction Type : '
                                        || ' Unknown'
                                    else
                                        case_rec.furtherdetails
                                end
                            into v_further_details
                            from
                                dual;

                        exception
                            when others then
                                v_further_details := case_rec.furtherdetails;
                        end;

                        begin
                            select
                                case
                                    when v_con_othercheck = 1
                                         and case_rec.submittedcnf is not null then
                                        v_further_details
                                        || chr(13)
                                        || chr(13)
                                        || 'Confirm that SAR is related to:'
                                        || coalesce(v_component_cnf, 'NULL')
                                    else
                                        v_further_details
                                end
                            into v_further_details
                            from
                                dual;

                        exception
                            when others then
                                v_further_details := v_further_details;
                        end;

                        begin
                            select
                                lv_numval1
                            into v_reactiontypentfnull
                            from
                                gom_lv
                            where
                                    lv_refid = 104209
                                and lv_charval1 = 'Other';

                        end;
                        begin
                            select
                                lv_numval1
                            into v_component_codelistother
                            from
                                gom_lv
                            where
                                    lv_refid = 104205
                                and lv_charval1 = 'Other';

                        end;
                        select
                            count(*)
                        into v_incident_count
                        from
                            gom_process_master
                        where
                                source_system_ref = case_rec.incident_no
                            and master_deactivated = 0
                            and master_wf_id = v_wf_id;

                        --When case is not created for the incoming Incident No
                        if v_incident_count = 0 then
                            begin

                                --SELECT "GOM_PROCESS_MASTER_SEQ".NEXTVAL INTO v_master_id FROM dual;
                                gom_create_new_record(
                                    p_parent_id      => null,
                                    p_wf_coreprocess => v_wf_coreprocess,
                                    p_title          =>
                                             case
                                                 when v_is_migrated = 1 then
                                                     'Migrated Incident ' || case_rec.incident_no
                                                 else
                                                     case_rec.incident_no
                                             end,--'Migrated Case: ' ||case_rec.file_ref_mdr,
                                    p_wf_id          => v_wf_id,
                                    p_description    => null,
                                    p_type           => v_notification_report,
                                    p_new_record     => v_master_id,
                                    p_wf_task_id     => v_wf_task_id,
                                    p_source_id      => case_rec.incident_no,
                                    p_source_notes   => case_rec.mhracomments
                                                         -- p_revision => 1,
                                                          --p_master_workflow_complete => 1,
                                );

                                -- commented as this is not required all below fields are taken care in the above procedure
                                /*UPDATE gom_process_master SET source_system_ref = case_rec.incident_no, master_notes = case_rec.mhraComments
                                WHERE master_id = v_master_id AND revision = 1
                                AND master_deactivated= 0;*/
                            exception
                                when others then
                                    v_status := 'Error in creating new record in GOM_PROCESS_MASTER for incident_no- '
                                                || case_rec.incident_no
                                                || 'and master_id- '
                                                || v_master_id
                                                || 'error- '
                                                || sqlerrm;

                                    halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                             v_status);
                                    goto next_loop;
                            end;

                            v_case_master_id := v_master_id;

                            --Insert record in gom_process_child 
                            begin
                                gom_create_child_record(
                                    p_child_id          => v_master_id,
                                    p_page_id           => 5041,
                                    p_child_revision    => 1,
                                    p_child_num_7       => v_excluded,
                                    p_child_date_1      => to_date(case_rec.submittedntf, 'YYYY-MM-DD'),
                                    p_child_date_2      => to_date(case_rec.submittedcnf, 'YYYY-MM-DD'),
                                    p_child_num_2       => v_org_master_id,
                                                            --p_child_num_2  => case_rec.orgName, 
                                                           --case_rec.orgAddress , 
                                    p_child_char255_27  => case_rec.reporteridntf,
                                    p_child_char255_28  => case_rec.reporteridcnf,
                                    p_child_char255_12  => case_rec.regulatorstatus,
                                    p_child_char255_13  => case_rec.reporterstatus,
                                    p_child_char255_1   => case_rec.reporternamentf,
                                    p_child_char255_2   => case_rec.reporterphonentf,
                                    p_child_char255_3   => case_rec.reporteremailntf,
                                    p_child_char255_4   => case_rec.reporterpositionntf, 
                                                           --case_rec.reporterIdCnf, 
                                    p_child_char255_17  => case_rec.reporternamecnf,
                                    p_child_char255_19  => case_rec.reporterphonecnf,
                                    p_child_char255_18  => case_rec.reporteremailcnf,
                                    p_child_char255_20  => case_rec.reporterpositioncnf,
                                    p_child_date_9      => to_date(case_rec.reactionconfirmeddate, 'YYYY-MM-DD'),
                                    p_child_date_10     => to_date(case_rec.reactiondatecnf, 'YYYY-MM-DD'),
                                    p_child_num_20      => v_reactionconfirmed,
                                    p_child_char4000_1  => case_rec.localreferencenumber,
                                    p_child_char255_5   => case_rec.hospitalconsultant,
                                    p_child_char255_25  => case_rec.incidentlocation,
                                                            --p_child_num_3 => V_LINKEDEST_MASTER_ID, 
                                    p_child_char255_26  => case_rec.linkedestablishment,
                                                            -- case_rec.incidentType, 
                                    p_child_num_4       => v_reportedlocally,
                                    p_child_num_5       => v_bereported,
                                    p_child_char255_7   => case_rec.beconsultant,
                                    p_child_char255_6   => case_rec.bename,
                                    p_child_date_5      => to_date(case_rec.reactionstartdate, 'YYYY-MM-DD'),
                                                            --p_child_num_16 => v_deviation, --select lv_charval1 a, LV_NUMVAL1 b from gom_lv where lv_refid = 104203 ORDER BY LV_SORTORDER, UPPER(LV_CHARVAL1);
                                    p_child_clob        =>
                                                  case
                                                      when v_is_migrated = 1 then
                                                          v_further_details
                                                      else
                                                          to_clob(case_rec.furtherdetails)
                                                  end,
                                    p_child_date_6      => to_date(case_rec.dob, 'YYYY-MM-DD'),
                                    p_child_num_18      => case_rec.age,
                                    p_child_num_19      => v_sex,
                                    p_child_date_7      => to_date(case_rec.reactionenddate, 'YYYY-MM-DD'),
                                    p_child_num_16      =>
                                                    case
                                                        when case_rec.reactiontypentf is not null
                                                             and v_reactiontypentf is null then
                                                            v_reactiontypentfnull
                                                        else
                                                            v_reactiontypentf
                                                    end,
                                    p_child_char4000_5  =>
                                                        case
                                                            when v_reactiontypentf is null then
                                                                case_rec.reactiontypentf
                                                            else
                                                                case_rec.reactiontypeotherntf
                                                        end,-- Added case condition as part of requirement change.,
                                    p_child_date_8      => to_date(case_rec.transfusiondate, 'YYYY-MM-DD'),
                                    p_child_char255_29  => case_rec.transfusiontime,
                                    p_child_num_17      => v_imputabilityntf,
                                    p_child_char4000_2  =>
                                                        case
                                                            when v_othercheck = 1
                                                                 and v_is_migrated = 1 then
                                                                v_component_codelist
                                                                || ':'
                                                                || v_component_codelistother
                                                            else
                                                                v_component_codelist
                                                        end,
                                    p_child_char255_16  => case_rec.componentotherntf,
                                    p_child_num_21      => v_reactiontypechange,
                                    p_child_num_22      => v_reactiontypecnf,
                                    p_child_char4000_3  => case_rec.reactiontypeothercnf,
                                    p_child_char4000_4  =>
                                                        case
                                                            when v_con_othercheck = 1
                                                                 and v_is_migrated = 1 then
                                                                v_component_codelist_cnf
                                                                || ':'
                                                                || v_component_codelistother
                                                            else
                                                                v_component_codelist_cnf
                                                        end,
                                    p_child_char255_22  => case_rec.componentothercnf,
                                    p_child_num_23      => v_clinicaloutcome,
                                    p_child_num_24      => v_imputabilitycnf,
                                    p_child_clob_1      => case_rec.report,
                                    p_child_num_8       => v_referredtoinspectorate,
                                    p_child_num_9       => v_reportexcludedrsn,
                                    p_child_num_10      => v_eventinvolvingother,
                                    p_child_num_11      => v_eventinvolvinghe,
                                    p_child_num_12      => v_eventstoragesc,
                                    p_child_char255_8   => case_rec.reviewedbyntf,
                                    p_child_date_3      => to_date(case_rec.reviewedonntf, 'YYYY-MM-DD'),
                                    p_child_char255_9   => case_rec.reviewedbycnf,
                                    p_child_date_4      => to_date(case_rec.reviewedoncnf, 'YYYY-MM-DD'),
                                    p_child_char255_11  => case_rec.reportexcludedother,
                                    p_child_char255_14  => case_rec.shotstatus,
                                    p_child_timestamp_1 => to_timestamp(case_rec.hvrdatetimestamp, 'YYYY-MM-DD"T"HH24:MI:SS.FF3"Z"')
                                );
                            exception
                                when others then
                                    v_status := 'Error in creating new record in GOM_PROCESS_CHILD for incident_no- '
                                                || case_rec.incident_no
                                                || 'and master_id- '
                                                || v_master_id
                                                || 'error- '
                                                || sqlerrm;

                                    halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                             v_status);
                                    goto next_loop;
                            end;

                        --When case already existing in HALO
                        else
                            begin
                                select
                                    master_id
                                into v_master_id_existing
                                from
                                    gom_process_master
                                where
                                        source_system_ref = case_rec.incident_no
                                    and master_deactivated = 0
                                    and current_revision = 1
                                    and master_wf_id = v_wf_id;

                            exception
                                when others then
                                    v_status := 'Could not find Master_id in GOM_PROCESS_MASTER for incident_no- '
                                                || case_rec.incident_no
                                                || 'and master_id- '
                                                || v_master_id
                                                || 'error- '
                                                || sqlerrm;

                                    halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                             v_status);
                            end;

                            v_case_master_id := v_master_id_existing;
                            begin
                                select
                                    child_date_2
                                into v_submittedcnf
                                from
                                    gom_process_child
                                where
                                    child_id = v_master_id_existing;

                            exception
                                when others then
                                    v_submittedcnf := null;
                            end; 

                            -- When Confirmation is not received
                            if
                                v_submittedcnf is null
                                and case_rec.submittedcnf is not null
                            then
                                update gom_process_master
                                set
                                    master_type = v_confirmation_report
                                where
                                        master_id = v_master_id_existing
                                    and current_revision = 1; 

                                --Create Confirmation record in GOM_PROCESS_CHILD                                 
                                select
                                    count(*)
                                into v_count_conf
                                from
                                    gom_process_child
                                where
                                        child_id = v_master_id_existing
                                    and child_revision = 1
                                    and page_id = 5041;

                                if v_count_conf > 0 then
                                    begin
                                        update gom_process_child
                                        set 
                                                                --child_num_7 = v_excluded,
                                            child_date_1 = to_date(case_rec.submittedntf, 'YYYY-MM-DD'),
                                            child_date_2 = to_date(case_rec.submittedcnf, 'YYYY-MM-DD'),
                                            child_num_2 = v_org_master_id,
                                                                --child_num_2 = case_rec.orgName,-- cust 348
                                                               --case_rec.orgName, 
                                                               --case_rec.orgAddress , 
                                            child_char255_27 = case_rec.reporteridntf,
                                            child_char255_28 = case_rec.reporteridcnf,
                                            child_char255_12 = case_rec.regulatorstatus,
                                            child_char255_13 = case_rec.reporterstatus,
                                            child_char255_1 = case_rec.reporternamentf,
                                            child_char255_2 = case_rec.reporterphonentf,
                                            child_char255_3 = case_rec.reporteremailntf,
                                            child_char255_4 = case_rec.reporterpositionntf, 
                                                               --case_rec.reporterIdCnf, 
                                            child_char255_17 = case_rec.reporternamecnf,
                                            child_char255_19 = case_rec.reporterphonecnf,
                                            child_char255_18 = case_rec.reporteremailcnf,
                                            child_char255_20 = case_rec.reporterpositioncnf,
                                            child_date_9 = to_date(case_rec.reactionconfirmeddate, 'YYYY-MM-DD'),
                                            child_date_10 = to_date(case_rec.reactiondatecnf, 'YYYY-MM-DD'),
                                            child_num_20 = v_reactionconfirmed,
                                            child_char4000_1 = case_rec.localreferencenumber,
                                            child_char255_5 = case_rec.hospitalconsultant,
                                            child_char255_25 = case_rec.incidentlocation,
                                                                --child_num_3 = V_LINKEDEST_MASTER_ID, 
                                            child_char255_26 = case_rec.linkedestablishment,
                                                                -- case_rec.incidentType, 
                                            child_num_4 = v_reportedlocally,
                                            child_num_5 = v_bereported,
                                            child_char255_7 = case_rec.beconsultant,
                                            child_char255_6 = case_rec.bename,
                                            child_date_5 = to_date(case_rec.reactionstartdate, 'YYYY-MM-DD'),
                                                                --child_num_16 = v_deviation,
                                                                --p_child_char4000_3 = case_rec.component,
                                            child_clob =
                                                case
                                                    when v_is_migrated = 1 then
                                                        v_further_details
                                                    else
                                                        to_clob(case_rec.furtherdetails)
                                                end,
                                            child_date_6 = to_date(case_rec.dob, 'YYYY-MM-DD'),
                                            child_num_18 = case_rec.age,
                                            child_num_19 = v_sex,
                                            child_date_7 = to_date(case_rec.reactionenddate, 'YYYY-MM-DD'),
                                            child_num_16 =
                                                case
                                                    when case_rec.reactiontypentf is not null
                                                         and v_reactiontypentf is null then
                                                        v_reactiontypentfnull
                                                    else
                                                        v_reactiontypentf
                                                end,
                                            child_char4000_5 =
                                                case
                                                    when v_reactiontypentf is null then
                                                        case_rec.reactiontypentf
                                                    else
                                                        case_rec.reactiontypeotherntf
                                                end,-- Added case condition as part of requirement change.
                                            child_date_8 = to_date(case_rec.transfusiondate, 'YYYY-MM-DD'),
                                            child_char255_29 = case_rec.transfusiontime,
                                            child_num_17 = v_imputabilityntf,
                                            child_char4000_2 =
                                                case
                                                    when v_othercheck = 1
                                                         and v_is_migrated = 1 then
                                                        v_component_codelist
                                                        || ':'
                                                        || v_component_codelistother
                                                    else
                                                        v_component_codelist
                                                end,
                                            child_char255_16 = case_rec.componentotherntf,
                                            child_num_21 = v_reactiontypechange,
                                            child_num_22 = v_reactiontypecnf,
                                            child_char4000_3 = case_rec.reactiontypeothercnf,
                                            child_char4000_4 =
                                                case
                                                    when v_con_othercheck = 1
                                                         and v_is_migrated = 1 then
                                                        v_component_codelist_cnf
                                                        || ':'
                                                        || v_component_codelistother
                                                    else
                                                        v_component_codelist_cnf
                                                end,
                                            child_char255_22 = case_rec.componentothercnf,
                                            child_num_23 = v_clinicaloutcome,
                                            child_num_24 = v_imputabilitycnf,
                                            child_clob_1 = case_rec.report,
                                                                --child_num_8 = v_referredToInspectorate,This field is not send by VH so not required to update in confirmation for integration
                                                                --child_num_9 = v_reportExcludedRsn,
                                                                --child_num_10 = v_eventInvolvingOther, This field is not send by VH so not required to update in confirmation for integration
                                                                --child_num_11 = v_eventInvolvingHE,This field is not send by VH so not required to update in confirmation for integration
                                                                --child_num_12 = v_eventStorageSC, This field is not send by VH so not required to update in confirmation for integration
                                                                --child_char255_8 = case_rec.reviewedByNtf,not required to update in confirmation for integration
                                                                --child_date_3 = TO_DATE(case_rec.reviewedOnNtf, 'YYYY-MM-DD'), 
                                                                --child_char255_9 = case_rec.reviewedByCnf,
                                                                --child_date_4 = TO_DATE(case_rec.reviewedOnCnf, 'YYYY-MM-DD'),
                                                                --child_char255_11 = case_rec.reportExcludedOther,
                                            child_char255_14 = case_rec.shotstatus,
                                            child_timestamp_1 = to_timestamp(case_rec.hvrdatetimestamp, 'YYYY-MM-DD"T"HH24:MI:SS.FF3"Z"'
                                            )
                                        where
                                                child_id = v_master_id_existing
                                            and child_current_revision = 1
                                            and page_id = 5041;

                                    exception
                                        when others then
                                            v_status := 'Error in creating updating record in GOM_PROCESS_CHILD for incident_no- '
                                                        || case_rec.incident_no
                                                        || 'and master_id- '
                                                        || v_master_id_existing
                                                        || 'error- '
                                                        || sqlerrm;

                                            halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA'
                                            , 4,
                                                                     v_status);
                                            goto next_loop;
                                    end;
                                else
                                    v_status := 'No Notification record exist in GOM_PROCESS_CHILD for incident_no- '
                                                || case_rec.incident_no
                                                || 'and master_id- '
                                                || v_master_id_existing
                                                || 'error- '
                                                || sqlerrm;

                                    halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                                             v_status);
                                    goto next_loop;
                                end if;                                  
                            --When Confirmation Already exist in HALO for the case and hence there will be no action assumeing  it is for footnote 
                            else
                                null;
                            end if;

                        end if;

                    end loop;

                end;
            end if;
        exception
            when others then
                v_status := 'Unexpected error occured parsing JSON for Event or Reaction. error- ' || sqlerrm;
                halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                         v_status);
        end;

        --Call procedure to insert Attachment   
        begin
            gom_insert_blood_incident_data_attachment(
                p_json_text          => v_json_text,
                p_is_migrated        => v_is_migrated,
                p_master_id_existing => v_case_master_id,
                p_incident_number    => v_incident_number
                                                   --p_batch_id => v_batch_id
            );
        exception
            when others then
                halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                         'Unexpected error in calling procedure GOM_INSERT_BLOOD_INCIDENT_DATA_ATTACHMENT, error- ' || sqlerrm
                                         );
        end;

        --Create doc_responce json for Migrated cases 
        if v_is_migrated = 1 then
            begin
                select
                        json_object(
                            'documents' value json_arrayagg(
                                json_object(
                                    'halo_doc_id' value id,
                                    'documentum_doc_id' value attachment_id,
                                    'docname' value filename,
                                    'azurefilepath' value related_narrative,
                                    'appfilename' value title
                                returning clob)
                            format json returning clob)
                        format json returning clob)
                    as documents
                into v_doc_response
                from
                    (
                        select
                            id,
                            gt.master_id as master_id,
                            revision,
                            filename,
                            attachment_id,
                            related_narrative,
                            title
                        from
                                 gom_attachment gt
                            join gom_incident_attachment_log gat on gt.master_id = gat.master_id
                                                                    and to_char(attachment_url) = filename
                        where
                                gt.master_id = v_case_master_id
                            and revision = 1
                    )
                group by
                    master_id,
                    revision;

            exception
                when no_data_found then
                    v_doc_response := null;
                    halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                             'Error in generating doc_json for migrated case error- ' || sqlerrm);

            end;
        end if;

        -- halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', NULL, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4, 'v_doc_response- '||v_doc_response);                     
        << next_loop >> gom_incident_import_log_proc(
            p_incident_number => v_incident_number,
            p_is_migrated     => v_is_migrated,
            p_master_id       => v_case_master_id,
            p_master_type     => 0,
            p_import_status   =>
                             case
                                 when v_status is null then
                                     'PASS'
                                 else
                                     'FAIL'
                             end,
            p_error_message   => v_status,
            p_revision        => 1,
            p_doc_json        => v_doc_response,
            p_incident_json   => v_json_text
        );

        commit;
    exception
        when others then
            v_status := 'Unexpected error in GOM_INSERT_BLOOD_INCIDENT_DATA';
            halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                     v_status
                                     || 'error- '
                                     || sqlerrm);

    end gom_insert_blood_incident_data; 

---------------------------------------------------------------------------------------------------------------------------------------

    procedure gom_incident_start_processing (
        p_json_text         in clob,
        p_master_id         out number,
        p_batch_status      out clob,
        p_attachment_status out clob
    ) as
/******************************************************************************************************************
File Name      : GOM_BLOOD_INCIDENT_PROCESSING.SQL
Purpose        : This is the initial procedure which is called by the API. This procedure pass the input JSON to the procedure GOM_INSERT_BLOOD_INCIDENT_DATA
                 and creates the response JSON from HALO.
Input          : p_json_text :- Input JSON
Output         : p_batch_status :- HALO response JSON
Change History : Created by Vartika Gupta - 19 Feb,24 
******************************************************************************************************************/

        v_json_text       clob;
        v_case_status     clob;
        v_batch_status    clob;
        v_incident_number varchar2(50); 
   --v_batch_id                  NUMBER;
        v_status          varchar2(2000);
    begin
        halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 1,
                                 'Start procedure- GOM_INCIDENT_START_PROCESSING');
        v_json_text := p_json_text;
        v_case_status := null;
        begin
            halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 1,
                                     'inside begin-GOM_INCIDENT_START_PROCESSING');
            for case_rec in (
                select
                    incident_number
            --INTO v_incident_number
                from
                    json_table ( v_json_text, '$.report[*]' null on error
                        columns (
                            incident_number varchar2 path '$.hvrId'
                        )
                    )
            ) loop
                begin
                    v_incident_number := case_rec.incident_number;
                    gom_insert_blood_incident_data(
                        p_json_text       => v_json_text,
                        p_incident_number => v_incident_number
                    );
                exception
                    when others then
                        halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 1,
                                                 'Error in calling procedure- GOM_INSERT_BLOOD_INCIDENT_DATA for incident number- ' || v_incident_number
                                                 );
                end;
            end loop;

            begin
                select
                        json_object(--'batch_id' value batch_id,
                            'batch_details' value json_arrayagg(
                                json_object(
                                    'incident_details' value(
                                        select
                                                json_object(
                                                    'incident_no' value incident_number,
                                                    'master_id' value master_id,
                                                    'import_status' value import_status,
                                                    'error_message' value error_message,
                                                    'doc_json' value doc_json
                                                format json returning clob)
                                            j
                                        from
                                            gom_incident_import_log
                                        where
                                                incident_number = v_incident_number
                                            and master_type = 0
                                    ),
                                            'footnotes_details' value(
                                        select
                                            json_arrayagg(
                                                json_object(
                                                    'incident_no' value incident_number,
                                                    'master_id' value master_id,
                                                    'import_status' value import_status,
                                                    'error_message' value error_message
                                                returning clob)
                                            returning clob)
                                        from
                                            gom_incident_import_log
                                        where
                                                incident_number = v_incident_number
                                            and master_type = 1
                                    )
                                returning clob)
                            format json returning clob)
                        format json returning clob)
                    batch_status
                into p_batch_status
                from
                    gom_incident_import_log
                where
                        incident_number = v_incident_number
                    and master_type = 0;

            exception
                when others then
                    halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 1,
                                             'Could not generate incident response for incident number- '
                                             || v_incident_number
                                             || 'error- '
                                             || sqlerrm);
            end;

     -- generate json for attachment response
--      BEGIN
--         SELECT
--            JSON_OBJECT(
--                'incident_no' VALUE INCIDENT_NUMBER,
--                        'attachmentURLs' VALUE(
--
--                        JSON_ARRAYAGG(
--                            JSON_OBJECT(
--                                'id' VALUE attachment_id,
--                                'url' VALUE attachment_url
--                            RETURNING CLOB)
--                        RETURNING CLOB)
--                )
--            RETURNING CLOB)
--           into p_attachment_status   
--          FROM gom_incident_attachment_log
--          WHERE  incident_number = v_incident_number
--          AND is_processed = 0
--          GROUP BY  INCIDENT_NUMBER;
--
--
--      EXCEPTION
--        WHEN NO_DATA_FOUND THEN
--            p_attachment_status := null;
--        WHEN OTHERS THEN
--            halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', NULL, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,'Could not generate attachment response for incident number- '||v_incident_number||'error- '||sqlerrm);
--      END;

--      SELECT master_id into p_master_id FROM  
--      GOM_INCIDENT_IMPORT_LOG
--      WHERE incident_number = v_incident_number
--      AND master_type = 0;

--      UPDATE GOM_INCIDENT_ATTACHMENT_LOG SET IS_PROCESSED = 1 WHERE incident_number =  v_incident_number; 
--      COMMIT;
        exception
            when others then
                halo_db_logger.write_log('BLOOD INCIDENT', 'HALO', null, 'GOM_INSERT_BLOOD_INCIDENT_DATA', 4,
                                         'Unexpected error in GOM_INCIDENT_START_PROCESSING for incident number- '
                                         || v_incident_number
                                         || 'error- '
                                         || sqlerrm);
        end;

    end gom_incident_start_processing;   

----Post migration script to change Type from Notification to Confirmation----   

    procedure gom_blood_incident_post_mig as

        sar_id   number;
        sae_id   number;
        sae_conf number;
        sar_conf number;
        cursor update_rec is
        select distinct
            a.master_id as master_id
        from
                 halo.gom_incident_import_log a
            join gom_process_child b on a.master_id = b.child_id
        where
                a.is_migrated = 1
            and b.child_date_2 is not null;

    begin
        select
            wf_id
        into sar_id
        from
            gom_wf
        where
            wf_name = 'SAR processing';

        select
            wf_id
        into sae_id
        from
            gom_wf
        where
            wf_name = 'SAE processing';

        select
            lv_numval1
        into sar_conf
        from
            gom_lv
        where
                lv_refid = 10
            and lv_numval2 = sar_id
            and upper(lv_charval1) = 'CONFIRMATION REPORT';

        select
            lv_numval1
        into sae_conf
        from
            gom_lv
        where
                lv_refid = 10
            and lv_numval2 = sae_id
            and upper(lv_charval1) = 'CONFIRMATION REPORT';

        for cur_update_rec in update_rec loop
            update gom_process_master
            set
                master_type =
                    case
                        when master_wf_id = sar_id then
                            sar_conf
                        when master_wf_id = sae_id then
                            sae_conf
                    end
            where
                master_id = cur_update_rec.master_id;

            commit;
        end loop;

    end gom_blood_incident_post_mig;

---- function to response JSON ----

    function generate_halo_json (
        p_master_id        in number,
        p_current_revision in number
    ) return clob is
        v_json      clob;
        event_type  number;
        report_type number;
    begin
        begin
            select
                wf_id
            into event_type
            from
                gom_wf
            where
                wf_name = 'SAE processing';

            select
                master_wf_id
            into report_type
            from
                gom_process_master
            where
                    master_id = p_master_id
                and current_revision = p_current_revision;

        end;

        if report_type = event_type then
            select
                json_object(
                    'envelope' value
                        json_object(
                            'receiverOrganisation' value
                                json_object(
                                    'id' value(
                                        select
                                            o.sender_local_code
                                        from
                                            gom_process_master m,
                                            gom_orgentities    o
                                        where
                                                o.orgentities_id = m.master_id
                                            and o.revision = m.revision
                                            and m.current_revision = 1
                                            and nvl(m.master_deactivated, 0) = 0
                                            and m.master_id = c.child_num_2
                                    )
                                )
                        ),
                            'reportType' value 'sabreSAE',
                            'report' value
                        json_object(
                            'hvrId' value m.source_system_ref,
                                    'reportStatus' value 'l_reportStatus',
                                    'reportExcluded' value decode(c.child_num_7, 1, 'Yes', 'No'),
                                    'regulatorStatus' value 'l_regulatorStatus',
                                    'reporterStatus' value 'l_reporterStatus',
                                    'submittedNtf' value to_char(c.child_date_1, 'yyyymmdd'),
                                    'submittedCnf' value to_char(c.child_date_2, 'yyyymmdd'),
                                    'orgCode' value(
                                select
                                    o.sender_local_code
                                from
                                    gom_process_master m,
                                    gom_orgentities    o
                                where
                                        o.orgentities_id = m.master_id
                                    and o.revision = m.revision
                                    and m.current_revision = 1
                                    and nvl(m.master_deactivated, 0) = 0
                                    and m.master_id = c.child_num_2
                            ),
                                    'orgName' value(
                                select
                                    master_title
                                from
                                    gom_process_master
                                where
                                        current_revision = 1
                                    and nvl(master_deactivated, 0) = 0
                                    and master_id = c.child_num_2
                            ),
                                    'orgAddress' value(
                                select
                                    o.orgentities_address
                                from
                                    gom_process_master m,
                                    gom_orgentities    o
                                where
                                        o.orgentities_id = m.master_id
                                    and o.revision = m.revision
                                    and m.current_revision = 1
                                    and nvl(m.master_deactivated, 0) = 0
                                    and m.master_id = c.child_num_2
                            ),
                                    'reporterNameNtf' value c.child_char255_1,
                                    'reporterPhoneNtf' value c.child_char255_2,
                                    'reporterPositionNtf' value c.child_char255_4,
                                    'reporterEmailCnf' value c.child_char255_18,
                                    'reporterPhoneCnf' value c.child_char255_19,
                                    'reporterPositionCnf' value c.child_char255_20,
                                    'localReferenceNumber' value c.child_char4000_1,
                                    'hospitalConsultant' value c.child_char255_5,
                                    'incidentLocation' value c.child_char255_25,
                                    'linkedEstablishment' value c.child_char255_26,--(SELECT MASTER_TITLE FROM GOM_PROCESS_MASTER WHERE CURRENT_REVISION = 1 AND nvl(MASTER_DEACTIVATED, 0) = 0 and MASTER_ID = c.CHILD_NUM_3),
                                    'incidentType' value 'SAE',
                                    'reportedLocally' value decode(c.child_num_4, 1, 'Yes', 'No'),
                                    'beReported' value decode(c.child_num_5, 1, 'Yes', 'No'),
                                    'beName' value c.child_char255_6,
                                    'beConsultant' value c.child_char255_7,
                                    'component' value(
                                select
                                    json_arrayagg(lv.lv_charval1)
                                from
                                    (
                                        select
                                            column_value cmpnt_id
                                        from
                                            table(apex_string.split(c.child_char4000_3, ':'))
                                    )      splt,
                                    gom_lv lv
                                where
                                        lv.lv_refid = 104205
                                    and lv.lv_numval1 = splt.cmpnt_id
                            ),
                                    'reporterEmailNtf' value c.child_char255_3,
                                    'furtherDetails' value c.child_clob,
                                    'dob' value to_char(c.child_date_6, 'yyyymmdd'),
                                    'age' value c.child_num_18,
                                    'sex' value(
                                select
                                    lv_charval1
                                from
                                    gom_lv
                                where
                                        lv_refid = 511
                                    and lv_numval1 = c.child_num_19
                            ),
                                    'reporterNameCnf' value c.child_char255_17,
                                    'eventConfirmedDate' value to_char(c.child_date_7, 'yyyymmdd'),
                                    'eventDateCnf' value to_char(c.child_date_8, 'yyyymmdd'),
                                    'eventConfirmed' value decode(c.child_num_20, 1, 'Yes', 'No'),
                                    'eventDateNtf' value to_char(c.child_date_5, 'yyyymmdd'),
                                    'deviation' value(
                                select
                                    lv_charval1
                                from
                                    gom_lv
                                where
                                        lv_refid = 104203
                                    and lv_numval1 = c.child_num_16
                            ),
                                    'deviationOther' value c.child_char255_16,
                                    'specification' value(
                                select
                                    lv_charval1
                                from
                                    gom_lv
                                where
                                        lv_refid = 104204
                                    and lv_numval1 = c.child_num_17
                            ),
                                    'specificationOther' value c.child_char4000_2,
                                    'componentTransfused' value decode(c.child_num_21, 1, 'Yes', 'No'),
                                    'rootCauseAnalysis' value c.child_clob_1,
                                    'correctiveMeasures' value c.child_clob_2,
                                    'referredToInspectorate' value decode(c.child_num_8, 1, 'Yes', 'No')
                        )
                )
            into v_json
            from
                gom_process_master m,
                gom_process_child  c
            where
                    m.master_id = p_master_id
                and m.current_revision = p_current_revision
                and m.master_id = c.child_id (+)
                and m.revision = c.child_revision (+)
                and c.page_id (+) = 5040;

        else
            select
                json_object(
                    'envelope' value
                        json_object(
                            'receiverOrganisation' value
                                json_object(
                                    'id' value(
                                        select
                                            o.sender_local_code
                                        from
                                            gom_process_master m,
                                            gom_orgentities    o
                                        where
                                                o.orgentities_id = m.master_id
                                            and o.revision = m.revision
                                            and m.current_revision = 1
                                            and nvl(m.master_deactivated, 0) = 0
                                            and m.master_id = c.child_num_2
                                    )
                                )
                        ),
                            'reportType' value 'sabreSAR',
                            'report' value
                        json_object(
                            'hvrId' value m.source_system_ref,
                                    'reportStatus' value 'l_reportStatus',
                                    'reportExcluded' value decode(c.child_num_7, 1, 'Yes', 'No'),
                                    'regulatorStatus' value 'l_regulatorStatus',
                                    'reporterStatus' value 'l_reporterStatus',
                                    'submittedNtf' value to_char(c.child_date_1, 'yyyymmdd'),
                                    'submittedCnf' value to_char(c.child_date_2, 'yyyymmdd'),
                                    'orgCode' value(
                                select
                                    o.sender_local_code
                                from
                                    gom_process_master m,
                                    gom_orgentities    o
                                where
                                        o.orgentities_id = m.master_id
                                    and o.revision = m.revision
                                    and m.current_revision = 1
                                    and nvl(m.master_deactivated, 0) = 0
                                    and m.master_id = c.child_num_2
                            ),
                                    'orgName' value(
                                select
                                    master_title
                                from
                                    gom_process_master
                                where
                                        current_revision = 1
                                    and nvl(master_deactivated, 0) = 0
                                    and master_id = c.child_num_2
                            ),
                                    'orgAddress' value(
                                select
                                    o.orgentities_address
                                from
                                    gom_process_master m,
                                    gom_orgentities    o
                                where
                                        o.orgentities_id = m.master_id
                                    and o.revision = m.revision
                                    and m.current_revision = 1
                                    and nvl(m.master_deactivated, 0) = 0
                                    and m.master_id = c.child_num_2
                            ),
                                    'reporterIdNtf' value c.child_char255_27,
                                    'reporterNameNtf' value c.child_char255_1,
                                    'reporterPhoneNtf' value c.child_char255_2,
                                    'reporterPositionNtf' value c.child_char255_4,
                                    'reporterIdCnf' value c.child_char255_28,
                                    'reporterEmailCnf' value c.child_char255_18,
                                    'reporterPhoneCnf' value c.child_char255_19,
                                    'reporterPositionCnf' value c.child_char255_20,
                                    'localReferenceNumber' value c.child_char4000_1,
                                    'hospitalConsultant' value c.child_char255_5,
                                    'incidentLocation' value c.child_char255_25,
                                    'linkedEstablishment' value c.child_char255_26,--(SELECT MASTER_TITLE FROM GOM_PROCESS_MASTER WHERE CURRENT_REVISION = 1 AND nvl(MASTER_DEACTIVATED, 0) = 0 and MASTER_ID = c.CHILD_NUM_3),
                                    'incidentType' value 'SAR',
                                    'reportedLocally' value decode(c.child_num_4, 1, 'Yes', 'No'),
                                    'beReported' value decode(c.child_num_5, 1, 'Yes', 'No'),
                                    'beName' value c.child_char255_6,
                                    'beConsultant' value c.child_char255_7,
                                    'transfusionDate' value to_char(c.child_date_8, 'yyyymmdd'),
                                    'transfusionTime' value to_char(c.child_date_8, 'hh24:mi'),
                                    'reactionStartDate' value to_char(c.child_date_5, 'yyyymmdd'),
                                    'reactionEndDate' value to_char(c.child_date_7, 'yyyymmdd'),
                                    'imputabilityNtf' value(
                                select
                                    lv_charval1
                                from
                                    gom_lv
                                where
                                        lv_refid = 104211
                                    and lv_numval1 = c.child_num_17
                            ),
                                    'componentNtf' value(
                                select
                                    json_arrayagg(lv.lv_charval1)
                                from
                                    (
                                        select
                                            column_value cmpnt_id
                                        from
                                            table(apex_string.split(c.child_char4000_2, ':'))
                                    )      splt,
                                    gom_lv lv
                                where
                                        lv.lv_refid = 104205
                                    and lv.lv_numval1 = splt.cmpnt_id
                            ),
                                    'reporterEmailNtf' value c.child_char255_3,
                                    'reactionTypeNtf' value(
                                select
                                    lv_charval1
                                from
                                    gom_lv
                                where
                                        lv_refid = 104209
                                    and lv_numval1 = c.child_num_16
                            ),
                                    'reactionTypeOtherNtf' value c.child_char4000_5,
                                    'furtherDetails' value c.child_clob,
                                    'componentOtherNtf' value c.child_char255_16,
                                    'dob' value to_char(c.child_date_6, 'yyyymmdd'),
                                    'age' value c.child_num_18,
                                    'sex' value(
                                select
                                    lv_charval1
                                from
                                    gom_lv
                                where
                                        lv_refid = 511
                                    and lv_numval1 = c.child_num_19
                            ),
                                    'reporterNameCnf' value c.child_char255_17,
                                    'reactionConfirmedDate' value to_char(c.child_date_9, 'yyyymmdd'),
                                    'reactionDateCnf' value to_char(c.child_date_10, 'yyyymmdd'),
                                    'reactionConfirmed' value decode(c.child_num_20, 1, 'Yes', 'No'),
                                    'reactionTypeChange' value decode(c.child_num_21, 1, 'Yes', 'No'),
                                    'reactionTypeCnf' value(
                                select
                                    lv_charval1
                                from
                                    gom_lv
                                where
                                        lv_refid = 104209
                                    and lv_numval1 = c.child_num_22
                            ),
                                    'reactionTypeOtherCnf' value c.child_char4000_3,
                                    'componentCnf' value(
                                select
                                    json_arrayagg(lv.lv_charval1)
                                from
                                    (
                                        select
                                            column_value cmpnt_id
                                        from
                                            table(apex_string.split(c.child_char4000_4, ':'))
                                    )      splt,
                                    gom_lv lv
                                where
                                        lv.lv_refid = 104205
                                    and lv.lv_numval1 = splt.cmpnt_id
                            ),
                                    'componentOtherCnf' value c.child_char255_22,
                                    'clinicalOutcome' value(
                                select
                                    lv_charval1
                                from
                                    gom_lv
                                where
                                        lv_refid = 104210
                                    and lv_numval1 = c.child_num_23
                            ),
                                    'imputabilityCnf' value(
                                select
                                    lv_charval1
                                from
                                    gom_lv
                                where
                                        lv_refid = 104211
                                    and lv_numval1 = c.child_num_24
                            ),
                                    'report' value c.child_clob_1,
                                    'referredToInspectorate' value decode(c.child_num_8, 1, 'Yes', 0, 'No'),
                                    'hvrDateTimeStamp' value c.child_timestamp_1
                        )
                )
            into v_json
            from
                gom_process_master m,
                gom_process_child  c
            where
                    m.master_id = p_master_id
                and m.current_revision = p_current_revision
                and m.master_id = c.child_id (+)
                and m.revision = c.child_revision (+)
                and c.page_id (+) = 5041;

        end if;

        return v_json;
    end generate_halo_json;

end gom_blood_incident_processing;
/

