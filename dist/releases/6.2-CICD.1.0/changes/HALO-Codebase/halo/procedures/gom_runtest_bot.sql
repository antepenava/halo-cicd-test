-- liquibase formatted sql
-- changeset HALO:1764246515757 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_runtest_bot.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_runtest_bot.sql:null:8a8cfaa1b195d9369b227c4aa83c8cef7ee72dc1:create

create or replace procedure halo.gom_runtest_bot (
    p_wf_task_instance_id in number
) is 
------------------------------------------------ 
-- Purpose:            This procedure handles the automation of automation steps configured to run automated tests using the Selenium framework. 
--                     The procedure uses a hardcoded test input file (test.xml) which must be attached to the process record. The file is sent to the Selenium webservice for test execution. 
-- Input/Output:       p_wf_task_instance_id: ID of the workflow task instance holding the automation 
-- Version:            1.0, 2019-06-10 
-- Changes:            1.0, Created (PSP) 
------------------------------------------------  
    v_screenshotfolder   varchar2(40) := 'Screenshots' || to_char(current_date, 'DDMONYYYY HH24MISS');
    v_screenshotfiletype varchar2(20) := '.png';
    v_testreportname     varchar2(20) := '/test.xml';
    v_master_id          number;
    v_master_rev         number;
    v_url                varchar2(4000);
    v_test               clob;
    v_xml                clob;
    v_folder             varchar2(4000);
    v_result             clob;
    v_blob               blob;
    v_template_id        number;
    v_template_filename  varchar2(255);
    v_json               json_object_t;
    v_screenshot_json    json_object_t;
    v_screenshots        json_array_t;
    v_screenshot_base64  clob;
    v_screenshot_blob    blob;
    v_screenshot_label   varchar2(255);
begin
    dbms_lob.createtemporary(v_test, false);
    dbms_lob.createtemporary(v_result, false);
    dbms_lob.createtemporary(v_blob, false);
    dbms_lob.createtemporary(v_xml, false); 
  -- Get Template ID for test reports (HARDCODED TO 'Test Report') 
    begin
        select
            id,
            filename
        into
            v_template_id,
            v_template_filename
        from
            gom_templates
        where
            template_name = 'Test Report';

    exception
        when no_data_found then
            null;
    end;

    begin
        select
            wf_task_processrecordid,
            process_record_revision
        into
            v_master_id,
            v_master_rev
        from
            gom_wf_task_instance
        where
            wf_task_instance_id = p_wf_task_instance_id;

    end; 
  -- HARDCODED to use test.xml attachment 
    v_url := aws_url_encode(gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                            || '/'
                            || get_unique_key(v_master_id, v_master_rev) || v_testreportname);

    if v_url is not null then
        begin
            null;--  v_xml := gom_s3_getobject(v_url); 
        end;
    end if;
    if v_xml is not null then
        begin 
        -- ENABLE TO DEBUG JSON WIRE SENT TO WEBSERVICE 
        -- gom_write_log('GOM_RUNTEST_BOT - Debug JSON Wire input' || GOM_XML_TO_WIREJSON(v_xml)); 
            v_result := gom_selenium_ws(gom_xml_to_wirejson(v_xml));
            gom_write_log(gom_xml_to_wirejson(v_xml));
        end;
    end if;

    if
        v_result is not null
        and v_template_id is not null
    then
        v_blob := gom_merge_word(v_template_id, v_result); 
    -- Upload attachments (screenshots) 
        v_json := json_object_t(v_result);
        v_screenshots := v_json.get_array('screenshots');
        v_folder := aws_url_encode(gom_get_common_profile_value('S3 Integration', 'S3_PROCESSREC_FOLDER')
                                   || '/'
                                   || get_unique_key(v_master_id, v_master_rev)
                                   || '/'
                                   || v_screenshotfolder || '/'); 
    -- gom_write_log(v_folder); 
    -- GOM_CREATE_S3_FOLDER(v_folder); 
        for i in 0..v_screenshots.get_size - 1 loop
            v_screenshot_json := treat(v_screenshots.get(i) as json_object_t);
            v_screenshot_base64 := v_screenshot_json.get_clob('base64');
            v_screenshot_label := v_screenshot_json.get_clob('label');
            v_screenshot_blob := apex_web_service.clobbase642blob(v_screenshot_base64);
            gom_upload_s3_object_blob(v_screenshot_blob,
                                      to_char(current_date, 'DD-MON-YYYY HH24:MI:SS')
                                      || ' '
                                      || v_screenshot_label
                                      || v_screenshotfiletype,
                                      v_folder);

        end loop;

        gom_upload_s3_template(v_blob,
                               to_char(current_date, 'DD-MON-YYYY HH24:MI:SS')
                               || v_template_filename,
                               v_master_id,
                               v_master_rev); 
  -- Complete wf step and move to next 
        gom_complete_wf_step_bot(p_wf_task_instance_id);
    else
        gom_write_log('ERROR: Unable to generate test report for record '
                      || v_master_id || '. Please check that a Test Report template is available, and that a test XML file is attached to the process record.'
                      );
    end if;

exception
    when others then
        gom_write_log('ERROR: GOM_RUNTEST_BOT: Unable to generate test report for record '
                      || v_master_id
                      || '. Please check that a Test Report template is available, and that a test XML file is attached to the process record. ' || sqlerrm
                      );
end;
/

