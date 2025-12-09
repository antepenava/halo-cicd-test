-- liquibase formatted sql
-- changeset HALO:1764243459534 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_exp_xlsx_lv.sql
-- sqlcl_snapshot src/database/halo/functions/gom_exp_xlsx_lv.sql:null:9ae7a77e351069e5ee23c709e62ee404608c443e:create

create or replace function halo.gom_exp_xlsx_lv (
    p_lv_list in varchar2
) return blob is 
--------------------------------------------------------------------------
-- Purpose:           This function generates an Excel export blob for a list of ref ids.   
-- Input/Output:      p_lv_list: List of GOM_LV REFID (separated by :)
-- Changes:           1.0, 2023-01-02, JD: Created 
--------------------------------------------------------------------------
    l_blob      blob;
    l_sql       varchar2(4000);
    l_sheet     pls_integer;
    l_toc_sheet pls_integer;
begin
    xlsx_builder_pkg.clear_workbook;
    l_sheet := xlsx_builder_pkg.new_sheet('TOC');
    l_toc_sheet := l_sheet;
    xlsx_builder_pkg.cell(1,
                          1,
                          'Table of Content',
                          p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                                                p_bold     => true,
                                                                p_fontsize => 12),
                          p_sheet  => l_toc_sheet);

    xlsx_builder_pkg.cell(1,
                          3,
                          'LV_REFID',
                          p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                                                p_bold     => true,
                                                                p_fontsize => 10),
                          p_fillid => xlsx_builder_pkg.get_fill('solid', 'EEEEEE'),
                          p_sheet  => l_toc_sheet);

    xlsx_builder_pkg.cell(2,
                          3,
                          'LV Name',
                          p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                                                p_bold     => true,
                                                                p_fontsize => 10),
                          p_fillid => xlsx_builder_pkg.get_fill('solid', 'EEEEEE'),
                          p_sheet  => l_toc_sheet);

    xlsx_builder_pkg.cell(3,
                          3,
                          'Sheet Name',
                          p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                                                p_bold     => true,
                                                                p_fontsize => 10),
                          p_fillid => xlsx_builder_pkg.get_fill('solid', 'EEEEEE'),
                          p_sheet  => l_toc_sheet);

    xlsx_builder_pkg.cell(4,
                          3,
                          'Description',
                          p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                                                p_bold     => true,
                                                                p_fontsize => 10),
                          p_fillid => xlsx_builder_pkg.get_fill('solid', 'EEEEEE'),
                          p_sheet  => l_toc_sheet);

    xlsx_builder_pkg.set_column_width(
        p_col   => 1,
        p_width => 35,
        p_sheet => l_toc_sheet
    );

    xlsx_builder_pkg.set_column_width(
        p_col   => 2,
        p_width => 35,
        p_sheet => l_toc_sheet
    );

    xlsx_builder_pkg.set_column_width(
        p_col   => 3,
        p_width => 35,
        p_sheet => l_toc_sheet
    );

    xlsx_builder_pkg.set_column_width(
        p_col   => 4,
        p_width => 50,
        p_sheet => l_toc_sheet
    );

    xlsx_builder_pkg.defined_name_halo(
        p_tl_col     => 1,
        p_tl_row     => 1,
        p_br_col     => 1,
        p_br_row     => 1,
        p_name       => '_TOC',
        p_sheet_name => 'TOC',
        p_sheet      => l_toc_sheet
    );

    for z in (
        select
            lv.lv_charval1 l_refname,
            reflist.l_refid,
            lv.lv_requirement
        from
            (
                select
                    column_value l_refid
                from
                    table ( apex_string.split(p_lv_list, ':') )
            )      reflist,
            gom_lv lv
        where
                reflist.l_refid = lv.lv_numval1
            and lv.lv_refid = 15
    ) loop
        l_sql := get_gom_lv_sql(z.l_refid);
        l_sheet := xlsx_builder_pkg.new_sheet(substr(z.l_refid
                                                     || '-'
                                                     || regexp_replace(z.l_refname, '[^0-9A-Za-z]', ''),
                                                     1,
                                                     30));

        xlsx_builder_pkg.query2sheet_halo(
            p_sql          => l_sql,
            p_sheet_header => z.l_refname,
            p_sheet_footer => 'CONFIDENTIAL'
                              || chr(13)
                              || chr(10)
                              || 'Report generated on '
                              || to_date(sysdate, 'dd-Mon-yyyy'),
            p_sheet        => l_sheet
        );

        xlsx_builder_pkg.defined_name_halo(
            p_tl_col     => 1,
            p_tl_row     => 1,
            p_br_col     => 1,
            p_br_row     => 1
                        --,p_name => '_'||replace(substr(z.L_REFID||z.L_REFNAME,1,31),' ','')
            ,
            p_name       => '_'
                      || substr(z.l_refid
                                || regexp_replace(z.l_refname, '[^0-9A-Za-z]', ''),
                                1,
                                30)
                        --,p_sheet_name => substr(z.L_REFID||'-'||z.L_REFNAME,1,31)
                                ,
            p_sheet_name => substr(z.l_refid
                                   || '-'
                                   || regexp_replace(z.l_refname, '[^0-9A-Za-z]', ''),
                                   1,
                                   30),
            p_sheet      => l_sheet
        );

        xlsx_builder_pkg.hyperlink(
            p_col   => 1,
            p_row   => 2,
            p_url   => '#_TOC',
            p_value => 'Back to TOC',
            p_sheet => l_sheet
        );

        xlsx_builder_pkg.cell(
            p_col    => 1,
            p_row    => l_sheet + 2,
            p_value  => z.l_refid,
            p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                                  p_fontsize => 10),
            p_sheet  => l_toc_sheet
        );

        xlsx_builder_pkg.cell(
            p_col    => 2,
            p_row    => l_sheet + 2,
            p_value  => z.l_refname
        --,p_formula => 'HYPERLINK(CONCATENATE("[",MID(CELL("filename"),1,SEARCH("[",CELL("filename"))-1),MID(CELL("filename"),SEARCH("[",CELL("filename"))+1,SEARCH("]",CELL("filename"))-SEARCH("[",CELL("filename"))-1),"]''' 
        --             || substr(z.L_REFID||'-'||z.L_REFNAME,1,31)||'''!A1"),"'||z.L_REFNAME||'")'
        --,p_formula => 'HYPERLINK("#'||'_'||substr(z.L_REFID||REGEXP_REPLACE(z.L_REFNAME, '[^0-9A-Za-z]', ''),1,30)||'","'||z.L_REFNAME ||'")'
            ,
            p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                                  p_fontsize => 10),
            p_sheet  => l_toc_sheet
        );

        xlsx_builder_pkg.hyperlink(
            p_col   => 3,
            p_row   => l_sheet + 2,
            p_url   => '#_'
                     || substr(z.l_refid
                               || regexp_replace(z.l_refname, '[^0-9A-Za-z]', ''),
                               1,
                               30),
            p_value => substr(z.l_refid
                              || '-'
                              || regexp_replace(z.l_refname, '[^0-9A-Za-z]', ''),
                              1,
                              30),
            p_sheet => l_toc_sheet
        );

        xlsx_builder_pkg.cell(
            p_col    => 4,
            p_row    => l_sheet + 2,
            p_value  => z.lv_requirement,
            p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                                  p_fontsize => 10),
            p_sheet  => l_toc_sheet
        );

    end loop;

    xlsx_builder_pkg.cell(1,
                          l_sheet + 5,
                          'CONFIDENTIAL'
                          || chr(13)
                          || chr(10)
                          || 'Report generated on '
                          || to_date(sysdate,
                          'dd-Mon-yyyy'),
                          p_fontid => xlsx_builder_pkg.get_font('Calibri',
                                                                p_bold     => true,
                                                                p_fontsize => 8),
                          p_sheet  => l_toc_sheet);

    l_blob := xlsx_builder_pkg.finish;
    return l_blob;
end;
/

