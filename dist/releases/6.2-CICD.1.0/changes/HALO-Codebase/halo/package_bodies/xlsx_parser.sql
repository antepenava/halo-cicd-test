-- liquibase formatted sql
-- changeset HALO:1764324896200 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\xlsx_parser.sql
-- sqlcl_snapshot src/database/halo/package_bodies/xlsx_parser.sql:null:a266aa99c9728f685a3b5a2def70139c8e255473:create

create or replace package body halo.xlsx_parser is

    g_worksheets_path_prefix constant varchar2(14) := 'xl/worksheets/';  
  
    --==================================================================================================================  
    function get_date (
        p_xlsx_date_number in number
    ) return date is
    begin
        return
            case
                when p_xlsx_date_number > 61 then
                    date '1900-01-01' - 2 + p_xlsx_date_number
                else
                    date '1900-01-01' - 1 + p_xlsx_date_number
            end;
    end get_date;  
  
    --==================================================================================================================  
    procedure get_blob_content (
        p_xlsx_name    in varchar2,
        p_xlsx_content in out nocopy blob
    ) is
    begin
        if p_xlsx_name is not null then
            select
                blob_content
            into p_xlsx_content
            from
                apex_application_temp_files
            where
                name = p_xlsx_name;

        end if;
    exception
        when no_data_found then
            null;
    end get_blob_content;  
  
    --==================================================================================================================  
    function extract_worksheet (
        p_xlsx           in blob,
        p_worksheet_name in varchar2
    ) return blob is
        l_worksheet blob;
    begin
        if p_xlsx is null
           or p_worksheet_name is null then
            return null;
        end if;
        l_worksheet := apex_zip.get_file_content(
            p_zipped_blob => p_xlsx,
            p_file_name   => g_worksheets_path_prefix
                           || p_worksheet_name
                           || '.xml'
        );

        if l_worksheet is null then
            raise_application_error(-20000, 'WORKSHEET "'
                                            || p_worksheet_name
                                            || '" DOES NOT EXIST');
        end if;

        return l_worksheet;
    end extract_worksheet;  
  
    --==================================================================================================================  
    procedure extract_shared_strings (
        p_xlsx    in blob,
        p_strings in out nocopy wwv_flow_global.vc_arr2
    ) is
        l_shared_strings blob;
    begin
        l_shared_strings := apex_zip.get_file_content(
            p_zipped_blob => p_xlsx,
            p_file_name   => 'xl/sharedStrings.xml'
        );
        if l_shared_strings is null then
            return;
        end if;
        select
            shared_string
        bulk collect
        into p_strings
        from
            xmltable ( xmlnamespaces ( default 'http://schemas.openxmlformats.org/spreadsheetml/2006/main' ),
            '//si'
                    passing xmltype.createxml(l_shared_strings,
                                              nls_charset_id('AL32UTF8'),
                                              null)
                columns
                    shared_string clob path 't/text()'
            );

    exception
        when others then
            raise_application_error(-20000, 'Extraction of text columns failed. ' || sqlerrm);
    end extract_shared_strings;  
  
    --==================================================================================================================  
    procedure extract_date_styles (
        p_xlsx         in blob,
        p_format_codes in out nocopy wwv_flow_global.vc_arr2
    ) is
        l_stylesheet blob;
    begin
        l_stylesheet := apex_zip.get_file_content(
            p_zipped_blob => p_xlsx,
            p_file_name   => 'xl/styles.xml'
        );
        if l_stylesheet is null then
            return;
        end if;
        select
            lower(n.formatcode)
        bulk collect
        into p_format_codes
        from
            xmltable ( xmlnamespaces ( default 'http://schemas.openxmlformats.org/spreadsheetml/2006/main' ),
            '//cellXfs/xf'
                    passing xmltype.createxml(l_stylesheet,
                                              nls_charset_id('AL32UTF8'),
                                              null)
                columns
                    numfmtid number path '@numFmtId'
            ) s,
            xmltable ( xmlnamespaces ( default 'http://schemas.openxmlformats.org/spreadsheetml/2006/main' ),
            '//numFmts/numFmt'
                    passing xmltype.createxml(l_stylesheet,
                                              nls_charset_id('AL32UTF8'),
                                              null)
                columns
                    formatcode varchar2(255) path '@formatCode',
                    numfmtid number path '@numFmtId'
            ) n
        where
            s.numfmtid = n.numfmtid (+);

    exception
        when others then
            raise_application_error(-20000, 'Extraction of date columns failed. ' || sqlerrm);
    end extract_date_styles;  
  
    --==================================================================================================================  
    function convert_ref_to_col# (
        p_col_ref in varchar2
    ) return pls_integer is
        l_colpart  varchar2(10);
        l_linepart varchar2(10);
    begin
        l_colpart := replace(
            translate(p_col_ref, '1234567890', '__________'),
            '_'
        );
        if length(l_colpart) = 1 then
            return ascii(l_colpart) - 64;
        else
            return ( ascii(substr(l_colpart, 1, 1)) - 64 ) * 26 + ( ascii(substr(l_colpart, 2, 1)) - 64 );
        end if;

    end convert_ref_to_col#;  
  
    --==================================================================================================================  
    procedure reset_row (
        p_parsed_row in out nocopy xlsx_row_t
    ) is
    begin  
        -- reset row   
        p_parsed_row.col01 := null;
        p_parsed_row.col02 := null;
        p_parsed_row.col03 := null;
        p_parsed_row.col04 := null;
        p_parsed_row.col05 := null;
        p_parsed_row.col06 := null;
        p_parsed_row.col07 := null;
        p_parsed_row.col08 := null;
        p_parsed_row.col09 := null;
        p_parsed_row.col10 := null;
        p_parsed_row.col11 := null;
        p_parsed_row.col12 := null;
        p_parsed_row.col13 := null;
        p_parsed_row.col14 := null;
        p_parsed_row.col15 := null;
        p_parsed_row.col16 := null;
        p_parsed_row.col17 := null;
        p_parsed_row.col18 := null;
        p_parsed_row.col19 := null;
        p_parsed_row.col20 := null;
        p_parsed_row.col21 := null;
        p_parsed_row.col22 := null;
        p_parsed_row.col23 := null;
        p_parsed_row.col24 := null;
        p_parsed_row.col25 := null;
        p_parsed_row.col26 := null;
        p_parsed_row.col27 := null;
        p_parsed_row.col28 := null;
        p_parsed_row.col29 := null;
        p_parsed_row.col30 := null;
        p_parsed_row.col31 := null;
        p_parsed_row.col32 := null;
        p_parsed_row.col33 := null;
        p_parsed_row.col34 := null;
        p_parsed_row.col35 := null;
        p_parsed_row.col36 := null;
        p_parsed_row.col37 := null;
        p_parsed_row.col38 := null;
        p_parsed_row.col39 := null;
        p_parsed_row.col40 := null;
        p_parsed_row.col41 := null;
        p_parsed_row.col42 := null;
        p_parsed_row.col43 := null;
        p_parsed_row.col44 := null;
        p_parsed_row.col45 := null;
        p_parsed_row.col46 := null;
        p_parsed_row.col47 := null;
        p_parsed_row.col48 := null;
        p_parsed_row.col49 := null;
        p_parsed_row.col50 := null;
    end reset_row;  
  
    --==================================================================================================================  
    procedure parse (
        p_xlsx_name          in varchar2 default null,
        p_xlsx_content       in blob default null,
        p_worksheet_name     in varchar2 default 'sheet1',
        p_max_rows           in number default 1000000,
        p_collection_id      in number,
        p_dl_id              in number,
        p_child1             in varchar2,
        p_child2             in varchar2,
        p_child3             in varchar2,
        p_child4             in varchar2,
        p_child5             in varchar2,
        p_child6             in varchar2,
        p_child7             in varchar2,
        p_child8             in varchar2,
        p_child9             in varchar2,
        p_child10            in varchar2,
        p_child11            in varchar2,
        p_child12            in varchar2,
        p_child13            in varchar2,
        p_child14            in varchar2,
        p_child15            in varchar2,
        p_child16            in varchar2,
        p_child17            in varchar2,
        p_child18            in varchar2,
        p_child19            in varchar2,
        p_child20            in varchar2,
        p_organization       in varchar2,
        p_product            in varchar2,
        p_territory          in varchar2,
        p_study              in varchar2,
        p_title              in varchar2,
        p_type               in varchar2,
        p_type_fixed         in varchar2,
        p_organization_fixed in varchar2,
        p_workflow_parent    in varchar2,
        p_parent             in varchar2,
        p_due                in varchar2,
        p_workflow           number,
        p_unique_id_1        in varchar2,
        p_unique_id_2        in varchar2,
        p_unique_id_3        in varchar2,
        p_source_id          in varchar2,
        p_parent_source_id   in varchar2,
        p_description        in varchar2
    ) is

        l_worksheet       blob;
        l_xlsx_content    blob;
        l_css             varchar2(1000);
        l_css_count       number;
        l_shared_strings  wwv_flow_global.vc_arr2;
        l_format_codes    wwv_flow_global.vc_arr2;
        l_parsed_row      xlsx_row_t;
        l_value           varchar2(32767);
        l_stringvalue     varchar2(32767);
        l_line#           pls_integer := 0;
        l_real_col#       pls_integer;
        l_row_has_content boolean := false;
    begin
        if p_xlsx_content is null then
            get_blob_content(p_xlsx_name, l_xlsx_content);
            halo_db_logger.write_log('Core',
                                     'HALO',
                                     'XLSX_PARSER',
                                     'PARSE',
                                     1,
                                     'INFO: XLSX_PARSER: Formatting Excel: '
                                     || p_xlsx_name
                                     || '. Size: '
                                     || dbms_lob.getlength(l_xlsx_content));

            gom_format_excel(
                p_excel_blob           => l_xlsx_content,
                p_formattet_excel_blob => l_xlsx_content
            );
            halo_db_logger.write_log('Core',
                                     'HALO',
                                     'XLSX_PARSER',
                                     'PARSE',
                                     1,
                                     'INFO: XLSX_PARSER: Formatting complete for Excel: '
                                     || p_xlsx_name
                                     || '. Size: '
                                     || dbms_lob.getlength(l_xlsx_content));

        else
            l_xlsx_content := p_xlsx_content;
        end if;

        if l_xlsx_content is null then
            halo_db_logger.write_log('Core', 'HALO', 'XLSX_PARSER', 'PARSE', 4,
                                     'ERROR: XLSX_PARSER: Unable to get Excel content - exiting..');
            return;
        end if;

        l_worksheet := extract_worksheet(
            p_xlsx           => l_xlsx_content,
            p_worksheet_name => p_worksheet_name
        );
        extract_shared_strings(
            p_xlsx    => l_xlsx_content,
            p_strings => l_shared_strings
        );
        extract_date_styles(
            p_xlsx         => l_xlsx_content,
            p_format_codes => l_format_codes
        );
        l_parsed_row.line# := 1;
  
        -- the actual XML parsing starts here  
        for i in (
            select
                r.xlsx_row,
                c.xlsx_col#,
                c.xlsx_col,
                c.xlsx_col_type,
                c.xlsx_col_style,
                c.xlsx_val,
                c.xlsx_valstr
            from
                xmltable ( xmlnamespaces ( default 'http://schemas.openxmlformats.org/spreadsheetml/2006/main' ),
                '//row'
                        passing xmltype.createxml(l_worksheet,
                                                  nls_charset_id('AL32UTF8'),
                                                  null)
                    columns
                        xlsx_row number path '@r',
                        xlsx_cols xmltype path '.'
                ) r,
                xmltable ( xmlnamespaces ( default 'http://schemas.openxmlformats.org/spreadsheetml/2006/main' ),
                '//c'
                        passing r.xlsx_cols
                    columns
                        xlsx_col# for ordinality,
                        xlsx_col varchar2(15) path '@r',
                        xlsx_col_type varchar2(15) path '@t',
                        xlsx_col_style varchar2(15) path '@s',
                        xlsx_val clob path 'v/text()',
                        xlsx_valstr clob path 'is/t/text()'
                ) c
            where
                p_max_rows is null
                or r.xlsx_row <= p_max_rows
        ) loop
            if mod(l_line#, 100) = 0 then
                commit;
            end if;
            l_stringvalue := i.xlsx_val;
            if i.xlsx_col_type = 's' then
                if l_shared_strings.exists(l_stringvalue + 1) then
                    l_value := l_shared_strings(l_stringvalue + 1);
                else
                    l_value := '[Data Error: N/A]';
                end if;
            elsif i.xlsx_col_type = 'inlineStr' then
                l_value := i.xlsx_valstr;
                    -- Add extract carriage return (this is removed by the Excel formatter)
                l_value := replace(l_value,
                                   chr(10)
                                   || chr(13));

            else
                if
                    l_format_codes.exists(i.xlsx_col_style + 1)
                    and (
                        instr(
                            l_format_codes(i.xlsx_col_style + 1),
                            'd'
                        ) > 0
                        and instr(
                            l_format_codes(i.xlsx_col_style + 1),
                            'm'
                        ) > 0
                    )
                then
                    l_value := to_char(
                        get_date(l_stringvalue),
                        c_date_format
                    );
                else
                    l_value := l_stringvalue;
                end if;
            end if;

        pragma inline ( convert_ref_to_col#, 'YES' );
            l_real_col# := convert_ref_to_col#(i.xlsx_col);
            if l_real_col# between 1 and 50 then
                l_row_has_content := true;
            end if;  
            
            -- We have started a new row - write previous row
            if i.xlsx_col# = 1 then
                if l_line# > 1 then 
            
                    ---------------------------- 
                    -- Write line 
                    ---------------------------- 
                    insert into gom_data_loader_staging (
                        loadid,
                        id,
                        c001,
                        c002,
                        c003,
                        c004,
                        c005,
                        c006,
                        c007,
                        c008,
                        c009,
                        c010,
                        c011,
                        c012,
                        c013,
                        c014,
                        c015,
                        c016,
                        c017,
                        c018,
                        c019,
                        c020,
                        c021,
                        c022,
                        c023,
                        c024,
                        c025,
                        c026,
                        c027,
                        c028,
                        c029,
                        c030,
                        c031,
                        c032,
                        c033,
                        c034,
                        c035,
                        c036,
                        c037,
                        c038,
                        c039,
                        c040
                    ) values ( p_collection_id,
                               p_dl_id,
                               l_line#,
                               nvl(p_organization, p_organization_fixed),
                               l_parsed_row.col03,
                               l_parsed_row.col04,
                               l_parsed_row.col05,
                               l_parsed_row.col06,
                               nvl(l_parsed_row.col07, p_type_fixed),
                               l_parsed_row.col08,
                               p_workflow_parent,
                               l_parsed_row.col10,
                               l_parsed_row.col11,
                               l_parsed_row.col12,
                               l_parsed_row.col13,
                               l_parsed_row.col14,
                               l_parsed_row.col15,
                               l_parsed_row.col16,
                               l_parsed_row.col17,
                               l_parsed_row.col18,
                               l_parsed_row.col19,
                               l_parsed_row.col20,
                               l_parsed_row.col21,
                               l_parsed_row.col22,
                               l_parsed_row.col23,
                               l_parsed_row.col24,
                               l_parsed_row.col25,
                               l_parsed_row.col26,
                               l_parsed_row.col27,
                               l_parsed_row.col28,
                               l_parsed_row.col29,
                               l_parsed_row.col30,
                               l_css,
                               null,
                               l_parsed_row.col33,
                               l_parsed_row.col34,
                               l_parsed_row.col35,
                               l_parsed_row.col36,
                               l_parsed_row.col37,
                               l_parsed_row.col38,
                               null,
                               null );   
            
                    ---------------------------- 
                    -- End write line 
                    ----------------------------
                end if;

                l_line# := l_line# + 1;
                reset_row(l_parsed_row);
                l_parsed_row.line# := l_line#;
            end if;  -- End new row

            case  
                -- Unique IDs 
                when 'col' || l_real_col# = p_unique_id_1 then
                    l_parsed_row.col33 := l_value;
                when 'col' || l_real_col# = p_unique_id_2 then
                    l_parsed_row.col34 := l_value;
                when 'col' || l_real_col# = p_unique_id_3 then
                    l_parsed_row.col35 := l_value;
                else
                    null;
            end case;
                 
            -- Child forms 

            case
                when 'col' || l_real_col# = p_child1 then
                    l_parsed_row.col11 := l_value;
                when 'col' || l_real_col# = p_child2 then
                    l_parsed_row.col12 := l_value;
                when 'col' || l_real_col# = p_child3 then
                    l_parsed_row.col13 := l_value;
                when 'col' || l_real_col# = p_child4 then
                    l_parsed_row.col14 := l_value;
                when 'col' || l_real_col# = p_child5 then
                    l_parsed_row.col15 := l_value;
                when 'col' || l_real_col# = p_child6 then
                    l_parsed_row.col16 := l_value;
                when 'col' || l_real_col# = p_child7 then
                    l_parsed_row.col17 := l_value;
                when 'col' || l_real_col# = p_child8 then
                    l_parsed_row.col18 := l_value;
                when 'col' || l_real_col# = p_child9 then
                    l_parsed_row.col19 := l_value;
                when 'col' || l_real_col# = p_child10 then
                    l_parsed_row.col20 := l_value;
                when 'col' || l_real_col# = p_child11 then
                    l_parsed_row.col21 := l_value;
                when 'col' || l_real_col# = p_child12 then
                    l_parsed_row.col22 := l_value;
                when 'col' || l_real_col# = p_child13 then
                    l_parsed_row.col23 := l_value;
                when 'col' || l_real_col# = p_child14 then
                    l_parsed_row.col24 := l_value;
                when 'col' || l_real_col# = p_child15 then
                    l_parsed_row.col25 := l_value;
                when 'col' || l_real_col# = p_child16 then
                    l_parsed_row.col26 := l_value;
                when 'col' || l_real_col# = p_child17 then
                    l_parsed_row.col27 := l_value;
                when 'col' || l_real_col# = p_child18 then
                    l_parsed_row.col28 := l_value;
                when 'col' || l_real_col# = p_child19 then
                    l_parsed_row.col29 := l_value;
                when 'col' || l_real_col# = p_child20 then
                    l_parsed_row.col30 := l_value;
                else
                    null;
            end case;    
            
                -- Master form items

            case
                when 'col' || l_real_col# = p_title then
                    l_parsed_row.col06 := l_value;
                when 'col' || l_real_col# = p_product then
                    l_parsed_row.col03 := l_value;
                when 'col' || l_real_col# = p_territory then
                    l_parsed_row.col04 := l_value;
                when 'col' || l_real_col# = p_study then
                    l_parsed_row.col05 := l_value;
                when 'col' || l_real_col# = p_type then
                    l_parsed_row.col07 := l_value;
                when 'col' || l_real_col# = p_parent then
                    l_parsed_row.col08 := l_value;
                when 'col' || l_real_col# = p_workflow_parent then
                    l_parsed_row.col09 := l_value;
                when 'col' || l_real_col# = p_due then
                    l_parsed_row.col10 := l_value;
                when 'col' || l_real_col# = p_source_id then
                    l_parsed_row.col36 := l_value;
                when 'col' || l_real_col# = p_parent_source_id then
                    l_parsed_row.col37 := l_value;
                when 'col' || l_real_col# = p_description then
                    l_parsed_row.col38 := l_value;
                else
                    null;
            end case;

        end loop;  
         
        ---------------------------- 
        -- Write final line 
        ---------------------------- 

        if l_line# > 1 then
            insert into gom_data_loader_staging (
                loadid,
                id,
                c001,
                c002,
                c003,
                c004,
                c005,
                c006,
                c007,
                c008,
                c009,
                c010,
                c011,
                c012,
                c013,
                c014,
                c015,
                c016,
                c017,
                c018,
                c019,
                c020,
                c021,
                c022,
                c023,
                c024,
                c025,
                c026,
                c027,
                c028,
                c029,
                c030,
                c031,
                c032,
                c033,
                c034,
                c035,
                c036,
                c037,
                c038,
                c039,
                c040
            ) values ( p_collection_id,
                       p_dl_id,
                       l_line#,
                       nvl(p_organization, p_organization_fixed),
                       l_parsed_row.col03,
                       l_parsed_row.col04,
                       l_parsed_row.col05,
                       l_parsed_row.col06,
                       nvl(l_parsed_row.col07, p_type_fixed),
                       l_parsed_row.col08,
                       p_workflow_parent,
                       l_parsed_row.col10,
                       l_parsed_row.col11,
                       l_parsed_row.col12,
                       l_parsed_row.col13,
                       l_parsed_row.col14,
                       l_parsed_row.col15,
                       l_parsed_row.col16,
                       l_parsed_row.col17,
                       l_parsed_row.col18,
                       l_parsed_row.col19,
                       l_parsed_row.col20,
                       l_parsed_row.col21,
                       l_parsed_row.col22,
                       l_parsed_row.col23,
                       l_parsed_row.col24,
                       l_parsed_row.col25,
                       l_parsed_row.col26,
                       l_parsed_row.col27,
                       l_parsed_row.col28,
                       l_parsed_row.col29,
                       l_parsed_row.col30,
                       l_css,
                       null,
                       l_parsed_row.col33,
                       l_parsed_row.col34,
                       l_parsed_row.col35,
                       l_parsed_row.col36,
                       l_parsed_row.col37,
                       l_parsed_row.col38,
                       null,
                       null );

        end if;
        ---------------------------- 
        -- End write line 
        ---------------------------- 

        return;
    exception
        when others then
            raise_application_error(-20000, 'Failed to read data in the Excel file - line: '
                                            || l_line#
                                            || ' for the following reason: '
                                            || sqlerrm);
    end parse;  
  
    --==================================================================================================================  
    function get_worksheets (
        p_xlsx_content in blob default null,
        p_xlsx_name    in varchar2 default null
    ) return apex_t_varchar2
        pipelined
    is
        l_zip_files    apex_zip.t_files;
        l_xlsx_content blob;
    begin
        if p_xlsx_content is null then
            get_blob_content(p_xlsx_name, l_xlsx_content);
        else
            l_xlsx_content := p_xlsx_content;
        end if;

        l_zip_files := apex_zip.get_files(p_zipped_blob => l_xlsx_content);
        for i in 1..l_zip_files.count loop
            if substr(
                l_zip_files(i),
                1,
                length(g_worksheets_path_prefix)
            ) = g_worksheets_path_prefix then
                pipe row ( rtrim(
                    substr(
                        l_zip_files(i),
                        length(g_worksheets_path_prefix) + 1
                    ),
                    '.xml'
                ) );

            end if;
        end loop;

        return;
    end get_worksheets;

end xlsx_parser;
/

