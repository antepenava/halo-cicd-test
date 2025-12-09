-- liquibase formatted sql
-- changeset HALO:1764246486282 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_generate_pos_ack_e2b_r3.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_generate_pos_ack_e2b_r3.sql:null:529ca5bd183b2be2ea498fdd66ade816db1213b3:create

create or replace procedure halo.gom_generate_pos_ack_e2b_r3 (
    p_instance_id number default null,
    p_master_id   number default null
) is  
------------------------------------------------  
-- Purpose:            Generates a positive ACK (E2B R3)
-- Input/Output:       p_instance_id: The ID of the ICSR record (ACKs trigger from the ICSR record itself)
-- Changes:            1.0, 26-09-2021 Created (PSP) (HALO 4.0)  JIRA HAL-115
--                     2.0, 15-11-2021 Updated to align with changes to gom_orgentities (reporting destination details) - JIRA HLP-233
--                     3.0, 11-08-2022 General update (fixed CLOB writing into the notes field) 
--                     4.0 17-04-2023 AJ: HLP-2930 Changed file name convention
--                     5.0 04-05-2023 AJ: HLP-2930 Changed the search to call GOM_SUBMIT_REPORT
--                     6.0, 03-06-2023 PSP: HLP-2930 Updated name format to use correct timestamp format
--                     7.0, 06-06-2023 AJ: HLP-2930 Updated file profix with ACK
--					   8.0  13-06-2023 AJ: HLP-3221 Changed the proc to use master_id as well
--					   9.0  13-06-2023 AJ: HLP-3221 Changed the value for p_messagenum if instance id is null
--                    10.0 26-06-2023 AJ:  HLP-5496 Changed file name to have receiver id instead of sender id
--                    11.0 26-06-2023 AJ:  HLP-5495 Changed file name to remove "_" for redant filename added in config for ICSR
--                    12.0 11-07-2023 AJ:  HLP-5496 Changed file name to have sequences generated message id.
--                    13.0 26-07-2023 AJ:  HLP-5495 Changed file name to have reciver id with sequences generated message id.
--                    14.0 11-01-2024 VK:  HLP-6513 Removed messages with the --negack tag from the ack
--                    14.1 29-07-2024 GK:  HLP-8681 Added DBMS_LOB.SUBSTR around DATAELEMENT_VALUE
------------------------------------------------   
    v_master_id           number;
    l_instance_id         number;
    v_master_revision     number;
    l_xmlfile             xmltype := null;
    l_clob                clob;
    l_error_msg           varchar2(32000);
    l_blob                blob;
    l_reporttype          gom_lv.lv_charval1%type;
    l_lang_context        integer := dbms_lob.default_lang_ctx;
    l_warning             integer := dbms_lob.warn_inconvertible_char;
    l_dest_offset         integer := 1;
    l_source_offset       integer := 1;
    l_destination         number;
    l_senderidentifier    varchar2(100);
    l_receiveridentifier  varchar2(100);
    l_object              varchar2(500);
    l_filename            varchar2(500);
    l_id                  number;
    l_status              varchar2(1000);
    l_outb_file_prefix_id number;
    l_outb_file_prefix    varchar2(50);
    l_ack_message_id      number;
    cursor l_errors is
    select
        error,
        dataelement_value
    from
             gom_master_metadata_issues
        join gom_lv on lv_refid = 104
                       and error = lv_charval3
    where
            master_id = v_master_id
        and master_revision = v_master_revision
        and lv_charval2 not like '%--negack';

