-- liquibase formatted sql
-- changeset HALO:1764324907757 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\aa_temp_shub.sql
-- sqlcl_snapshot src/database/halo/procedures/aa_temp_shub.sql:null:1284a028df8e8e4fa20194fab916d7961e2e2b63:create

create or replace procedure halo.aa_temp_shub (
    p_process_record_id        in number,
    p_process_record_revision  in number,
    p_template_id              in number,
    p_format                   in varchar2 default 'application/msword',
    p_download_locally         in number default 0,
    p_run_backend              in number default 0,
    p_template_blob            in blob default null,
    p_placeholder_saved_ir     in varchar2 default null,
    p_filename                 in varchar2 default null,
    p_workingfolder            in varchar2 default null,
    p_is_letter                in number default 0,
    p_included_parameters_list in varchar2 default null,
    p_is_summary               in number default 0,
    p_is_html                  in number default 0,
    p_is_narrative             in number default 0,
    p_narrative_append         in number default 0,
    p_is_narrative_local       in number default 0
) is 
  ------------------------------------------------ 
  -- Purpose:           Populates a document template with data from the template configuration. To debug this procedure during runtime, add the placeholder {DebugGeneration} in the Word document template. 
  --                    After population the template is uploaded to the attachment folder of the process record or downloaded locally 
  -- Input/Output:      p_process_record_id: ID of the process record 
  --                    p_process_record_revision: Revision of the process record 
  --                    p_template_id: Id of the template to populate with data 
  --                    p_download_locally: if 1, then the file is downloaded locally. Otherwise upload to S3.
  --                    p_placeholder_saved_ir: Name of saved report to use to populate the template. Only one report is currently supported.
  --                    p_is_letter: If 1, the template is assumed to be HTML and the final output is written to the contents field of the master record (for p_process_record_id)
  --                    p_included_parameters_list: list (separated by :) of parameter IDs to include. If blank, all are included
  -- Version:           2.0,  
  -- Changes:           1.0 2018-12-13, Created (PSP) 
  --                    2.0 2019-08-11 (PSP) Added support of document snippets   
  --                    3.0 2020-02-24 (PSP) Updated to allow "/" (division) in SELECT statements. Template name convention updated (HALO 2.2) 
  --                    4.0 2020-08-28 (PSP) added p_run_backend and p_template_blob (HALO 2.3). Added support to addition of placeholder_ir as input parameter. Added p_filename  
  --                    5.0 2020-11-07 (PSP) added p_workingfolder to support upload to Onedrive (HALO 2.3.1)
  --                    6.0 2021-02-24 (PSP) added CLOB support to placeholder values (simple placeholders)
  --                    7.0 2021-11-12 (PSP) added support for letter templates and selectable inclusion criteria (JIRA HLP-14)
  --                    7.1 2021-01-03 (PSP) add to_char on master_notes (due to change of the notes data type) 
  --                    7.2 2022-02-11 (PSP) Added upload / download of error file in case the generated word document has the size 0 
  --                    7.3 2022-05-01 (PSP) Updated to force replacement of APEX style variables (i.e. for p119_master_id)
  --                    7.4 2022-05-24 (PSP) Minor adjustments of error handling. Added Exceptions to the blocks that clear BLOBs (to avoid errors if blobs are empty JIRA HLP-1506)  
  --                    7.5 2023-01-30 (PSP) Updated to allow printing of HTML based templates directly to PDF https://insife.atlassian.net/browse/HLP-3679
  --                    7.6 2023-02-09 (JD)  Updated to to add Auto-narrative generation https://insife.atlassian.net/browse/HLP-3340
  --                    8.0 2024-04-03 (CA) PROCESS_NEXTLEVEL_PARAM  Added support for level2 parameters (HLP-6232).  All parameters prior to this version
  --                                        are considered level1 paramters.  Level2 parameters are paramters defined in the result set of the level1 parameters.
  --                                        Second level parameter have only been implemented for parameter_type = 3, 5 (HTML Letter template) p_is_letter = 1, p_is_summary = 1, p_is_html = 1, p_is_narrative = 1
  --                    8.1 2024-05-16 (CA)  Updated PROCESS_NEXTLEVEL_PARAM to support CLOB input parameter (p2_placeholder_value) HLP-9163.
  --                    8.2, 2024-05-23 (PSP) Updated to ensure proper error handling (throw error) when printing fails https://insife.atlassian.net/browse/HLP-9151
  --                    9.0 2024-09-25 (AJ) p_is_narrative_local = 1 then local narrative will be added for H_1 in H_5_R_1A_NARRATIVE in table GOM_E2BR3_H_5_R . This is clled from page 630.
  --                   10.0 2024-11-29 (GK) - HLP-11228 - added translation on local language field
  --                   11.0 2024-12-27 (HB)  - HLP-11310 - to handle the  special character('\' ,'"') for placeholder_type = 3.
  --                   12.0 2025-01-15 (GK) - HLP-10966 - removed changes done in scope of (version 10.0 - HLP-11228)
  --                   13.0 2025-01-20 (AS) - HLP-8747 - Added regexp_replace(gm.master_title, '[./,]', '') in line 304 and 395 to handle commas , fullstops and "/".
  --                   14.0 2025-02-04 (AA) - HLP-10019 - Added support to replace placeholder value (greater than 32k char).
  ------------------------------------------------ 
-- Retrieve document snippets select in the PRINT tab of the record, and make them available for the document generation - snippets without type are standalone 
    cursor document_snippets is
    select
        '"'
        || master_title
        || '_TITLE":"'
        || master_title
        || '"' snippet
    from
        view_document_snippets
    where
        type is null
        and master_id = p_process_record_id
    union
    select
        '"'
        || master_title
        || '_NOTES":"'
        || to_char(dbms_lob.substr(master_notes, 4000))
        || '"' snippet
    from
        view_document_snippets
    where
        type is null
        and master_id = p_process_record_id
    union
    select
        '"'
        || master_title
        || '_DESCRIPTION":"'
        || master_description
        || '"' snippet
    from
        view_document_snippets
    where
        type is null
        and master_id = p_process_record_id; 

-- Repeting document snippets are part of the same type 
    cursor repeating_document_snippets is
    select distinct
        snippets.type,
        snippets.master_type_id
    from
             gom_process_master gm
        join view_document_snippets snippets on gom_check_multi_val_lov(gm.master_snippets, snippets.master_id) = 1
    where
            gm.master_id = p_process_record_id
        and gm.revision = p_process_record_revision
        and p_process_record_id is not null
        and snippets.type is not null;

    cursor template_placeholders is
    select
        template_placeholder,
        placeholder_type,
        placeholder_level,
        placeholder_data,
        placeholder_ir_region_id,
        placeholder_ir_page_id,
        placeholder_ir_saved_report,
        id
    from
        gom_template_parameters
    where
            template_id = p_template_id
        and nvl(placeholder_level, 1) = 1;   /* Only Level 1 parameters  HLP-6232 */
    template_clob              clob;
    largeobjjson               clob;
    placeholder_value          clob;
    tmp_narrative_clob         clob;
    debuggeneration            varchar2(4000);
    l_reportfilters            varchar(4000);
    l_file_blob                blob;
    l_template_filename        varchar(500);
    l_amount                   integer(6) := 32000;
    l_buffer                   varchar2(32767);
    l_offset                   integer := 1;
    l_length                   integer;
    l_reportcriteria           varchar2(4000);
    wordext                    varchar2(10) := 'docx';
    pdfext                     varchar2(10) := 'pdf';
    l_placeholder              gom_template_parameters.placeholder_data%type;
    l_parent_master_id         number := gom_get_parent_record_id(p_process_record_id);
    l_err                      clob;
    l_template_valid           number;
    l_file_name                varchar2(255) := 'HALOReportExport' || gom_reportexport.nextval;
    l_url                      varchar2(10000);
    l_local_language_code      gom_process_master.local_language_code%type;
    v_template_placeholder     varchar2(1000) := ''; -- Placeholder pattern
    v_placeholder_start_pos    integer;
    v_placeholder_end_pos      integer;
    v_placeholder_value_length integer;
    v_template_length          integer;
    v_temp_template_clob       clob := empty_clob();  -- Initialize temp template CLOB

    procedure process_nextlevel_param (
        p2_placeholder_value in out clob,
        p2_placeholder_type  in gom_template_parameters.placeholder_type%type,
        p2_placeholder_level in gom_template_parameters.placeholder_level%type,
        p2_template_id       in gom_template_parameters.id%type,
        p2_process_record_id in number
    ) is
        l_numbsubparamter        integer := 0;
        l_placeholder_value_l2   clob;
        l_placeholder_value_comp clob;
        l_placeholder_l2         gom_template_parameters.placeholder_data%type;
    begin
        dbms_lob.createtemporary(l_placeholder_value_l2, false);
        dbms_lob.createtemporary(l_placeholder_value_comp, false);
        select
            regexp_count(p2_placeholder_value, '\{([^}]+)\}')
        into l_numbsubparamter
        from
            dual;
       -- GOM_WRITE_LOG('INFO: PROCESS_NEXTLEVEL_PARAM: NUMBER OF LEVEL2 PARAMETERS: '  ||  l_numbSubParamter || ' for record ' ||  p_process_record_id);  
        if nvl(l_numbsubparamter, 0) > 0 then
            l_placeholder_value_comp := p2_placeholder_value;
        -- GOM_WRITE_LOG('INFO: PROCESS_NEXTLEVEL_PARAM: Processing LEVEL2 placeholder_value_comp '  || l_placeholder_value_comp || ' for record ' ||  p_process_record_id ); 
            for tp_l2 in (
                select
                    lv2.template_placeholder,
                    lv2.placeholder_type,
                    lv2.placeholder_level,
                    lv2.placeholder_data,
                    lv2.id
                from
                    gom_template_parameters lv2
                where
                        lv2.template_id = p2_template_id
                    and lv2.placeholder_type = p2_placeholder_type
                    and nvl(lv2.placeholder_level, 1) = p2_placeholder_level
                    and '{'
                        || lv2.template_placeholder
                        || '}' in (
                        select
                            halo_clob_util.regexp_substr_clob(p2_placeholder_value, '\{([^}]+)\}', 1, level)
                        from
                            dual
                        connect by
                            level <= l_numbsubparamter
                    )
            ) loop
                if ( gom_validate_select_stmt(tp_l2.placeholder_data) = 1 -- Check for injection or invalid placeholder SQL
                 ) then
                    l_placeholder_l2 := tp_l2.placeholder_data;
                    l_placeholder_l2 := replace(l_placeholder_l2, 'v(''P119', 'V(''P119');
                    l_placeholder_l2 := replace(l_placeholder_l2, 'V(''P119_MASTER_ID'')', p_process_record_id);
                    l_placeholder_l2 := replace(l_placeholder_l2, 'V(''P119_PARENT_RECORD_ID'')', l_parent_master_id);
                    l_placeholder_l2 := replace(l_placeholder_l2, 'V(''P119_REVISION'')', p_process_record_revision);
                    l_placeholder_l2 := replace(l_placeholder_l2, 'V(''P119_MASTER_TITLE'')', '');
                    begin
                        execute immediate l_placeholder_l2
                        into l_placeholder_value_l2;
                        l_placeholder_value_comp := replace(l_placeholder_value_comp, '{'
                                                                                      || tp_l2.template_placeholder
                                                                                      || '}', l_placeholder_value_l2);

                    exception
                        when no_data_found then
                            l_placeholder_value_l2 := '';
                        when others then
                            l_placeholder_value_comp := 'ERROR:  PROCESS_NEXTLEVEL_PARAM: Please check SQL in level 2 placeholder '
                                                        || tp_l2.template_placeholder
                                                        || ' '
                                                        || sqlerrm;
                    end;

                end if;
            end loop;

            p2_placeholder_value := l_placeholder_value_comp;
        end if;  -- l_numbSubParamter
    end;  /* END OF  PROCESS_NEXTLEVEL_PARAM */

/* MAIN Procedure */
begin          
    -- create temporary large object to holde template data 
    dbms_lob.createtemporary(l_file_blob, false);
    dbms_lob.createtemporary(template_clob, false);
    dbms_lob.createtemporary(largeobjjson, false);
    select
        count(1)
    into l_template_valid
    from
        gom_templates
    where
        id = p_template_id;

    gom_write_log('AK p_is_html  - '
                  || p_is_html
                  || 'p_is_letter - ' || p_is_letter);
    if l_template_valid <> 1 then
        gom_write_log('ERROR: GOM_PRINT_TEMPLATE - Error printing template. Template ID '
                      || p_template_id || ' is not configured - please check your document templates!');
    elsif p_is_letter = 1
    or p_is_summary = 1
    or p_is_html = 1
    or p_is_narrative = 1 then 
    -------------------------------------
    -- HTML template logic
    -------------------------------------
        begin
            select
                to_clob(template)
            into template_clob
            from
                gom_templates
            where
                id = p_template_id;

            gom_write_log('AK template_clob before placeholder '
                          || template_clob
                          || ', template ID: '
                          || p_template_id
                          || ', l_local_language_code: ' || l_local_language_code); 

            -- Process placeholders
            if template_clob is not null then
                for ph in template_placeholders loop

                -- GOM_WRITE_LOG('INFO: GOM_PRINT_TEMPLATE: Processing placeholder ' || ph.template_placeholder || ' for record ' || p_process_record_id ); 

                    placeholder_value := '';
                    dbms_lob.createtemporary(placeholder_value, false);
                    v_temp_template_clob := empty_clob();
                    dbms_lob.createtemporary(v_temp_template_clob, false);
                     -- Check for injection or invalid placeholder SQL
                    if
                        p_included_parameters_list is not null
                        and gom_check_multi_val_lov(p_included_parameters_list, ph.id) = 0
                    then

                        -- Parameter is not selected - leave blank to remove the placeholder in the template
                        placeholder_value := ''; 

                    -- Process dynamic placeholder 
                    elsif gom_validate_select_stmt(ph.placeholder_data) = 1 then
                        l_placeholder := ph.placeholder_data;
                        l_placeholder := replace(l_placeholder, 'v(''P119', 'V(''P119');
                        l_placeholder := replace(l_placeholder, 'V(''P119_MASTER_ID'')', p_process_record_id);
                        l_placeholder := replace(l_placeholder, 'V(''P119_PARENT_RECORD_ID'')', l_parent_master_id);
                        l_placeholder := replace(l_placeholder, 'V(''P119_REVISION'')', p_process_record_revision);
                        l_placeholder := replace(l_placeholder, 'V(''P119_MASTER_TITLE'')', ''); 

                        -- Get placeholder value 
                        begin
                            execute immediate l_placeholder
                            into placeholder_value;

                            /* second level paramters only for parameter type = 3  i.e. single value string */
                            if placeholder_value is not null then
                                process_nextlevel_param(placeholder_value, ph.placeholder_type, 2, p_template_id, p_process_record_id
                                );
                            end if;

                        exception
                            when no_data_found then
                                placeholder_value := null;
                            when others then
                                placeholder_value := ' [Failed to process placeholder '
                                                     || ph.template_placeholder
                                                     || ']';
                        end;

                    else
                        placeholder_value := ' [Failed to process placeholder '
                                             || ph.template_placeholder
                                             || ' - the placeholder SQL is not valid]';
                    end if;

                    v_template_placeholder := '{'
                                              || ph.template_placeholder
                                              || '}';
                    v_placeholder_value_length := nvl(
                        length(placeholder_value),
                        0
                    );
                    v_template_length := length(template_clob);
                    l_amount := 32000; 

                -- Replace placeholder with dynamic placeholder value 
                    if v_placeholder_value_length <= l_amount then
                        begin
                -- Write placeholder_value content <= 32k at a time replace placeholder
                            template_clob := replace(template_clob, v_template_placeholder, placeholder_value);
                        end;
                    else
                        begin 
                -- HLP-10019: ELSE block is written to replace placeholder value (greater than 32k char)
                -- Split the original CLOB into two parts by using template_placeholder in order to append placeholder value

                            l_offset := 1;
                -- Find the position of the placeholder
                            v_placeholder_start_pos := instr(template_clob, v_template_placeholder);
                            v_placeholder_end_pos := v_placeholder_start_pos + length(v_template_placeholder) - 1;

                -- Ensure the placeholder is found before trying to do the replacemnent logic
                            if v_placeholder_start_pos > 0 then
                -- First Part: Append template data into temp template variable till template placeholder
                                l_amount := 25000;
                                while l_offset <= v_placeholder_start_pos loop
                                    if ( ( v_placeholder_start_pos - l_offset ) < l_amount ) then
                                        l_amount := v_placeholder_start_pos - l_offset;
                                    end if;

                                    if l_amount <= 0 then
                                        exit;
                                    end if;
                                    dbms_lob.read(template_clob, l_amount, l_offset, l_buffer);
                                    dbms_lob.writeappend(v_temp_template_clob,
                                                         dbms_lob.getlength(l_buffer),
                                                         l_buffer);
                                    l_offset := l_offset + l_amount;
                                end loop;

                                l_buffer := '';
                                l_offset := 1;
                                l_amount := 25000; 
                -- Second Part: Append placeholder value to temp template after first part
                                while l_offset <= v_placeholder_value_length loop
                                    dbms_lob.read(placeholder_value, l_amount, l_offset, l_buffer);
                                    dbms_lob.writeappend(v_temp_template_clob,
                                                         dbms_lob.getlength(l_buffer),
                                                         l_buffer);
                                    l_offset := l_offset + l_amount;
                                end loop;

                                l_buffer := '';
                                l_amount := 25000;
                                v_placeholder_end_pos := v_placeholder_end_pos + 1; 
                -- Third Part: Append remaning template data into temp template 
                                while v_placeholder_end_pos <= v_template_length loop
                                    dbms_lob.read(template_clob, l_amount, v_placeholder_end_pos, l_buffer);
                                    dbms_lob.writeappend(v_temp_template_clob,
                                                         dbms_lob.getlength(l_buffer),
                                                         l_buffer);
                                    v_placeholder_end_pos := v_placeholder_end_pos + l_amount;
                                end loop;
                -- reset max char limit
                                l_amount := 25000; 

                -- Assign back temp template to original template
                                template_clob := v_temp_template_clob;
                            end if;

                        end;
                    end if;

                    if dbms_lob.istemporary(placeholder_value) = 1 then
                        dbms_lob.freetemporary(placeholder_value);
                    end if;

                    if dbms_lob.istemporary(v_temp_template_clob) = 1 then
                        dbms_lob.freetemporary(v_temp_template_clob);
                    end if;

                end loop;

                -- Write the content of the template into the contents field of the record

                gom_write_log('AK p_is_letter ' || p_is_letter);
                if p_is_letter = 1 then
                    update gom_process_master
                    set
                        master_contents = template_clob
                    where
                            master_id = p_process_record_id
                        and current_revision = 1;

                elsif p_is_summary = 1 then
                    update gom_process_master
                    set
                        master_summary = template_clob
                    where
                            master_id = p_process_record_id
                        and current_revision = 1;

                elsif
                    p_is_narrative = 1
                    and p_narrative_append = 1
                    and p_is_narrative_local = 0
                then
                    select
                        h_1
                    into tmp_narrative_clob
                    from
                        gom_e2br3_h
                    where
                            master_id = p_process_record_id
                        and revision = gom_current_prec_revision(p_process_record_id);

                    if dbms_lob.getlength(tmp_narrative_clob) > 0 then
                        tmp_narrative_clob := tmp_narrative_clob
                                              || chr(10)
                                              || '***APPENDED NARRATIVE***'
                                              || chr(10);

                        dbms_lob.append(tmp_narrative_clob, template_clob);
                        update gom_e2br3_h
                        set
                            h_1 = tmp_narrative_clob
                        where
                                master_id = p_process_record_id
                            and revision = gom_current_prec_revision(p_process_record_id);

                    else
                        update gom_e2br3_h
                        set
                            h_1 = template_clob
                        where
                                master_id = p_process_record_id
                            and revision = gom_current_prec_revision(p_process_record_id);

                    end if;

                elsif
                    p_is_narrative = 1
                    and p_narrative_append = 0
                    and p_is_narrative_local = 0
                then
                    update gom_e2br3_h
                    set
                        h_1 = template_clob
                    where
                            master_id = p_process_record_id
                        and revision = gom_current_prec_revision(p_process_record_id);
              -- Code for local Narrative
                elsif
                    p_is_narrative = 1
                    and p_narrative_append = 1
                    and p_is_narrative_local = 1
                then
                    select
                        h_5_r_1a_narrative
                    into tmp_narrative_clob
                    from
                        gom_e2br3_h_5_r
                    where
                            master_id = p_process_record_id
                        and revision = gom_current_prec_revision(p_process_record_id);

                    if dbms_lob.getlength(tmp_narrative_clob) > 0 then
                        dbms_lob.append(tmp_narrative_clob, template_clob);
                        update gom_e2br3_h_5_r
                        set
                            h_5_r_1a_narrative = tmp_narrative_clob
                        where
                                master_id = p_process_record_id
                            and revision = gom_current_prec_revision(p_process_record_id);

                    else
                        update gom_e2br3_h_5_r
                        set
                            h_5_r_1a_narrative = template_clob
                        where
                                master_id = p_process_record_id
                            and revision = gom_current_prec_revision(p_process_record_id);

                    end if;

                elsif
                    p_is_narrative = 1
                    and p_narrative_append = 0
                    and p_is_narrative_local = 1
                then
                    update gom_e2br3_h_5_r
                    set
                        h_5_r_1a_narrative = template_clob
                    where
                            master_id = p_process_record_id
                        and revision = gom_current_prec_revision(p_process_record_id);                            

                -- Generate and download / upload as PDF
                else
                    if p_filename is null then
                        if l_template_filename is null then
                            begin
                                select
                                    filename
                                into l_template_filename
                                from
                                    gom_templates
                                where
                                    id = p_template_id;

                            exception
                                when no_data_found then
                                    l_template_filename := 'undefined';
                            end;

                        end if;
                    else
                        l_template_filename := p_filename;
                    end if;

                    -- regexp_replace(gm.master_title, '[<./,>]', '') -- This has been used below to remove any commas, fullstops and "/" from the master_title 

                    begin
                        select
                            l_template_filename
                            || '_'
                            || regexp_replace(gm.master_title, '[<./,>]', '')
                            || '_version_'
                            || gm.revision
                            || '_'
                            || to_char(current_date, 'DD-Mon-YYYY')
                            || '.'
                            || pdfext
                        into l_template_filename
                        from
                            gom_process_master gm
                        where
                                gm.master_id = p_process_record_id
                            and gm.revision = p_process_record_revision;

                    exception
                        when others then
                            l_template_filename := 'template.pdf';
                    end;

                    l_template_filename := replace(l_template_filename, '/', '');

                    -- Convert to PDF
                    gom_html_to_pdf(
                        p_html     => template_clob,
                        p_filename => l_template_filename,
                        p_response => l_url,
                        p_error    => l_err
                    );

                    l_file_blob := gom_download_url_object_blob(p_object_url => l_url);
                    if p_download_locally = 1 then 
                    -- Stop page processing   
                        begin
                            begin
                                download_blob(l_file_blob, l_template_filename);
                                apex_application.stop_apex_engine;
                                dbms_lob.freetemporary(l_file_blob);
                                dbms_lob.freetemporary(template_clob);
                                dbms_lob.freetemporary(largeobjjson);
                            exception
                                when others then
                                    null;
                            end;

                        end;
                    elsif p_workingfolder is null then -- S3 upload 
                        if l_file_blob is not null then
                            gom_upload_s3_template(l_file_blob, l_template_filename, p_process_record_id, p_process_record_revision);
                        else
                            gom_write_log('ERROR: GOM_PRINT_TEMPLATE: Nothing to upload to S3 - report not generated');
                        end if;
                    end if;

                    begin
                        dbms_lob.freetemporary(l_file_blob);
                        dbms_lob.freetemporary(template_clob);
                        dbms_lob.freetemporary(largeobjjson);
                    exception
                        when others then
                            null;
                    end;

                end if;

            end if;

        exception
            when others then
                l_err := sqlerrm;
                if p_is_letter = 1
                or p_is_summary = 1 then
                    update gom_process_master
                    set
                        master_contents = 'We could not print the template due to an unexpected error ('
                                          || l_err
                                          || ')'
                    where
                            master_id = p_process_record_id
                        and current_revision = 1;

                    return;
                else
                    raise;
                end if;

        end;
    else 
    -------------------------------------
    -- Non-letter templates
    -------------------------------------
        gom_write_log('INFO: GOM_PRINT_TEMPLATE: Initiated print for record '
                      || p_process_record_id
                      || '. Template ID: ' || p_template_id);
        if p_template_id is not null then 
        -- Template filename (formattet as the following example: [template filename]_[record title]_version [record revision]_dd-Mon-yyyy.docx) 
        -- A special logic is implemented for PSMF records (if a PSMF data is available it is used as the date in the file name instead of the SYS date) 

            if p_filename is null then
                if l_template_filename is null then
                    begin
                        select
                            filename
                        into l_template_filename
                        from
                            gom_templates
                        where
                            id = p_template_id;

                    exception
                        when no_data_found then
                            l_template_filename := 'undefined';
                    end;

                end if;
            else
                l_template_filename := p_filename;
            end if;

            gom_write_log('AK l_template_filename ' || l_template_filename); 

        -- regexp_replace(gm.master_title, '[<./,>]', '') -- This has been used below to remove any commas, fullstops and "/" from the master_title                 
            if p_filename is null then
                begin
                    select
                        l_template_filename
                        || '_'
                        || regexp_replace(gm.master_title, '[<./,>]', '')
                        || '_version_'
                        || gm.revision
                        || '_'
                        || to_char(
                            nvl(gp.psmf_date, current_date),
                            'DD-Mon-YYYY'
                        )
                    into l_template_filename
                    from
                        gom_process_master gm
                        left join gom_psmf           gp on gp.psmf_id = gm.master_id
                                                 and gp.revision = gm.revision
                    where
                            gm.master_id = p_process_record_id
                        and gm.revision = p_process_record_revision;

                exception
                    when others then
                        null; -- Handled below     
                end;
            end if;		

            -- Add file extensions 
            if p_format = 'application/pdf' then
                l_template_filename := l_template_filename
                                       || '.'
                                       || pdfext;
            elsif p_format = 'application/msword' then
                l_template_filename := l_template_filename
                                       || '.'
                                       || wordext;
            else 
                -- Default to word 
                l_template_filename := l_template_filename
                                       || '.'
                                       || wordext;
            end if;

            l_template_filename := replace(l_template_filename, '/', '');
            gom_write_log('INFO: GOM_PRINT_TEMPLATE: Start preparation of snippets for record ' || p_process_record_id); 

        -- Dynamic/repeating snippets - mapped into the document via the type selected on the snippet record 
            for snippet_type in repeating_document_snippets loop -- Loop through snippet groups (types) 
                for snippet in -- Loop through snippets within the group 
                 (
                    select
                        snip,
                        sorting
                    from
                        (
                            select
                                    json_object(
                                        'TITLE' value snippets.master_title,
                                        'DESCRIPTION' value snippets.master_description,
                                        'NOTES' value snippets.master_notes
                                    absent on null)
                                snip,
                                    gom_check_multi_val_lov_order(gm.master_snippets, snippets.master_id) sorting
                            from
                                     gom_process_master gm
                                join view_document_snippets snippets on gom_check_multi_val_lov_order(gm.master_snippets, snippets.master_id
                                ) > 0
                            where
                                    gm.master_id = nvl(
                                        v('P119_MASTER_ID'),
                                        nvl(
                                                                            v('P137_MASTER_ID'),
                                                                            v('P49_MASTER_ID')
                                                                        )
                                    )
                                and gm.current_revision = 1
                                and snippets.master_type_id = snippet_type.master_type_id
                        )
                    order by
                        sorting asc
                ) loop
                    largeobjjson := largeobjjson
                                    || snippet.snip
                                    || ',';
                end loop;

                largeobjjson := trim(trailing ',' from largeobjjson);
                largeobjjson := '"'
                                || to_clob(snippet_type.type)
                                || '":['
                                || to_clob(largeobjjson)
                                || '],';

                dbms_lob.writeappend(template_clob,
                                     dbms_lob.getlength(largeobjjson),
                                     largeobjjson);
                largeobjjson := null;
            end loop; 

        -- Clear temp placeholder 
            largeobjjson := null; 
        -- Document snippets mapped directly (i.e. not via the group / type field) 
            for placeholder in document_snippets loop 
        -- dbms_lob.writeappend(template_clob,dbms_lob.getlength(largeobjjson),largeobjjson); 
                template_clob := to_clob(template_clob)
                                 || to_clob(placeholder.snippet)
                                 || ',';
            end loop;

            gom_write_log('INFO: GOM_PRINT_TEMPLATE: Start preparation of placeholders for record ' || p_process_record_id); 

        --loop through cursor for all placeholders configured for the report template 
            for placeholder in template_placeholders loop 

            -- Reset offset
                l_offset := 1;
                gom_write_log('INFO: GOM_PRINT_TEMPLATE: Processing placeholder '
                              || placeholder.template_placeholder
                              || ' for record ' || p_process_record_id); 

        ------------------------------ 
        -- SECURITY MEASURE: Verify that no calls are made to illegal functions 
        ----------------------------- 
                if ( placeholder.placeholder_type in ( 2 ) -- Interactive report 
                 )
                or ( gom_validate_select_stmt(placeholder.placeholder_data) = 1 -- Check for injection or invalid placeholder SQL
                 ) then
                    l_placeholder := placeholder.placeholder_data;
                    l_placeholder := replace(l_placeholder, 'v(''P119', 'V(''P119');
                    l_placeholder := replace(l_placeholder, 'V(''P119_MASTER_ID'')', p_process_record_id);
                    l_placeholder := replace(l_placeholder, 'V(''P119_PARENT_RECORD_ID'')', l_parent_master_id);
                    l_placeholder := replace(l_placeholder, 'V(''P119_REVISION'')', p_process_record_revision);
                    l_placeholder := replace(l_placeholder, 'V(''P119_MASTER_TITLE'')', ''); 

            ------------------------------ 
            -- Interactive report placeholder types - retrieves the SQL from an Interactive report in HALO including user filters 
                    if placeholder.placeholder_type = 2 then
                        begin
                            begin
                                largeobjjson := gom_get_apex_ir_report_json(placeholder.placeholder_ir_page_id,
                                                                            placeholder.placeholder_ir_region_id,
                                                                            nvl(p_placeholder_saved_ir, placeholder.placeholder_ir_saved_report
                                                                            ));
                            exception
                                when others then
                                    gom_write_log('ERROR: Error in IR generation: gom_get_apex_ir_report_json. ' || substr(sqlerrm, 1
                                    , 2000));
                            end; 
                            -- Enable to debug 
                            -- gom_write_log('INFO: GOM_PRINT_TEMPLATE - IR report content: ' || largeobjjson); 
                            if largeobjjson is not null then
                                largeobjjson := '"'
                                                || to_clob(placeholder.template_placeholder)
                                                || '":['
                                                || to_clob(largeobjjson)
                                                || '],'; 

                            -- Write placeholder content 32k at a time to avoid nummeric error 
                                l_length := dbms_lob.getlength(largeobjjson);
                                if l_length > l_amount then
                                    begin
                                        while l_offset <= l_length loop 
                                                    -- l_buffer := dbms_lob.substr(largeObjJSON, l_amount, l_offset); -- Not used anymore 
                                            dbms_lob.read(largeobjjson, l_amount, l_offset, l_buffer); 
                                                    -- Enable to debug 
                                                    -- gom_write_log('INFO: GOM_PRINT_TEMPLATE - l_buffer loops: ' || l_buffer); 
                                            dbms_lob.writeappend(template_clob,
                                                                 dbms_lob.getlength(l_buffer),
                                                                 l_buffer);
                                            l_offset := l_offset + l_amount;
                                        end loop;

                                    end;
                                else 
                                -- Objects < 32k are written directly 
                                    dbms_lob.writeappend(template_clob,
                                                         dbms_lob.getlength(largeobjjson),
                                                         largeobjjson);
                                end if; 

                                -- Add report criteria element                  
                                begin
                                    begin
                                        l_reportfilters := gom_get_apex_ir_cols_names(
                                            p_page_id     => placeholder.placeholder_ir_page_id,
                                            p_region_name => placeholder.placeholder_ir_region_id,
                                            p_report_name => nvl(p_placeholder_saved_ir, placeholder.placeholder_ir_saved_report)
                                        );
                                    exception
                                        when others then
                                            l_reportfilters := null;
                                    end;

                                    if l_reportfilters is not null then
                                        l_reportcriteria := replace('"Criteria'
                                                                    || placeholder.template_placeholder
                                                                    || '":"'
                                                                    || nvl(l_reportfilters, 'Unable to retrieve report criteria')
                                                                    || '",',
                                                                    chr(10),
                                                                    '\n'); 
                                        -- Add JSON item with report criteria 
                                        dbms_lob.writeappend(template_clob,
                                                             dbms_lob.getlength(l_reportcriteria),
                                                             l_reportcriteria);
                                    end if;

                                end;

                            else
                                debuggeneration := debuggeneration
                                                   || ( 'An Unexpected error occured during retrieval of the Interactive report content for placeholder '
                                                        || placeholder.template_placeholder || '. ' );
                            end if;

                        exception
                            when others then
                                debuggeneration := debuggeneration
                                                   || ( 'An Unexpected error occured during report generation for the placeholder '
                                                        || placeholder.template_placeholder || '. ' );
                                gom_write_log('ERROR: Error in IR generation: ' || sqlerrm);
                        end; 

            -- Parameter (single value) placeholder - e.g. select v('APP_USER') from dual; 
                    elsif placeholder.placeholder_type = 3 then
                        begin
                            gom_write_log('Akash21: placeholder_value : ' || l_placeholder);
                            execute immediate l_placeholder
                            into placeholder_value;
                            gom_write_log('Akash12: placeholder_value : '
                                          || l_placeholder
                                          || ', value: ' || placeholder_value);
                            if placeholder_value is not null then
                                gom_write_log('Akash1: GOM_PRINT_TEMPLATE: (before) placeholder_type = 3;  l_placeholder: '
                                              || l_placeholder
                                              || ', value: ' || placeholder_value);
                                process_nextlevel_param(placeholder_value, placeholder.placeholder_type, 2, p_template_id, p_process_record_id
                                );
                                gom_write_log('Akash2: GOM_PRINT_TEMPLATE: (after) placeholder_type = 3;  l_placeholder: '
                                              || l_placeholder
                                              || ', value: ' || placeholder_value);
                            end if;

                        exception
                            when no_data_found then
                                placeholder_value := '';
                            when others then
                                placeholder_value := 'ERROR: GOM_PRINT_TEMPLATE:  Please check SQL in placeholder '
                                                     || placeholder.template_placeholder
                                                     || ' '
                                                     || sqlerrm;
                        end; 

                        -- HLP- 11310 Below JSON_OBJECT Funtion is added to handle the  special character('\' ,'"')  etc.

                        template_clob := template_clob
                                         || rtrim(
                            ltrim(
                                json_object(
                                    placeholder.template_placeholder value placeholder_value
                                ),
                                '{'
                            ),
                            '}'
                        ) -- to_clob(placeholder_value) 
                                         || ','; 

            -- Simple Table placeholders (JSON based) - e.g. '{"first_name":"John","last_name":"Doe","phone":"+44546546454"},{"first_name":"Jane","last_name":"Doe","phone":"+445476454"}'; 
                    elsif placeholder.placeholder_type = 4 then
                        begin 
                        --    gom_write_log('Akash27: GOM_PRINT_TEMPLATE: (before) placeholder_type = 4; ' || placeholder.template_placeholder || ', '  || ' template_clob: ' || template_clob); 
                            template_clob := template_clob
                                             || '"'
                                             || to_clob(placeholder.template_placeholder)
                                             || '":['
                                             || to_clob(gom_sql_to_json(l_placeholder))
                                             || '],';

                            gom_write_log('Akash30: GOM_PRINT_TEMPLATE: (after) placeholder_type = 4; '
                                          || placeholder.template_placeholder
                                          || ', '
                                          || ' value: ' || dbms_lob.substr(template_clob, 2000, 1));   --CA
                        exception
                            when others then
                                debuggeneration := debuggeneration
                                                   || ( 'An Unexpected error occured during report generation of the placeholder '
                                                        || placeholder.template_placeholder
                                                        || ', '
                                                        || 'placeholder Type '
                                                        || placeholder.placeholder_type
                                                        || '. ' || sqlerrm );
                        end;
                    end if;

                else
                    debuggeneration := debuggeneration
                                       || 'Invalid statement in placeholder. Generation skipped: '
                                       || placeholder.template_placeholder;
                end if;

            end loop;

            gom_write_log('INFO: GOM_PRINT_TEMPLATE: Finalized preparation of JSON - size: ' || dbms_lob.getlength(template_clob)); 

            -- Add information to the standard placeholder elements.  
            template_clob := template_clob
                             || '"DebugGeneration":"'
                             || to_clob(nvl(debuggeneration, 'All placeholders processed'))
                             || '",';

            template_clob := trim(trailing ',' from template_clob);
            template_clob := '{'
                             || template_clob
                             || '}'; 

            -- HLP- 11310 Added addtional block to verify JSON is Valid or not.
            begin
                -- Validate JSON
                apex_json.parse(template_clob);
                gom_write_log('GOM_PRINT_TEMPLATE - Valid JSON: ' || substr(sqlerrm, 1, 2000));
                begin
                    l_file_blob := gom_merge_word(p_template_id, template_clob, p_format, p_template_blob);
                exception
                    when others then
                        gom_write_log('ERROR1: GOM_PRINT_TEMPLATE - call to gom_merge_word failed: ' || substr(sqlerrm, 1, 2000));
                end; 
            -- If exception, JSON is invalid                                
            exception
                when others then
                    -- Handle invalid JSON
                    gom_write_log('ERROR1: GOM_PRINT_TEMPLATE - Invalid JSON: ' || substr(sqlerrm, 1, 2000));
            end;                


            -- Enable to debug (file size < 100 typically means that the DOCXTEMPLATER webservice returned an error) 

            gom_write_log('INFO2: GOM_PRINT_TEMPLATE Merge completed - File size: ' || dbms_lob.getlength(l_file_blob));
            gom_write_log('INFO2: GOM_PRINT_TEMPLATE Document template populated for record '
                          || p_process_record_id
                          || ' rev. ' || p_process_record_revision); 

            -- Error handling
            if dbms_lob.getlength(l_file_blob) = 0 then
                raise_application_error(-20001, 'The generated report is blank - please check your data and template. You can find more details in the Application log.'
                );
            end if;

            if p_download_locally = 1 then 
            -- Stop page processing   
                begin
                    begin
                        download_blob(l_file_blob, l_template_filename);
                        apex_application.stop_apex_engine;
                        dbms_lob.freetemporary(l_file_blob);
                        dbms_lob.freetemporary(template_clob);
                        dbms_lob.freetemporary(largeobjjson);
                    exception
                        when others then
                            null;
                    end;

                end;
            elsif p_workingfolder is null then -- S3 upload 
                if l_file_blob is not null then
                    gom_upload_s3_template(l_file_blob, l_template_filename, p_process_record_id, p_process_record_revision);
                else
                    gom_write_log('ERROR: GOM_PRINT_TEMPLATE: Nothing to upload to S3 - report not generated');
                end if;
            else -- Onedrive upload (working folder)
                if l_file_blob is not null then
                    gom_upload_onedrive_object_blob(
                        p_blob     => l_file_blob,
                        p_folder   => p_workingfolder,
                        p_filename => l_template_filename,
                        p_err      => l_err
                    );

                else
                    gom_write_log('ERROR: GOM_PRINT_TEMPLATE: Nothing to upload to working folder - report not generated');
                end if;
            end if;

            begin
                dbms_lob.freetemporary(v_temp_template_clob);
                dbms_lob.freetemporary(l_file_blob);
                dbms_lob.freetemporary(template_clob);
                dbms_lob.freetemporary(largeobjjson);
            exception
                when others then
                    null;
            end;

        end if;

    end if;

exception
    when others then
        gom_write_log('ERROR: GOM_PRINT_TEMPLATE: Document template population failed for record '
                      || p_process_record_id
                      || ' rev '
                      || p_process_record_revision
                      || '. Debug information: '
                      || debuggeneration
                      || ' Details: ' || substr(sqlerrm, 1, 2000));

        raise; -- It is important to raise errors to the caller - otherwise corrupted templates may move ahead un-noticed.
end;
/

