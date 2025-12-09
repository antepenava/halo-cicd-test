-- liquibase formatted sql
-- changeset HALO:1764324945157 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_print_template_bulk.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_print_template_bulk.sql:null:5634d0b64befccb04436f9a7e909dd69568c499e:create

create or replace procedure halo.gom_print_template_bulk (
    p_process_record_id        in number,
    p_process_record_revision  in number,
    p_template_id              in number,
    p_format                   in varchar2 default 'application/pdf',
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
    p_bulkfolder               in varchar2 default 'GOM_PRINT_TEMPLATE_BULK/',
    p_includingattachments     in number default 0
) is 
  ------------------------------------------------ 
  -- Purpose:           Special version of GOM_PRINT_TEMPLATE - USED FOR BULK PRINTING (BACKEND) OF DOCUMENT TEMPLATE BASED REPORTS - I.E. CIOMS BATCH PRINT
  --                    Note that the p_process_record_id must be the ID of the ICSR - also when printing to templates which are run from child records to the ICSRs (i.e. submission records)
  --                    
  -- Input/Output:      p_bulkFolder: Folder where the generated file(s) are stored
  --                    p_includeAttachments: If 1, then ICSR case attachments are also exported.
  --                    p_process_record_id: ID of the process record 
  --                    p_process_record_revision: Revision of the process record 
  --                    p_template_id: Id of the template to populate with data 
  --                    p_download_locally: if 1, then the file is downloaded locally. Otherwise upload to S3.
  --                    p_placeholder_saved_ir: Name of saved report to use to populate the template. Only one report is currently supported.
  --                    p_is_letter: If 1, the template is assumed to be HTML and the final output is written to the contents field of the master record (for p_process_record_id)
  --                    p_included_parameters_list: list (separated by :) of parameter IDs to include. If blank, all are included
  -- Version:           2.0,  
  -- Changes:           1.0 2023-11-11, Created (PSP) HLP-7075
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
        placeholder_data,
        placeholder_ir_region_id,
        placeholder_ir_page_id,
        placeholder_ir_saved_report,
        id
    from
        gom_template_parameters
    where
        template_id = p_template_id;

    template_clob       clob;
    largeobjjson        clob;
    placeholder_value   clob;
    tmp_narrative_clob  clob;
    debuggeneration     varchar2(4000);
    l_reportfilters     varchar(4000);
    l_file_blob         blob;
    l_template_filename varchar(500);
    l_amount            integer(6) := 32000;
    l_buffer            varchar2(32767);
    l_offset            integer := 1;
    l_length            integer;
    l_reportcriteria    varchar2(4000);
    wordext             varchar2(10) := 'docx';
    pdfext              varchar2(10) := 'pdf';
    l_placeholder       gom_template_parameters.placeholder_data%type;
    l_parent_master_id  number := p_process_record_id; /* Note that this overwrites the parent with the current record ID - this ensures that templates not taylored for running of the 
    ICSR will still work */
    l_err               clob;
    l_template_valid    number;
    l_file_name         varchar2(255) := 'HALOReportExport' || gom_reportexport.nextval;
    l_url               varchar2(10000);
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
            
            -- Process placeholders
            if template_clob is not null then
                for ph in template_placeholders loop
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
                    
                    -- Replace placeholder with dynamic placeholder value 
                    template_clob := replace(template_clob, '{'
                                                            || ph.template_placeholder
                                                            || '}', placeholder_value);

                end loop;
                
                -- Write the content of the template into the contents field of the record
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
                then
                    update gom_e2br3_h
                    set
                        h_1 = template_clob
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

                    begin
                        select
                            l_template_filename
                            || '_'
                            || gm.master_title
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

            if p_filename is null then
                begin
                    select
                        l_template_filename
                        || '_'
                        || gm.master_title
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
                            execute immediate l_placeholder
                            into placeholder_value;
                        exception
                            when no_data_found then
                                placeholder_value := '';
                            when others then
                                placeholder_value := 'Please check SQL in placeholder '
                                                     || placeholder.template_placeholder
                                                     || ' '
                                                     || sqlerrm;
                        end;

                        template_clob := template_clob
                                         || '"'
                                         || to_clob(placeholder.template_placeholder)
                                         || '":"'
                                         || to_clob(placeholder_value)
                                         || '",'; 
            -- Simple Table placeholders (JSON based) - e.g. '{"first_name":"John","last_name":"Doe","phone":"+44546546454"},{"first_name":"Jane","last_name":"Doe","phone":"+445476454"}'; 
                    elsif placeholder.placeholder_type = 4 then
                        begin
                            template_clob := template_clob
                                             || '"'
                                             || to_clob(placeholder.template_placeholder)
                                             || '":['
                                             || to_clob(gom_sql_to_json(l_placeholder))
                                             || '],';

                        exception
                            when others then
                                debuggeneration := debuggeneration
                                                   || ( 'An Unexpected error occured during report generation of the placeholder '
                                                        || placeholder.template_placeholder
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
            begin
                l_file_blob := gom_merge_word(p_template_id, template_clob, p_format, p_template_blob);
            exception
                when others then
                    gom_write_log('ERROR: GOM_PRINT_TEMPLATE - call to gom_merge_word failed: ' || substr(sqlerrm, 1, 2000));
            end; 
            
            
            
            -- Enable to debug (file size < 100 typically means that the DOCXTEMPLATER webservice returned an error) 

            gom_write_log('INFO: GOM_PRINT_TEMPLATE Merge completed - File size: ' || dbms_lob.getlength(l_file_blob));
            gom_write_log('INFO: GOM_PRINT_TEMPLATE Document template populated for record '
                          || p_process_record_id
                          || ' rev. ' || p_process_record_revision); 
            
            -- Error handling
            if dbms_lob.getlength(l_file_blob) = 0 then
                begin
                    download_clob(template_clob, 'GenerationErrors.json');
                    apex_application.stop_apex_engine;
                    dbms_lob.freetemporary(l_file_blob);
                    dbms_lob.freetemporary(template_clob);
                    dbms_lob.freetemporary(largeobjjson);
                exception
                    when others then
                        null;
                end;
             --     objjson); 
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
                    gom_write_log('ERROR: GOM_PRINT_TEMPLATE: Upload to bulk folder for file '
                                  || p_filename
                                  || ' and folder ' || p_bulkfolder);
                    gom_upload_s3_object_blob(
                        p_blobfile => l_file_blob,
                        p_filename => p_filename,
                        p_folder   => p_bulkfolder
                    );
 
                -- Bulk feature - copy other attachments from ICSR to the bulk folder

                    if p_includingattachments = 1 then
                        for s3_file in (
                            select
                                gom_s3_presigned_url(key, 1)    url,
                                substr(key,
                                       instr(key, '/', -1) + 1) label,
                                key
                            from
                                (
                                    select
                                        xt."Key" key
                                    from
                                        dual,
                                        xmltable ( xmlnamespaces ( default 'http://s3.amazonaws.com/doc/2006-03-01/' ),
                                        'ListBucketResult/Contents'
                                                passing ( sys.xmltype.createxml(gom_s3_listobjects(gom_get_common_profile_value('S3 Integration'
                                                , 'S3_PROCESSREC_FOLDER')
                                                                                                   || '/'
                                                                                                   || get_unique_key(p_process_record_id
                                                                                                   ) || '/')) )
                                            columns
                                                "Key" varchar2(4000) path 'Key'
                                        ) xt
                                )
                        ) loop
                            dbms_lob.createtemporary(l_file_blob, false);
                            l_file_blob := gom_download_url_object_blob(p_object_url => s3_file.url);
                            if l_file_blob is not null then
                                gom_upload_s3_object_blob(
                                    p_blobfile => l_file_blob,
                                    p_folder   => p_bulkfolder,
                                    p_filename => p_filename
                                                  || '_ATT_'
                                                  || s3_file.label
                                );
                            end if;

                        end loop;
                    end if;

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
end;
/