begin
    l_status := 'Processing..';
    if p_instance_id is not null then
        v_master_id := gom_get_instance_master_id(p_instance_id);
        l_instance_id := p_instance_id;
        v_master_revision := gom_current_prec_revision(v_master_id);
    else
        v_master_id := p_master_id;
        v_master_revision := gom_current_prec_revision(v_master_id);
        l_instance_id := gom_wf_current_task_inst_id(v_master_id);
    end if;

	--Select messgae id from seq
    l_ack_message_id := seq_ack_message_id.nextval;
    dbms_lob.createtemporary(l_clob, false);
    dbms_lob.createtemporary(l_blob, false);
    begin  
     -- Get properties of icsr and linked destination
        select
            gm.master_orgentity_dest_id,
            sender.e2b_identifier,
            dest.e2b_identifier,
            dest.outb_file_prefix_id
        into
            l_destination,
            l_senderidentifier,
            l_receiveridentifier,
            l_outb_file_prefix_id
        from
                 gom_process_master gm -- ACK record
            join gom_orgentities dest on dest.orgentities_id = gm.master_orgentity_dest_id
                                         and dest.current_revision = 1 -- Reporting destination record 
            join gom_orgentities sender on sender.orgentities_id = gm.master_orgentity_id
                                           and sender.current_revision = 1 -- Sender  
            left join gom_lv          lv on lv.lv_refid = 10 -- Submission Type  
                                   and lv.lv_numval1 = gm.master_type
                                   and lv.lv_numval2 = gm.master_wf_id
        where
                gm.master_id = v_master_id
            and gm.current_revision = 1;

    exception
        when no_data_found then
            null; -- Handled below  
    end;

    l_status := 'Getting validation errors..';
    for e2b_err in l_errors loop
        l_error_msg := l_error_msg
                       || e2b_err.error
                       || ' ('
                       || dbms_lob.substr(e2b_err.dataelement_value, 4000)
                       || '). ';
    end loop;

    l_status := 'Getting ACK..';
    if
        l_senderidentifier is not null
        and l_receiveridentifier is not null
    then
        begin
            l_xmlfile := gom_get_xml_r3_ack(
                p_master_id          => v_master_id,
                p_revision           => v_master_revision,
                p_destination_id     => l_destination,
                p_messagenum         => l_ack_message_id,
                p_type               => 'CA',
                p_type_transmission  => 'AA',
                p_errors             => l_error_msg,
                p_senderidentifier   => l_senderidentifier,
                p_receiveridentifier => l_receiveridentifier
            );
        exception
            when others then
                gom_update_task_notes(
                    p_instance_id  => l_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Ack. Report generation failed. For details on the errors, please see the general application log.'
                    ,
                    p_pending_jobs => null
                );

                gom_write_log('ERROR: GOM_GENERATE_POS_ACK_E2B_R3 - Unable to process Ack. for submission '
                              || v_master_id
                              || '. E2B R3 ACK generation failed. ' || sqlerrm);
        end;

        if l_xmlfile is not null then
            l_status := 'Processing ACK file..';
            begin
                select
                    l_xmlfile.getclobval
                into l_clob
                from
                    dual;

            end;
            dbms_lob.converttoblob(
                dest_lob     => l_blob,
                src_clob     => l_clob,
                amount       => dbms_lob.lobmaxsize,
                dest_offset  => l_dest_offset,
                src_offset   => l_source_offset,
                blob_csid    => dbms_lob.default_csid,
                lang_context => l_lang_context,
                warning      => l_warning
            );

        end if;

        if dbms_lob.instr(l_clob, 'E2BERROR') = 0 then
            l_status := 'Upload ACK..';
            if l_outb_file_prefix_id is not null then
                select
                    lv_charval1
                into l_outb_file_prefix
                from
                    gom_lv
                where
                        lv_refid = 100128
                    and lv_numval1 = l_outb_file_prefix_id;

            else
                l_outb_file_prefix := null;
            end if;

            l_outb_file_prefix := replace(l_outb_file_prefix, 'ICSR', 'ICSRACK');
            l_filename := l_outb_file_prefix
                          || l_receiveridentifier
                          || '_'
                          || l_ack_message_id
                          || '_'
                          || to_char(current_timestamp, 'DD-MM-YYYY_HH24-MI-SS-FF2')
                          || '.xml';

            l_object := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                        || '/'
                        || get_unique_key(v_master_id,
                                          gom_current_prec_revision(v_master_id))
                        || '/'
                        || l_filename;

            gom_add_attachment(
                p_master_id            => v_master_id,
                p_revision             => gom_current_prec_revision(v_master_id),
                p_object_store_ref_key => l_object,
                p_filename             => l_filename,
                p_title                => l_filename,
                p_description          => 'Positive Acknowledgment',
                p_author               => 'System generated',
                p_comments             => '',
                p_related_narrative    => '',
                p_blob                 => l_blob,
                p_id                   => l_id
            ); 
                -- Submit generated report! This procedure will close the task step if submission is successful
            if p_instance_id is not null then
                gom_submit_report(
                    p_instance_id  => l_instance_id,
                    p_searchstring => l_filename
                );
            else
                gom_submit_report(
                    p_master_id    => v_master_id,
                    p_searchstring => l_filename
                );
            end if;

        else -- Generation error 

            l_status := 'Generation error! .. generating error file. ';
            l_filename := 'GENERATION_ERRORS_ACK_SUBMISSION_'
                          || nvl(v_master_id, 'MISSING_MASTER_ID')
                          || '_v'
                          || gom_current_prec_revision(v_master_id)
                          || '_'
                          || nvl(l_senderidentifier, 'MISSING_SENDER')
                          || '_'
                          || nvl(l_receiveridentifier, 'MISSING_RECEIVER')
                          || '.log';

            l_object := gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                        || '/'
                        || get_unique_key(v_master_id,
                                          gom_current_prec_revision(v_master_id))
                        || '/'
                        || l_filename;

            gom_add_attachment(
                p_master_id            => v_master_id,
                p_revision             => gom_current_prec_revision(v_master_id),
                p_object_store_ref_key => l_object,
                p_filename             => l_filename,
                p_title                => l_filename,
                p_description          => 'Error report',
                p_author               => 'System generated',
                p_comments             => '',
                p_related_narrative    => '',
                p_blob                 => l_blob,
                p_id                   => l_id
            );

            dbms_lob.freetemporary(l_blob);
            dbms_lob.freetemporary(l_clob);
            if p_instance_id is not null then
                gom_update_task_notes(
                    p_instance_id  => l_instance_id,
                    p_flag         => 1,
                    p_notes        => 'Generate positive ACK: Generation failed. ',
                    p_pending_jobs => null
                );
            end if;

        end if;

    -- Enable to check sender- and reporter details
    else
        if p_instance_id is not null then
            update gom_wf_task_instance
            set
                wf_flag_task_step = 1,
                wf_task_instance_notes = 'Generate positive ACK: Please make sure that a destination is configured with valid sender- and receiver identifiers'
            where
                wf_task_instance_id = l_instance_id;

        end if;
    end if;

exception
    when others then
        if p_instance_id is not null then
            gom_update_task_notes(
                p_instance_id  => l_instance_id,
                p_flag         => 1,
                p_notes        => 'Generate positive ACK: Report generation failed. For details on the errors, please see the general application log.' || l_clob
                ,
                p_pending_jobs => null
            );
        end if;

        gom_write_log('ERROR: GOM_GENERATE_POS_ACK_E2B_R3 - Error processesing record ('
                      || l_status
                      || ') '
                      || v_master_id
                      || ' ' || sqlerrm);

end;
/

