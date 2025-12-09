-- liquibase formatted sql
-- changeset HALO:1764246436222 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\xlsx_builder_pkg.sql
-- sqlcl_snapshot src/database/halo/package_bodies/xlsx_builder_pkg.sql:null:f462fd46029bdc962cc321da256f70fca57a47e9:create

create or replace package body halo.xlsx_builder_pkg is
   /* Some Naming-conventions
   Prefixes for Datatypes in defined Records-Type-Elements
   vc   VARCHAR2
   nv   NVARCHAR2
   ch   CHAR
   nc   NCHAR
   nn   NUMBER
   pi   PLS_INTEGER
   bi   BINARY_INTEGER
   dt   DATE
   bo   BOOLEAN
   bf   BFILE
   bl   BLOB
   cl   CLOB
   nl   NCLOB
   lo   LONG
   tl   TIMESTAMP (fractional_seconds_precision) WITH LOCAL TIME ZONE
   ts   TIMESTAMP (fractional_seconds_precision)
   tz   TIMESTAMP (fractional_seconds_precision) WITH TIME ZONE
   iv   INTERVAL
        Sample: vc_name VARCHAR2 (10)
   Types-Prefixes
   t_... TYPE
   Types-Suffixes
   ..._rec record
   ..._tab PL/SQL-Table
   */
   /* Types */
    type t_xf_fmt_rec is record (
            pi_numfmtid   pls_integer,
            pi_fontid     pls_integer,
            pi_fillid     pls_integer,
            pi_borderid   pls_integer,
            alignment_rec t_alignment_rec
    );
    type t_col_fmts_tab is
        table of t_xf_fmt_rec index by pls_integer;
    type t_row_fmts_tab is
        table of t_xf_fmt_rec index by pls_integer;
    type t_widths_tab is
        table of number index by pls_integer;
    type t_cell_rec is record (
            nn_value_id  number,
            vc_style_def varchar2(50),
            formula      varchar2(32767 char) := null
    );
    type t_cells_tab is
        table of t_cell_rec index by pls_integer;
    type t_rows_tab is
        table of t_cells_tab index by pls_integer;
    type t_autofilter_rec is record (
            pi_column_start pls_integer,
            pi_column_end   pls_integer,
            pi_row_start    pls_integer,
            pi_row_end      pls_integer
    );
    type t_autofilters_tab is
        table of t_autofilter_rec index by pls_integer;
    type t_hyperlink_rec is record (
            vc_cell varchar2(10),
            vc_url  varchar2(1000)
    );
    type t_hyperlinks_tab is
        table of t_hyperlink_rec index by pls_integer;
    subtype st_author is varchar2(32767 char);
    type t_authors_tab is
        table of pls_integer index by st_author;
    gv_authors_tab t_authors_tab;
    type t_comment_rec is record (
            vc_text      varchar2(32767 char),
            vc_author    st_author,
            pi_row_nr    pls_integer,
            pi_column_nr pls_integer,
            pi_width     pls_integer,
            pi_height    pls_integer
    );
    type t_comments_tab is
        table of t_comment_rec index by pls_integer;
    type t_mergecells_tab is
        table of varchar2(21) index by pls_integer;
    type t_validation_rec is record (
            vc_validation_type  varchar2(10),
            vc_errorstyle       varchar2(32),
            bo_showinputmessage boolean,
            vc_prompt           varchar2(32767 char),
            vc_title            varchar2(32767 char),
            vc_error_title      varchar2(32767 char),
            vc_error_txt        varchar2(32767 char),
            bo_showerrormessage boolean,
            vc_formula1         varchar2(32767 char),
            vc_formula2         varchar2(32767 char),
            bo_allowblank       boolean,
            vc_sqref            varchar2(32767 char)
    );
    type t_validations_tab is
        table of t_validation_rec index by pls_integer;
    type t_sheet_rec is record (
            sheet_rows_tab  t_rows_tab,
            widths_tab_tab  t_widths_tab,
            vc_sheet_name   varchar2(31 char),
            pi_freeze_rows  pls_integer,
            pi_freeze_cols  pls_integer,
            autofilters_tab t_autofilters_tab,
            hyperlinks_tab  t_hyperlinks_tab,
            col_fmts_tab    t_col_fmts_tab,
            row_fmts_tab    t_row_fmts_tab,
            comments_tab    t_comments_tab,
            mergecells_tab  t_mergecells_tab,
            validations_tab t_validations_tab,
            hidden          boolean
    );
    type t_sheets_tab is
        table of t_sheet_rec index by pls_integer;
    type t_numfmt_rec is record (
            pi_numfmtid   pls_integer,
            vc_formatcode varchar2(100)
    );
    type t_numfmts_tab is
        table of t_numfmt_rec index by pls_integer;
    type t_fill_rec is record (
            vc_patterntype varchar2(30),
            vc_fgrgb       varchar2(8)
    );
    type t_fills_tab is
        table of t_fill_rec index by pls_integer;
    type t_cellxfs_tab is
        table of t_xf_fmt_rec index by pls_integer;
    type t_font_rec is record (
            vc_font_name varchar2(100),
            pi_family    pls_integer,
            nn_fontsize  number,
            pi_theme     pls_integer,
            vc_rgb       varchar2(8),
            bo_underline boolean,
            bo_italic    boolean,
            bo_bold      boolean
    );
    type t_fonts_tab is
        table of t_font_rec index by pls_integer;
    type t_border_rec is record (
            vc_top_border    varchar2(17),
            vc_bottom_border varchar2(17),
            vc_left_border   varchar2(17),
            vc_right_border  varchar2(17)
    );
    type t_borders_tab is
        table of t_border_rec index by pls_integer;
    type t_numfmtindexes_tab is
        table of pls_integer index by pls_integer;
    type t_strings_tab is
        table of pls_integer index by varchar2(32767 char);
    type t_str_ind_tab is
        table of varchar2(32767 char) index by pls_integer;
    type t_defined_name_rec is record (
            vc_defined_name varchar2(32767 char),
            vc_defined_ref  varchar2(32767 char),
            pi_sheet        pls_integer
    );
    type t_defined_names_tab is
        table of t_defined_name_rec index by pls_integer;
    type t_book_rec is record (
            sheets_tab        t_sheets_tab,
            strings_tab       t_strings_tab,
            str_ind_tab       t_str_ind_tab,
            pi_str_cnt        pls_integer := 0,
            fonts_tab         t_fonts_tab,
            fills_tab         t_fills_tab,
            borders_tab       t_borders_tab,
            numfmts_tab       t_numfmts_tab,
            cellxfs_tab       t_cellxfs_tab,
            numfmtindexes_tab t_numfmtindexes_tab,
            defined_names_tab t_defined_names_tab
    );
   /* Globals */
   -- the only global variable (objekt) without prefix and suffix
    workbook       t_book_rec;
   --
    function get_workbook return t_book_rec as
    begin
        return workbook;
    end get_workbook;
   /* Private API */
   /**
   * Procedure concatenates a VARCHAR2 to an CLOB.
   * It uses another VARCHAR2 as a buffer until it reaches 32767 characters.
   * Then it flushes the current buffer to the CLOB and resets the buffer using
   * the actual VARCHAR2 to add.
   * Your final call needs to be done setting p_eof to TRUE in order to
   * flush everything to the CLOB.
   *
   * @param p_clob        The CLOB you want to append to.
   * @param p_vc_buffer   The intermediate VARCHAR2 buffer. (must be VARCHAR2(32767))
   * @param p_vc_addition The VARCHAR2 value you want to append.
   * @param p_eof         Indicates if complete buffer should be flushed to CLOB.
   */
    procedure clob_vc_concat (
        p_clob        in out nocopy clob,
        p_vc_buffer   in out nocopy varchar2,
        p_vc_addition in varchar2,
        p_eof         in boolean default false
    ) as
    begin 
     -- Standard Flow
        if nvl(
            lengthb(p_vc_buffer),
            0
        ) + nvl(
            lengthb(p_vc_addition),
            0
        ) < 32767 then
            p_vc_buffer := p_vc_buffer || p_vc_addition;
        else
            if p_clob is null then
                dbms_lob.createtemporary(p_clob, true);
            end if;
            dbms_lob.writeappend(p_clob,
                                 length(p_vc_buffer),
                                 p_vc_buffer);
            p_vc_buffer := p_vc_addition;
        end if;
     -- Full Flush requested
        if p_eof then
            if p_clob is null then
                p_clob := p_vc_buffer;
            else
                dbms_lob.writeappend(p_clob,
                                     length(p_vc_buffer),
                                     p_vc_buffer);
            end if;

            p_vc_buffer := null;
        end if;

    end clob_vc_concat;

    function get_sheet_id (
        p_sheet in pls_integer
    ) return pls_integer as
    begin
        return nvl(p_sheet,
                   workbook.sheets_tab.count);
    end get_sheet_id;

    function alfan_col (
        p_col pls_integer
    ) return varchar2 as
    begin
        return
            case
                when p_col > 702 then
                    chr(64 + trunc((p_col - 27) / 676))
                    || chr(65 + mod(trunc((p_col - 1) / 26) - 1,
                                    26))
                    || chr(65 + mod(p_col - 1, 26))
                when p_col > 26  then
                    chr(64 + trunc((p_col - 1) / 26))
                    || chr(65 + mod(p_col - 1, 26))
                else
                    chr(64 + p_col)
            end;
    end alfan_col;

    function col_alfan (
        p_col varchar2
    ) return pls_integer as
    begin
        return ascii(substr(p_col, -1)) - 64 + nvl((ascii(substr(p_col, -2, 1)) - 64) * 26,
                                                   0) + nvl((ascii(substr(p_col, -3, 1)) - 64) * 676,
                                                            0);
    end col_alfan;
   -- EMORKLE (2014/02/24): Moved to top, allowing usage in new_sheet
    function add_string (
        p_string varchar2
    ) return pls_integer as
        t_cnt pls_integer;
    begin
      -- MKLEIN (2014/02/24): Fix to handle NULL values
        if
            p_string is null
            and workbook.strings_tab.count > 0
        then
            return 0;
        end if;
      -- END Fix
        if workbook.strings_tab.exists(p_string) then
            t_cnt := workbook.strings_tab(p_string);
        else
            t_cnt := workbook.strings_tab.count;
            workbook.str_ind_tab(t_cnt) := p_string;
            workbook.strings_tab(nvl(p_string, '')) := t_cnt;
        end if;

        workbook.pi_str_cnt := workbook.pi_str_cnt + 1;
        return t_cnt;
    end add_string;

    procedure clear_workbook is
        t_row_ind pls_integer;
    begin
        for s in 1..workbook.sheets_tab.count loop
            t_row_ind := workbook.sheets_tab(s).sheet_rows_tab.first;
            while t_row_ind is not null loop
                workbook.sheets_tab(s).sheet_rows_tab(t_row_ind).delete;
                t_row_ind := workbook.sheets_tab(s).sheet_rows_tab.next(t_row_ind);
            end loop;

            workbook.sheets_tab(s).sheet_rows_tab.delete;
            workbook.sheets_tab(s).widths_tab_tab.delete;
            workbook.sheets_tab(s).autofilters_tab.delete;
            workbook.sheets_tab(s).hyperlinks_tab.delete;
            workbook.sheets_tab(s).col_fmts_tab.delete;
            workbook.sheets_tab(s).row_fmts_tab.delete;
            workbook.sheets_tab(s).comments_tab.delete;
            workbook.sheets_tab(s).mergecells_tab.delete;
            workbook.sheets_tab(s).validations_tab.delete;
        end loop;

        workbook.strings_tab.delete;
        workbook.str_ind_tab.delete;
        workbook.fonts_tab.delete;
        workbook.fills_tab.delete;
        workbook.borders_tab.delete;
        workbook.numfmts_tab.delete;
        workbook.cellxfs_tab.delete;
        workbook.defined_names_tab.delete;
        workbook := null;
    end;
   --
    function new_sheet (
        p_sheetname varchar2 := null,
        p_hidden    boolean := false
    ) return pls_integer as
        t_nr  pls_integer := workbook.sheets_tab.count + 1;
        t_ind pls_integer;
    begin
        workbook.sheets_tab(t_nr).vc_sheet_name :=
         -- PHARTENFELLER(2019/09/18): Cut sheetname when too long (max 31 chars)
         coalesce(
            substr(
                dbms_xmlgen.convert(translate(p_sheetname, 'a/\[]*:?', 'a')),
                1,
                31
            ),
            'Sheet' || to_char(t_nr)
        );

        workbook.sheets_tab(t_nr).hidden := p_hidden;
        if workbook.strings_tab.count = 0 then
            workbook.pi_str_cnt := 0;
         -- MKLEIN (2014/02/24): Insert NULL into strings on known position
            t_ind := add_string(null);
        end if;

        if workbook.fonts_tab.count = 0 then
            t_ind := get_font('Arial');
        end if;

        if workbook.fills_tab.count = 0 then
            t_ind := get_fill('none');
            t_ind := get_fill('gray125');
        end if;

        if workbook.borders_tab.count = 0 then
            t_ind := get_border('', '', '', '');
        end if;

        return t_nr;
    end new_sheet;

    procedure set_col_width (
        p_sheet  pls_integer,
        p_col    pls_integer,
        p_format varchar2
    ) as
        t_width  number;
        t_nr_chr pls_integer;
    begin
        if p_format is null then
            return;
        end if;
        if instr(p_format, ';') > 0 then
            t_nr_chr := length(translate(
                substr(p_format,
                       1,
                       instr(p_format, ';') - 1),
                'a\"',
                'a'
            ));

        else
            t_nr_chr := length(translate(p_format, 'a\"', 'a'));
        end if;

        t_width := trunc((t_nr_chr * 7 + 5) / 7 * 256) / 256;                                             -- assume default 11 point Calibri
        if workbook.sheets_tab(p_sheet).widths_tab_tab.exists(p_col) then
            workbook.sheets_tab(p_sheet).widths_tab_tab(p_col) := greatest(
                workbook.sheets_tab(p_sheet).widths_tab_tab(p_col),
                t_width
            );
        else
            workbook.sheets_tab(p_sheet).widths_tab_tab(p_col) := greatest(t_width, 8.43);
        end if;

    end set_col_width;

    function orafmt2excel (
        p_format varchar2 := null
    ) return varchar2 as
        t_format varchar2(1000) := lower(substr(p_format, 1, 1000));
    begin
        t_format := replace(
            replace(
                replace(t_format, 'HH', 'hh'),
                'hh24',
                'hh'
            ),
            'hh12',
            'hh'
        );

        t_format := replace(
            replace(t_format, 'MI', 'mi'),
            'mi',
            'mm'
        );

        t_format := replace(
            replace(
                replace(t_format, 'AM', '~~'),
                'PM',
                '~~'
            ),
            '~~',
            'AM/PM'
        );

        t_format := replace(
            replace(
                replace(t_format, 'am', '~~'),
                'pm',
                '~~'
            ),
            '~~',
            'AM/PM'
        );

        t_format := replace(
            replace(t_format, 'day', 'DAY'),
            'DAY',
            'dddd'
        );

        t_format := replace(
            replace(t_format, 'dy', 'DY'),
            'DAY',
            'ddd'
        );

        t_format := replace(
            replace(t_format, 'rr', 'RR'),
            'RR',
            'YY'
        );

        t_format := replace(
            replace(t_format, 'month', 'MONTH'),
            'MONTH',
            'mmmm'
        );

        t_format := replace(
            replace(t_format, 'mon', 'MON'),
            'MON',
            'mmm'
        );

        return t_format;
    end orafmt2excel;

    function oradatetoexcel (
        p_value in date
    ) return number as
        l_date_diff number := 0;
    begin
        if trunc(p_value) >= to_date ( '01-01-1900', 'MM-DD-YYYY' ) then
            l_date_diff := 2;
        end if;

        return ( ( p_value - to_date ( '01-01-1900', 'MM-DD-YYYY' ) ) + l_date_diff );
    end oradatetoexcel;

    function oranumfmt2excel (
        p_format varchar2
    ) return varchar2 as
        l_mso_fmt varchar2(255);
    begin
        if instr(p_format, 'D') > 0 then
            l_mso_fmt := '.'
                         || replace(
                substr(p_format,
                       instr(p_format, 'D') + 1),
                '9',
                '0'
            );
        end if;

        if instr(p_format, 'G') > 0 then
            l_mso_fmt := '#,##0' || l_mso_fmt;
        else
            l_mso_fmt := '0' || l_mso_fmt;
        end if;

        return l_mso_fmt;
    end oranumfmt2excel;

    function get_numfmt (
        p_format varchar2 := null
    ) return pls_integer as
        t_cnt      pls_integer;
        t_numfmtid pls_integer;
    begin
        if p_format is null then
            return 0;
        end if;
        t_cnt := workbook.numfmts_tab.count;
        for i in 1..t_cnt loop
            if workbook.numfmts_tab(i).vc_formatcode = p_format then
                t_numfmtid := workbook.numfmts_tab(i).pi_numfmtid;
                exit;
            end if;
        end loop;

        if t_numfmtid is null then
            t_numfmtid :=
                case
                    when t_cnt = 0 then
                        164
                    else
                        workbook.numfmts_tab(t_cnt).pi_numfmtid + 1
                end;

            t_cnt := t_cnt + 1;
            workbook.numfmts_tab(t_cnt).pi_numfmtid := t_numfmtid;
            workbook.numfmts_tab(t_cnt).vc_formatcode := p_format;
            workbook.numfmtindexes_tab(t_numfmtid) := t_cnt;
        end if;

        return t_numfmtid;
    end get_numfmt;

    function get_font (
        p_name      varchar2,
        p_family    pls_integer := 2,
        p_fontsize  number := 8,
        p_theme     pls_integer := 1,
        p_underline boolean := false,
        p_italic    boolean := false,
        p_bold      boolean := false,
        p_rgb       varchar2 := null                                            -- this is a hex ALPHA Red Green Blue value
    ) return pls_integer as
        t_ind pls_integer;
    begin
        if workbook.fonts_tab.count > 0 then
            for f in 0..workbook.fonts_tab.count - 1 loop
                if (
                    workbook.fonts_tab(f).vc_font_name = p_name
                    and workbook.fonts_tab(f).pi_family = p_family
                    and workbook.fonts_tab(f).nn_fontsize = p_fontsize
                    and workbook.fonts_tab(f).pi_theme = p_theme
                    and workbook.fonts_tab(f).bo_underline = p_underline
                    and workbook.fonts_tab(f).bo_italic = p_italic
                    and workbook.fonts_tab(f).bo_bold = p_bold
                    and ( workbook.fonts_tab(f).vc_rgb = p_rgb
                    or (
                        workbook.fonts_tab(f).vc_rgb is null
                        and p_rgb is null
                    ) )
                ) then
                    return f;
                end if;
            end loop;
        end if;

        t_ind := workbook.fonts_tab.count;
        workbook.fonts_tab(t_ind).vc_font_name := p_name;
        workbook.fonts_tab(t_ind).pi_family := p_family;
        workbook.fonts_tab(t_ind).nn_fontsize := p_fontsize;
        workbook.fonts_tab(t_ind).pi_theme := p_theme;
        workbook.fonts_tab(t_ind).bo_underline := p_underline;
        workbook.fonts_tab(t_ind).bo_italic := p_italic;
        workbook.fonts_tab(t_ind).bo_bold := p_bold;
        workbook.fonts_tab(t_ind).vc_rgb := p_rgb;
        return t_ind;
    end get_font;

    function get_fill (
        p_patterntype varchar2,
        p_fgrgb       varchar2 := null
    ) return pls_integer as
        t_ind pls_integer;
    begin
        if workbook.fills_tab.count > 0 then
            for f in 0..workbook.fills_tab.count - 1 loop
                if (
                    workbook.fills_tab(f).vc_patterntype = p_patterntype
                    and nvl(workbook.fills_tab(f).vc_fgrgb,
                            'x') = nvl(
                        upper(p_fgrgb),
                        'x'
                    )
                ) then
                    return f;
                end if;
            end loop;
        end if;

        t_ind := workbook.fills_tab.count;
        workbook.fills_tab(t_ind).vc_patterntype := p_patterntype;
        workbook.fills_tab(t_ind).vc_fgrgb := upper(p_fgrgb);
        return t_ind;
    end get_fill;

    function get_border (
        p_top    varchar2 := 'thin',
        p_bottom varchar2 := 'thin',
        p_left   varchar2 := 'thin',
        p_right  varchar2 := 'thin'
    ) return pls_integer as
        t_ind pls_integer;
    begin
        if workbook.borders_tab.count > 0 then
            for b in 0..workbook.borders_tab.count - 1 loop
                if (
                    nvl(workbook.borders_tab(b).vc_top_border,
                        'x') = nvl(p_top, 'x')
                    and nvl(workbook.borders_tab(b).vc_bottom_border,
                            'x') = nvl(p_bottom, 'x')
                    and nvl(workbook.borders_tab(b).vc_left_border,
                            'x') = nvl(p_left, 'x')
                    and nvl(workbook.borders_tab(b).vc_right_border,
                            'x') = nvl(p_right, 'x')
                ) then
                    return b;
                end if;
            end loop;
        end if;

        t_ind := workbook.borders_tab.count;
        workbook.borders_tab(t_ind).vc_top_border := p_top;
        workbook.borders_tab(t_ind).vc_bottom_border := p_bottom;
        workbook.borders_tab(t_ind).vc_left_border := p_left;
        workbook.borders_tab(t_ind).vc_right_border := p_right;
        return t_ind;
    end get_border;

    function get_alignment (
        p_vertical   varchar2 := null,
        p_horizontal varchar2 := null,
        p_wraptext   boolean := null
    ) return t_alignment_rec as
        t_rv t_alignment_rec;
    begin
        t_rv.vc_vertical := p_vertical;
        t_rv.vc_horizontal := p_horizontal;
        t_rv.bo_wraptext := p_wraptext;
        return t_rv;
    end get_alignment;

    function get_xfid (
        p_sheet     pls_integer,
        p_col       pls_integer,
        p_row       pls_integer,
        p_numfmtid  pls_integer := null,
        p_fontid    pls_integer := null,
        p_fillid    pls_integer := null,
        p_borderid  pls_integer := null,
        p_alignment t_alignment_rec := null
    ) return varchar2 as
        t_cnt    pls_integer;
        t_xfid   pls_integer;
        t_xf     t_xf_fmt_rec;
        t_col_xf t_xf_fmt_rec;
        t_row_xf t_xf_fmt_rec;
    begin
        if workbook.sheets_tab(p_sheet).col_fmts_tab.exists(p_col) then
            t_col_xf := workbook.sheets_tab(p_sheet).col_fmts_tab(p_col);
        end if;

        if workbook.sheets_tab(p_sheet).row_fmts_tab.exists(p_row) then
            t_row_xf := workbook.sheets_tab(p_sheet).row_fmts_tab(p_row);
        end if;

        t_xf.pi_numfmtid := coalesce(p_numfmtid, t_col_xf.pi_numfmtid, t_row_xf.pi_numfmtid, 0);

        t_xf.pi_fontid := coalesce(p_fontid, t_col_xf.pi_fontid, t_row_xf.pi_fontid, 0);

        t_xf.pi_fillid := coalesce(p_fillid, t_col_xf.pi_fillid, t_row_xf.pi_fillid, 0);

        t_xf.pi_borderid := coalesce(p_borderid, t_col_xf.pi_borderid, t_row_xf.pi_borderid, 0);

        t_xf.alignment_rec := coalesce(p_alignment, t_col_xf.alignment_rec, t_row_xf.alignment_rec);
        if (
            t_xf.pi_numfmtid + t_xf.pi_fontid + t_xf.pi_fillid + t_xf.pi_borderid = 0
            and t_xf.alignment_rec.vc_vertical is null
            and t_xf.alignment_rec.vc_horizontal is null
            and not nvl(t_xf.alignment_rec.bo_wraptext,
                        false)
        ) then
            return '';
        end if;

        if t_xf.pi_numfmtid > 0 then
            set_col_width(p_sheet,
                          p_col,
                          workbook.numfmts_tab(workbook.numfmtindexes_tab(t_xf.pi_numfmtid)).vc_formatcode);
        end if;

        t_cnt := workbook.cellxfs_tab.count;
        for i in 1..t_cnt loop
            if (
                workbook.cellxfs_tab(i).pi_numfmtid = t_xf.pi_numfmtid
                and workbook.cellxfs_tab(i).pi_fontid = t_xf.pi_fontid
                and workbook.cellxfs_tab(i).pi_fillid = t_xf.pi_fillid
                and workbook.cellxfs_tab(i).pi_borderid = t_xf.pi_borderid
                and nvl(workbook.cellxfs_tab(i).alignment_rec.vc_vertical,
                        'x') = nvl(t_xf.alignment_rec.vc_vertical,
                                   'x')
                and nvl(workbook.cellxfs_tab(i).alignment_rec.vc_horizontal,
                        'x') = nvl(t_xf.alignment_rec.vc_horizontal,
                                   'x')
                and nvl(workbook.cellxfs_tab(i).alignment_rec.bo_wraptext,
                        false) = nvl(t_xf.alignment_rec.bo_wraptext,
                                     false)
            ) then
                t_xfid := i;
                exit;
            end if;
        end loop;

        if t_xfid is null then
            t_cnt := t_cnt + 1;
            t_xfid := t_cnt;
            workbook.cellxfs_tab(t_cnt) := t_xf;
        end if;

        return 's="'
               || to_char(t_xfid)
               || '"';
    end get_xfid;

    procedure cell (
        p_col       pls_integer,
        p_row       pls_integer,
        p_value     number,
        p_numfmtid  pls_integer := null,
        p_fontid    pls_integer := null,
        p_fillid    pls_integer := null,
        p_borderid  pls_integer := null,
        p_alignment t_alignment_rec := null,
        p_sheet     pls_integer := null
    ) as
        t_sheet pls_integer;
    begin
        t_sheet := get_sheet_id(p_sheet);
        workbook.sheets_tab(t_sheet).sheet_rows_tab(p_row)(p_col).nn_value_id := p_value;

        workbook.sheets_tab(t_sheet).sheet_rows_tab(p_row)(p_col).vc_style_def := null;

        workbook.sheets_tab(t_sheet).sheet_rows_tab(p_row)(p_col).vc_style_def := get_xfid(t_sheet, p_col, p_row, p_numfmtid, p_fontid
        ,
                                                                                           p_fillid, p_borderid, p_alignment);

    end cell;

    procedure cell (
        p_col       pls_integer,
        p_row       pls_integer,
        p_value     varchar2,
        p_numfmtid  pls_integer := null,
        p_fontid    pls_integer := null,
        p_fillid    pls_integer := null,
        p_borderid  pls_integer := null,
        p_alignment t_alignment_rec := null,
        p_sheet     pls_integer := null,
        p_formula   varchar2 := null
    ) as
        t_sheet     pls_integer;
        t_alignment t_alignment_rec := p_alignment;
    begin
        t_sheet := get_sheet_id(p_sheet);
        workbook.sheets_tab(t_sheet).sheet_rows_tab(p_row)(p_col).nn_value_id := add_string(p_value);
      --THERWIX(2020/07/06): Allow to add Formulas into a cell
        if p_formula is not null then
            workbook.sheets_tab(t_sheet).sheet_rows_tab(p_row)(p_col).formula := ( p_formula );
        end if;

        if
            t_alignment.bo_wraptext is null
            and instr(p_value,
                      chr(13)) > 0
        then
            t_alignment.bo_wraptext := true;
        end if;

        workbook.sheets_tab(t_sheet).sheet_rows_tab(p_row)(p_col).vc_style_def := 't="s" '
                                                                                  || get_xfid(t_sheet, p_col, p_row, p_numfmtid, p_fontid
                                                                                  ,
                                                                                              p_fillid, p_borderid, t_alignment);

    end cell;

    procedure cell (
        p_col       pls_integer,
        p_row       pls_integer,
        p_value     date,
        p_numfmtid  pls_integer := null,
        p_fontid    pls_integer := null,
        p_fillid    pls_integer := null,
        p_borderid  pls_integer := null,
        p_alignment t_alignment_rec := null,
        p_sheet     pls_integer := null
    ) as
        t_numfmtid pls_integer := p_numfmtid;
        t_sheet    pls_integer;
    begin
        t_sheet := get_sheet_id(p_sheet);
        workbook.sheets_tab(t_sheet).sheet_rows_tab(p_row)(p_col).nn_value_id := oradatetoexcel(p_value);

        if
            t_numfmtid is null
            and not (
                workbook.sheets_tab(t_sheet).col_fmts_tab.exists(p_col)
                and workbook.sheets_tab(t_sheet).col_fmts_tab(p_col).pi_numfmtid is not null
            )
            and not (
                workbook.sheets_tab(t_sheet).row_fmts_tab.exists(p_row)
                and workbook.sheets_tab(t_sheet).row_fmts_tab(p_row).pi_numfmtid is not null
            )
        then
         --t_numfmtid := get_numfmt ('dd/mm/yyyy');
            t_numfmtid := get_numfmt(orafmt2excel('dd-Mon-yyyy'));
        end if;

        workbook.sheets_tab(t_sheet).sheet_rows_tab(p_row)(p_col).vc_style_def := get_xfid(t_sheet, p_col, p_row, t_numfmtid, p_fontid
        ,
                                                                                           p_fillid, p_borderid, p_alignment);

    end cell;

    procedure hyperlink (
        p_col   pls_integer,
        p_row   pls_integer,
        p_url   varchar2,
        p_value varchar2 := null,
        p_sheet pls_integer := null
    ) as
        t_ind   pls_integer;
        t_sheet pls_integer;
    begin
        t_sheet := get_sheet_id(p_sheet);
        workbook.sheets_tab(t_sheet).sheet_rows_tab(p_row)(p_col).nn_value_id := add_string(nvl(p_value, p_url));

        workbook.sheets_tab(t_sheet).sheet_rows_tab(p_row)(p_col).vc_style_def := 't="s" '
                                                                                  || get_xfid(t_sheet,
                                                                                              p_col,
                                                                                              p_row,
                                                                                              '',
                                                                                              get_font('Calibri',
                                                                                                       p_fontsize  => 10,
                                                                                                       p_theme     => 10,
                                                                                                       p_underline => true));

        t_ind := workbook.sheets_tab(t_sheet).hyperlinks_tab.count + 1;
        workbook.sheets_tab(t_sheet).hyperlinks_tab(t_ind).vc_cell := alfan_col(p_col)
                                                                      || to_char(p_row);

        workbook.sheets_tab(t_sheet).hyperlinks_tab(t_ind).vc_url := p_url;
    end hyperlink;

    procedure comment (
        p_col    pls_integer,
        p_row    pls_integer,
        p_text   varchar2,
        p_author varchar2 := null,
        p_width  pls_integer := 150,
        p_height pls_integer := 100,
        p_sheet  pls_integer := null
    ) as
        t_ind   pls_integer;
        t_sheet pls_integer;
    begin
        t_sheet := get_sheet_id(p_sheet);
        t_ind := workbook.sheets_tab(t_sheet).comments_tab.count + 1;
        workbook.sheets_tab(t_sheet).comments_tab(t_ind).pi_row_nr := p_row;
        workbook.sheets_tab(t_sheet).comments_tab(t_ind).pi_column_nr := p_col;
        workbook.sheets_tab(t_sheet).comments_tab(t_ind).vc_text := dbms_xmlgen.convert(p_text);

        workbook.sheets_tab(t_sheet).comments_tab(t_ind).vc_author := dbms_xmlgen.convert(p_author);

        workbook.sheets_tab(t_sheet).comments_tab(t_ind).pi_width := p_width;
        workbook.sheets_tab(t_sheet).comments_tab(t_ind).pi_height := p_height;
    end comment;

    procedure mergecells (
        p_tl_col pls_integer                                                                                 -- top left
        ,
        p_tl_row pls_integer,
        p_br_col pls_integer                                                                             -- bottom right
        ,
        p_br_row pls_integer,
        p_sheet  pls_integer := null
    ) as
        t_ind   pls_integer;
        t_sheet pls_integer;
    begin
        t_sheet := get_sheet_id(p_sheet);
        t_ind := workbook.sheets_tab(t_sheet).mergecells_tab.count + 1;
        workbook.sheets_tab(t_sheet).mergecells_tab(t_ind) := alfan_col(p_tl_col)
                                                              || to_char(p_tl_row)
                                                              || ':'
                                                              || alfan_col(p_br_col)
                                                              || to_char(p_br_row);

    end mergecells;

    procedure add_validation (
        p_type        varchar2,
        p_sqref       varchar2,
        p_style       varchar2 := 'stop'                                               -- stop, warning, information
        ,
        p_formula1    varchar2 := null,
        p_formula2    varchar2 := null,
        p_title       varchar2 := null,
        p_prompt      varchar2 := null,
        p_show_error  boolean := false,
        p_error_title varchar2 := null,
        p_error_txt   varchar2 := null,
        p_sheet       pls_integer := null
    ) as
        t_ind   pls_integer;
        t_sheet pls_integer;
    begin
        t_sheet := get_sheet_id(p_sheet);
        t_ind := workbook.sheets_tab(t_sheet).validations_tab.count + 1;
        workbook.sheets_tab(t_sheet).validations_tab(t_ind).vc_validation_type := p_type;
        workbook.sheets_tab(t_sheet).validations_tab(t_ind).vc_errorstyle := p_style;
        workbook.sheets_tab(t_sheet).validations_tab(t_ind).vc_sqref := p_sqref;
        workbook.sheets_tab(t_sheet).validations_tab(t_ind).vc_formula1 := p_formula1;
        workbook.sheets_tab(t_sheet).validations_tab(t_ind).vc_formula2 := p_formula2;
        workbook.sheets_tab(t_sheet).validations_tab(t_ind).vc_error_title := p_error_title;
        workbook.sheets_tab(t_sheet).validations_tab(t_ind).vc_error_txt := p_error_txt;
        workbook.sheets_tab(t_sheet).validations_tab(t_ind).vc_title := p_title;
        workbook.sheets_tab(t_sheet).validations_tab(t_ind).vc_prompt := p_prompt;
        workbook.sheets_tab(t_sheet).validations_tab(t_ind).bo_showerrormessage := p_show_error;
    end add_validation;

    procedure list_validation (
        p_sqref_col        pls_integer,
        p_sqref_row        pls_integer,
        p_tl_col           pls_integer                                                                       -- top left
        ,
        p_tl_row           pls_integer,
        p_br_col           pls_integer                                                                   -- bottom right
        ,
        p_br_row           pls_integer,
        p_style            varchar2 := 'stop'                                              -- stop, warning, information
        ,
        p_title            varchar2 := null,
        p_prompt           varchar2 := null,
        p_show_error       boolean := false,
        p_error_title      varchar2 := null,
        p_error_txt        varchar2 := null,
        p_sheet            pls_integer := null,
        p_sheet_datasource pls_integer := null
    ) as
        c_single_quote constant varchar2(1) := '''';
    begin
      -- PHARTENFELLER(2019/09/24): Allow listvalidations with data from a different sheet
        if p_sheet_datasource is null then
            add_validation('list',
                           alfan_col(p_sqref_col)
                           || to_char(p_sqref_row),
                           p_style       => lower(p_style),
                           p_formula1    => '$'
                                         || alfan_col(p_tl_col)
                                         || '$'
                                         || to_char(p_tl_row)
                                         || ':$'
                                         || alfan_col(p_br_col)
                                         || '$'
                                         || to_char(p_br_row),
                           p_title       => p_title,
                           p_prompt      => p_prompt,
                           p_show_error  => p_show_error,
                           p_error_title => p_error_title,
                           p_error_txt   => p_error_txt,
                           p_sheet       => p_sheet);

        else
            add_validation('list',
                           alfan_col(p_sqref_col)
                           || to_char(p_sqref_row),
                           p_style       => lower(p_style),
                           p_formula1    => c_single_quote
                                         || workbook.sheets_tab(p_sheet_datasource).vc_sheet_name
                                         || c_single_quote
                                         || '!$'
                                         || alfan_col(p_tl_col)
                                         || '$'
                                         || to_char(p_tl_row)
                                         || ':$'
                                         || alfan_col(p_br_col)
                                         || '$'
                                         || to_char(p_br_row),
                           p_title       => p_title,
                           p_prompt      => p_prompt,
                           p_show_error  => p_show_error,
                           p_error_title => p_error_title,
                           p_error_txt   => p_error_txt,
                           p_sheet       => p_sheet);
        end if;
    end list_validation;

    procedure list_validation (
        p_sqref_col    pls_integer,
        p_sqref_row    pls_integer,
        p_defined_name varchar2,
        p_style        varchar2 := 'stop'                                             -- stop, warning, information
        ,
        p_title        varchar2 := null,
        p_prompt       varchar2 := null,
        p_show_error   boolean := false,
        p_error_title  varchar2 := null,
        p_error_txt    varchar2 := null,
        p_sheet        pls_integer := null
    ) as
    begin
        add_validation('list',
                       alfan_col(p_sqref_col)
                       || to_char(p_sqref_row),
                       p_style       => lower(p_style),
                       p_formula1    => p_defined_name,
                       p_title       => p_title,
                       p_prompt      => p_prompt,
                       p_show_error  => p_show_error,
                       p_error_title => p_error_title,
                       p_error_txt   => p_error_txt,
                       p_sheet       => to_char(p_sheet));
    end list_validation;

    procedure defined_name (
        p_tl_col     pls_integer                                                                           -- top left
        ,
        p_tl_row     pls_integer,
        p_br_col     pls_integer                                                                       -- bottom right
        ,
        p_br_row     pls_integer,
        p_name       varchar2,
        p_sheet      pls_integer := null,
        p_localsheet pls_integer := null
    ) as
        t_ind   pls_integer;
        t_sheet pls_integer;
    begin
        t_sheet := get_sheet_id(p_sheet);
        t_ind := workbook.defined_names_tab.count + 1;
        workbook.defined_names_tab(t_ind).vc_defined_name := p_name;
        workbook.defined_names_tab(t_ind).vc_defined_ref := 'Sheet'
                                                            || to_char(t_sheet)
                                                            || '!$'
                                                            || alfan_col(p_tl_col)
                                                            || '$'
                                                            || to_char(p_tl_row)
                                                            || ':$'
                                                            || alfan_col(p_br_col)
                                                            || '$'
                                                            || to_char(p_br_row);

        workbook.defined_names_tab(t_ind).pi_sheet := p_localsheet;
    end defined_name;

    procedure set_column_width (
        p_col   pls_integer,
        p_width number,
        p_sheet pls_integer := null
    ) as
    begin
        workbook.sheets_tab(nvl(p_sheet,
                                workbook.sheets_tab.count)).widths_tab_tab(p_col) := p_width;
    end set_column_width;

    procedure set_column (
        p_col       pls_integer,
        p_numfmtid  pls_integer := null,
        p_fontid    pls_integer := null,
        p_fillid    pls_integer := null,
        p_borderid  pls_integer := null,
        p_alignment t_alignment_rec := null,
        p_sheet     pls_integer := null
    ) as
        t_sheet pls_integer;
    begin
        t_sheet := get_sheet_id(p_sheet);
        workbook.sheets_tab(t_sheet).col_fmts_tab(p_col).pi_numfmtid := p_numfmtid;
        workbook.sheets_tab(t_sheet).col_fmts_tab(p_col).pi_fontid := p_fontid;
        workbook.sheets_tab(t_sheet).col_fmts_tab(p_col).pi_fillid := p_fillid;
        workbook.sheets_tab(t_sheet).col_fmts_tab(p_col).pi_borderid := p_borderid;
        workbook.sheets_tab(t_sheet).col_fmts_tab(p_col).alignment_rec := p_alignment;
    end set_column;

    procedure set_row (
        p_row       pls_integer,
        p_numfmtid  pls_integer := null,
        p_fontid    pls_integer := null,
        p_fillid    pls_integer := null,
        p_borderid  pls_integer := null,
        p_alignment t_alignment_rec := null,
        p_sheet     pls_integer := null
    ) as
        t_sheet pls_integer;
    begin
        t_sheet := get_sheet_id(p_sheet);
        workbook.sheets_tab(t_sheet).row_fmts_tab(p_row).pi_numfmtid := p_numfmtid;
        workbook.sheets_tab(t_sheet).row_fmts_tab(p_row).pi_fontid := p_fontid;
        workbook.sheets_tab(t_sheet).row_fmts_tab(p_row).pi_fillid := p_fillid;
        workbook.sheets_tab(t_sheet).row_fmts_tab(p_row).pi_borderid := p_borderid;
        workbook.sheets_tab(t_sheet).row_fmts_tab(p_row).alignment_rec := p_alignment;
    end set_row;

    procedure freeze_rows (
        p_nr_rows pls_integer := 1,
        p_sheet   pls_integer := null
    ) as
        t_sheet pls_integer;
    begin
        t_sheet := get_sheet_id(p_sheet);
        workbook.sheets_tab(t_sheet).pi_freeze_cols := null;
        workbook.sheets_tab(t_sheet).pi_freeze_rows := p_nr_rows;
    end freeze_rows;

    procedure freeze_cols (
        p_nr_cols pls_integer := 1,
        p_sheet   pls_integer := null
    ) as
        t_sheet pls_integer;
    begin
        t_sheet := get_sheet_id(p_sheet);
        workbook.sheets_tab(t_sheet).pi_freeze_rows := null;
        workbook.sheets_tab(t_sheet).pi_freeze_cols := p_nr_cols;
    end freeze_cols;

    procedure freeze_pane (
        p_col   pls_integer,
        p_row   pls_integer,
        p_sheet pls_integer := null
    ) as
        t_sheet pls_integer;
    begin
        t_sheet := get_sheet_id(p_sheet);
        workbook.sheets_tab(t_sheet).pi_freeze_rows := p_row;
        workbook.sheets_tab(t_sheet).pi_freeze_cols := p_col;
    end freeze_pane;

    procedure set_autofilter (
        p_column_start pls_integer := null,
        p_column_end   pls_integer := null,
        p_row_start    pls_integer := null,
        p_row_end      pls_integer := null,
        p_sheet        pls_integer := null
    ) as
        t_ind   pls_integer;
        t_sheet pls_integer;
    begin
        t_sheet := get_sheet_id(p_sheet);
        t_ind := 1;
        workbook.sheets_tab(t_sheet).autofilters_tab(t_ind).pi_column_start := p_column_start;
        workbook.sheets_tab(t_sheet).autofilters_tab(t_ind).pi_column_end := p_column_end;
        workbook.sheets_tab(t_sheet).autofilters_tab(t_ind).pi_row_start := p_row_start;
        workbook.sheets_tab(t_sheet).autofilters_tab(t_ind).pi_row_end := p_row_end;
        defined_name(p_column_start, p_row_start, p_column_end, p_row_end, '_xlnm._FilterDatabase',
                     t_sheet, t_sheet - 1);

    end set_autofilter;

    function finish return blob as

        t_excel   blob;
        t_xxx     clob;
        t_tmp     varchar2(32767 char);
        t_str     varchar2(32767 char);
        t_c       number;
        t_h       number;
        t_w       number;
        t_cw      number;
        t_cell    varchar2(1000 char);
        t_row_ind pls_integer;
        t_col_min pls_integer;
        t_col_max pls_integer;
        t_col_ind pls_integer;
        t_len     pls_integer;
    begin
        dbms_lob.createtemporary(t_excel, true);
        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/>
<Default Extension="xml" ContentType="application/xml"/>
<Default Extension="vml" ContentType="application/vnd.openxmlformats-officedocument.vmlDrawing"/>
<Override PartName="/xl/workbook.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml"/>'
        );
        for s in 1..workbook.sheets_tab.count loop
            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '<Override PartName="/xl/worksheets/sheet'
                                 || to_char(s)
                                 || '.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml"/>'
            );
        end loop;

        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '
<Override PartName="/xl/theme/theme1.xml" ContentType="application/vnd.openxmlformats-officedocument.theme+xml"/>
<Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml"/>
<Override PartName="/xl/sharedStrings.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sharedStrings+xml"/>
<Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/>
<Override PartName="/docProps/app.xml" ContentType="application/vnd.openxmlformats-officedocument.extended-properties+xml"/>'
        );
        for s in 1..workbook.sheets_tab.count loop
            if workbook.sheets_tab(s).comments_tab.count > 0 then
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<Override PartName="/xl/comments'
                                     || to_char(s)
                                     || '.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.comments+xml"/>'
                );

            end if;
        end loop;

        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '</Types>',
            p_eof         => true
        );

        zip_util_pkg.add_file(t_excel, '[Content_Types].xml', t_xxx);
        t_xxx := null;
        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties" xmlns:dc="http://purl.org/dc/elements/1.1/" xmlns:dcterms="http://purl.org/dc/terms/" xmlns:dcmitype="http://purl.org/dc/dcmitype/" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
<dc:creator>'
                             || sys_context('userenv', 'os_user')
                             || '</dc:creator>
<cp:lastModifiedBy>'
                             || sys_context('userenv', 'os_user')
                             || '</cp:lastModifiedBy>
<dcterms:created xsi:type="dcterms:W3CDTF">'
                             || to_char(current_timestamp, 'yyyy-mm-dd"T"hh24:mi:ssTZH:TZM')
                             || '</dcterms:created>
<dcterms:modified xsi:type="dcterms:W3CDTF">'
                             || to_char(current_timestamp, 'yyyy-mm-dd"T"hh24:mi:ssTZH:TZM')
                             || '</dcterms:modified>
</cp:coreProperties>',
            p_eof         => true
        );

        zip_util_pkg.add_file(t_excel, 'docProps/core.xml', t_xxx);
        t_xxx := null;
        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Properties xmlns="http://schemas.openxmlformats.org/officeDocument/2006/extended-properties" xmlns:vt="http://schemas.openxmlformats.org/officeDocument/2006/docPropsVTypes">
<Application>Microsoft Excel</Application>
<DocSecurity>0</DocSecurity>
<ScaleCrop>false</ScaleCrop>
<HeadingPairs>
<vt:vector size="2" baseType="variant">
<vt:variant>
<vt:lpstr>Worksheets</vt:lpstr>
</vt:variant>
<vt:variant>
<vt:i4>'
                             || to_char(workbook.sheets_tab.count)
                             || '</vt:i4>  
</vt:variant>
</vt:vector>
</HeadingPairs>
<TitlesOfParts>
<vt:vector size="'
                             || to_char(workbook.sheets_tab.count)
                             || '" baseType="lpstr">'
        );

        for s in 1..workbook.sheets_tab.count loop
            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '<vt:lpstr>'
                                 || workbook.sheets_tab(s).vc_sheet_name
                                 || '</vt:lpstr>'
            );
        end loop;

        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '</vt:vector>
</TitlesOfParts>
<LinksUpToDate>false</LinksUpToDate>
<SharedDoc>false</SharedDoc>
<HyperlinksChanged>false</HyperlinksChanged>
<AppVersion>14.0300</AppVersion>
</Properties>',
            p_eof         => true
        );

        zip_util_pkg.add_file(t_excel, 'docProps/app.xml', t_xxx);
        t_xxx := null;
        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
<Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/extended-properties" Target="docProps/app.xml"/>
<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties" Target="docProps/core.xml"/>
<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="xl/workbook.xml"/>
</Relationships>',
            p_eof         => true
        );

        zip_util_pkg.add_file(t_excel, '_rels/.rels', t_xxx);
        t_xxx := null;
        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>'
                             || chr(13)
                             || chr(10)
                             || '<styleSheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006" mc:Ignorable="x14ac" xmlns:x14ac="http://schemas.microsoft.com/office/spreadsheetml/2009/9/ac">'
        );

        if workbook.numfmts_tab.count > 0 then
            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '<numFmts count="'
                                 || to_char(workbook.numfmts_tab.count)
                                 || '">'
            );

            for n in 1..workbook.numfmts_tab.count loop
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<numFmt numFmtId="'
                                     || to_char(workbook.numfmts_tab(n).pi_numfmtid)
                                     || '" formatCode="'
                                     || workbook.numfmts_tab(n).vc_formatcode
                                     || '"/>'
                );
            end loop;

            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '</numFmts>'
            );
        end if;

        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '<fonts count="'
                             || to_char(workbook.fonts_tab.count)
                             || '" x14ac:knownFonts="1">'
        );

        for f in 0..workbook.fonts_tab.count - 1 loop
            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '<font>'
                                 ||
                                 case
                                     when workbook.fonts_tab(f).bo_bold then
                                         '<b/>'
                                 end
                                 ||
                                 case
                                     when workbook.fonts_tab(f).bo_italic then
                                         '<i/>'
                                 end
                                 ||
                                 case
                                     when workbook.fonts_tab(f).bo_underline then
                                         '<u/>'
                                 end
                                 || '<sz val="'
                                 || to_char(workbook.fonts_tab(f).nn_fontsize,
                                            'TM9',
                                            'NLS_NUMERIC_CHARACTERS=.,')
                                 || '"/>
                             <color '
                                 ||
                                 case
                                     when workbook.fonts_tab(f).vc_rgb is not null then
                                         'rgb="'
                                         || workbook.fonts_tab(f).vc_rgb
                                     else
                                         'theme="'
                                         || to_char(workbook.fonts_tab(f).pi_theme)
                                 end
                                 || '"/>
                             <name val="'
                                 || workbook.fonts_tab(f).vc_font_name
                                 || '"/>
                             <family val="'
                                 || to_char(workbook.fonts_tab(f).pi_family)
                                 || '"/>
                             <scheme val="none"/>
                             </font>'
            );
        end loop;

        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '</fonts><fills count="'
                             || to_char(workbook.fills_tab.count)
                             || '">'
        );

        for f in 0..workbook.fills_tab.count - 1 loop
            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '<fill><patternFill patternType="'
                                 || workbook.fills_tab(f).vc_patterntype
                                 || '">'
                                 ||
                                 case
                                     when workbook.fills_tab(f).vc_fgrgb is not null then
                                         '<fgColor rgb="'
                                         || workbook.fills_tab(f).vc_fgrgb
                                         || '"/>'
                                 end
                                 || '</patternFill></fill>'
            );
        end loop;

        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '</fills>
<borders count="'
                             || to_char(workbook.borders_tab.count)
                             || '">'
        );

        for b in 0..workbook.borders_tab.count - 1 loop
            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '<border>'
                                 ||
                                 case
                                     when workbook.borders_tab(b).vc_left_border is null then
                                         '<left/>'
                                     else
                                         '<left style="'
                                         || workbook.borders_tab(b).vc_left_border
                                         || '"/>'
                                 end
                                 ||
                                 case
                                     when workbook.borders_tab(b).vc_right_border is null then
                                         '<right/>'
                                     else
                                         '<right style="'
                                         || workbook.borders_tab(b).vc_right_border
                                         || '"/>'
                                 end
                                 ||
                                 case
                                     when workbook.borders_tab(b).vc_top_border is null then
                                         '<top/>'
                                     else
                                         '<top style="'
                                         || workbook.borders_tab(b).vc_top_border
                                         || '"/>'
                                 end
                                 ||
                                 case
                                     when workbook.borders_tab(b).vc_bottom_border is null then
                                         '<bottom/>'
                                     else
                                         '<bottom style="'
                                         || workbook.borders_tab(b).vc_bottom_border
                                         || '"/>'
                                 end
                                 || '</border>'
            );
        end loop;

        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '</borders>
<cellStyleXfs count="1">
<xf numFmtId="0" fontId="0" fillId="0" borderId="0"/>
</cellStyleXfs>
<cellXfs count="'
                             || to_char(workbook.cellxfs_tab.count + 1)
                             || '">
<xf numFmtId="0" fontId="0" fillId="0" borderId="0" xfId="0"/>'
        );

        for x in 1..workbook.cellxfs_tab.count loop
            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '<xf numFmtId="'
                                 || to_char(workbook.cellxfs_tab(x).pi_numfmtid)
                                 || '" fontId="'
                                 || to_char(workbook.cellxfs_tab(x).pi_fontid)
                                 || '" fillId="'
                                 || to_char(workbook.cellxfs_tab(x).pi_fillid)
                                 || '" borderId="'
                                 || to_char(workbook.cellxfs_tab(x).pi_borderid)
                                 || '">'
            );

            if ( workbook.cellxfs_tab(x).alignment_rec.vc_horizontal is not null
                 or workbook.cellxfs_tab(x).alignment_rec.vc_vertical is not null
            or workbook.cellxfs_tab(x).alignment_rec.bo_wraptext ) then
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<alignment'
                                     ||
                                     case
                                         when workbook.cellxfs_tab(x).alignment_rec.vc_horizontal is not null then
                                             ' horizontal="'
                                             || workbook.cellxfs_tab(x).alignment_rec.vc_horizontal
                                             || '"'
                                     end
                                     ||
                                     case
                                         when workbook.cellxfs_tab(x).alignment_rec.vc_vertical is not null then
                                             ' vertical="'
                                             || workbook.cellxfs_tab(x).alignment_rec.vc_vertical
                                             || '"'
                                     end
                                     ||
                                     case
                                         when workbook.cellxfs_tab(x).alignment_rec.bo_wraptext then
                                             ' wrapText="true"'
                                     end
                                     || '/>'
                );

            end if;

            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '</xf>'
            );
        end loop;

        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '</cellXfs>
<cellStyles count="1">
<cellStyle name="Normal" xfId="0" builtinId="0"/>
</cellStyles>
<dxfs count="0"/>
<tableStyles count="0" defaultTableStyle="TableStyleMedium2" defaultPivotStyle="PivotStyleLight16"/>
<extLst>
<ext uri="{EB79DEF2-80B8-43e5-95BD-54CBDDF9020C}" xmlns:x14="http://schemas.microsoft.com/office/spreadsheetml/2009/9/main">
<x14:slicerStyles defaultSlicerStyle="SlicerStyleLight1"/>
</ext>
</extLst>
</styleSheet>',
            p_eof         => true
        );

        zip_util_pkg.add_file(t_excel, 'xl/styles.xml', t_xxx);
        t_xxx := null;
        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
<fileVersion appName="xl" lastEdited="5" lowestEdited="5" rupBuild="9302"/>
<workbookPr date1904="false" defaultThemeVersion="124226"/>
<bookViews>
<workbookView xWindow="120" yWindow="45" windowWidth="19155" windowHeight="4935"/>
</bookViews>
<sheets>'
        );
        for s in 1..workbook.sheets_tab.count loop
         -- PHARTENFELLER(2019/09/23) added option to hide sheet
            if not workbook.sheets_tab(s).hidden then
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<sheet name="'
                                     || workbook.sheets_tab(s).vc_sheet_name
                                     || '" sheetId="'
                                     || to_char(s)
                                     || '" r:id="rId'
                                     || to_char(9 + s)
                                     || '"/>'
                );

            else
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<sheet name="'
                                     || workbook.sheets_tab(s).vc_sheet_name
                                     || '" sheetId="'
                                     || to_char(s)
                                     || '" state="hidden" '
                                     || 'r:id="rId'
                                     || to_char(9 + s)
                                     || '"/>'
                );
            end if;
        end loop;

        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '</sheets>'
        );
        if workbook.defined_names_tab.count > 0 then
            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '<definedNames>'
            );
            for s in 1..workbook.defined_names_tab.count loop
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<definedName name="'
                                     || workbook.defined_names_tab(s).vc_defined_name
                                     || '"'
                                     ||
                                     case
                                         when workbook.defined_names_tab(s).pi_sheet is not null then
                                             ' localSheetId="'
                                             || to_char(workbook.defined_names_tab(s).pi_sheet)
                                             || '"'
                                     end
                                     || '>'
                                     || workbook.defined_names_tab(s).vc_defined_ref
                                     || '</definedName>'
                );
            end loop;

            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '</definedNames>'
            );
        end if;

        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '<calcPr calcId="144525"/></workbook>',
            p_eof         => true
        );

        zip_util_pkg.add_file(t_excel, 'xl/workbook.xml', t_xxx);
        t_xxx := null;
        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<a:theme xmlns:a="http://schemas.openxmlformats.org/drawingml/2006/main" name="Office Theme">
<a:themeElements>
<a:clrScheme name="Office">
<a:dk1>
<a:sysClr val="windowText" lastClr="000000"/>
</a:dk1>
<a:lt1>
<a:sysClr val="window" lastClr="FFFFFF"/>
</a:lt1>
<a:dk2>
<a:srgbClr val="1F497D"/>
</a:dk2>
<a:lt2>
<a:srgbClr val="EEECE1"/>
</a:lt2>
<a:accent1>
<a:srgbClr val="4F81BD"/>
</a:accent1>
<a:accent2>
<a:srgbClr val="C0504D"/>
</a:accent2>
<a:accent3>
<a:srgbClr val="9BBB59"/>
</a:accent3>
<a:accent4>
<a:srgbClr val="8064A2"/>
</a:accent4>
<a:accent5>
<a:srgbClr val="4BACC6"/>
</a:accent5>
<a:accent6>
<a:srgbClr val="F79646"/>
</a:accent6>
<a:hlink>
<a:srgbClr val="0000FF"/>
</a:hlink>
<a:folHlink>
<a:srgbClr val="800080"/>
</a:folHlink>
</a:clrScheme>
<a:fontScheme name="Office">
<a:majorFont>
<a:latin typeface="Cambria"/>
<a:ea typeface=""/>
<a:cs typeface=""/>
<a:font script="Jpan" typeface="MS P????"/>
<a:font script="Hang" typeface="?? ??"/>
<a:font script="Hans" typeface="??"/>
<a:font script="Hant" typeface="????"/>
<a:font script="Arab" typeface="Times New Roman"/>
<a:font script="Hebr" typeface="Times New Roman"/>
<a:font script="Thai" typeface="Tahoma"/>
<a:font script="Ethi" typeface="Nyala"/>
<a:font script="Beng" typeface="Vrinda"/>
<a:font script="Gujr" typeface="Shruti"/>
<a:font script="Khmr" typeface="MoolBoran"/>
<a:font script="Knda" typeface="Tunga"/>
<a:font script="Guru" typeface="Raavi"/>
<a:font script="Cans" typeface="Euphemia"/>
<a:font script="Cher" typeface="Plantagenet Cherokee"/>
<a:font script="Yiii" typeface="Microsoft Yi Baiti"/>
<a:font script="Tibt" typeface="Microsoft Himalaya"/>
<a:font script="Thaa" typeface="MV Boli"/>
<a:font script="Deva" typeface="Mangal"/>
<a:font script="Telu" typeface="Gautami"/>
<a:font script="Taml" typeface="Latha"/>
<a:font script="Syrc" typeface="Estrangelo Edessa"/>
<a:font script="Orya" typeface="Kalinga"/>
<a:font script="Mlym" typeface="Kartika"/>
<a:font script="Laoo" typeface="DokChampa"/>
<a:font script="Sinh" typeface="Iskoola Pota"/>
<a:font script="Mong" typeface="Mongolian Baiti"/>
<a:font script="Viet" typeface="Times New Roman"/>
<a:font script="Uigh" typeface="Microsoft Uighur"/>
<a:font script="Geor" typeface="Sylfaen"/>
</a:majorFont>
<a:minorFont>
<a:latin typeface="Calibri"/>
<a:ea typeface=""/>
<a:cs typeface=""/>
<a:font script="Jpan" typeface="MS P????"/>
<a:font script="Hang" typeface="?? ??"/>
<a:font script="Hans" typeface="??"/>
<a:font script="Hant" typeface="????"/>
<a:font script="Arab" typeface="Arial"/>
<a:font script="Hebr" typeface="Arial"/>
<a:font script="Thai" typeface="Tahoma"/>
<a:font script="Ethi" typeface="Nyala"/>
<a:font script="Beng" typeface="Vrinda"/>
<a:font script="Gujr" typeface="Shruti"/>
<a:font script="Khmr" typeface="DaunPenh"/>
<a:font script="Knda" typeface="Tunga"/>
<a:font script="Guru" typeface="Raavi"/>
<a:font script="Cans" typeface="Euphemia"/>
<a:font script="Cher" typeface="Plantagenet Cherokee"/>
<a:font script="Yiii" typeface="Microsoft Yi Baiti"/>
<a:font script="Tibt" typeface="Microsoft Himalaya"/>
<a:font script="Thaa" typeface="MV Boli"/>
<a:font script="Deva" typeface="Mangal"/>
<a:font script="Telu" typeface="Gautami"/>
<a:font script="Taml" typeface="Latha"/>
<a:font script="Syrc" typeface="Estrangelo Edessa"/>
<a:font script="Orya" typeface="Kalinga"/>
<a:font script="Mlym" typeface="Kartika"/>
<a:font script="Laoo" typeface="DokChampa"/>
<a:font script="Sinh" typeface="Iskoola Pota"/>
<a:font script="Mong" typeface="Mongolian Baiti"/>
<a:font script="Viet" typeface="Arial"/>
<a:font script="Uigh" typeface="Microsoft Uighur"/>
<a:font script="Geor" typeface="Sylfaen"/>
</a:minorFont>
</a:fontScheme>
<a:fmtScheme name="Office">
<a:fillStyleLst>
<a:solidFill>
<a:schemeClr val="phClr"/>
</a:solidFill>
<a:gradFill rotWithShape="1">
<a:gsLst>
<a:gs pos="0">
<a:schemeClr val="phClr">
<a:tint val="50000"/>
<a:satMod val="300000"/>
</a:schemeClr>
</a:gs>
<a:gs pos="35000">
<a:schemeClr val="phClr">
<a:tint val="37000"/>
<a:satMod val="300000"/>
</a:schemeClr>
</a:gs>
<a:gs pos="100000">
<a:schemeClr val="phClr">
<a:tint val="15000"/>
<a:satMod val="350000"/>
</a:schemeClr>
</a:gs>
</a:gsLst>
<a:lin ang="16200000" scaled="1"/>
</a:gradFill>
<a:gradFill rotWithShape="1">
<a:gsLst>
<a:gs pos="0">
<a:schemeClr val="phClr">
<a:shade val="51000"/>
<a:satMod val="130000"/>
</a:schemeClr>
</a:gs>
<a:gs pos="80000">
<a:schemeClr val="phClr">
<a:shade val="93000"/>
<a:satMod val="130000"/>
</a:schemeClr>
</a:gs>
<a:gs pos="100000">
<a:schemeClr val="phClr">
<a:shade val="94000"/>
<a:satMod val="135000"/>
</a:schemeClr>
</a:gs>
</a:gsLst>
<a:lin ang="16200000" scaled="0"/>
</a:gradFill>
</a:fillStyleLst>
<a:lnStyleLst>
<a:ln w="9525" cap="flat" cmpd="sng" algn="ctr">
<a:solidFill>
<a:schemeClr val="phClr">
<a:shade val="95000"/>
<a:satMod val="105000"/>
</a:schemeClr>
</a:solidFill>
<a:prstDash val="solid"/>
</a:ln>
<a:ln w="25400" cap="flat" cmpd="sng" algn="ctr">
<a:solidFill>
<a:schemeClr val="phClr"/>
</a:solidFill>
<a:prstDash val="solid"/>
</a:ln>
<a:ln w="38100" cap="flat" cmpd="sng" algn="ctr">
<a:solidFill>
<a:schemeClr val="phClr"/>
</a:solidFill>
<a:prstDash val="solid"/>
</a:ln>
</a:lnStyleLst>
<a:effectStyleLst>
<a:effectStyle>
<a:effectLst>
<a:outerShdw blurRad="40000" dist="20000" dir="5400000" rotWithShape="0">
<a:srgbClr val="000000">
<a:alpha val="38000"/>
</a:srgbClr>
</a:outerShdw>
</a:effectLst>
</a:effectStyle>
<a:effectStyle>
<a:effectLst>
<a:outerShdw blurRad="40000" dist="23000" dir="5400000" rotWithShape="0">
<a:srgbClr val="000000">
<a:alpha val="35000"/>
</a:srgbClr>
</a:outerShdw>
</a:effectLst>
</a:effectStyle>
<a:effectStyle>
<a:effectLst>
<a:outerShdw blurRad="40000" dist="23000" dir="5400000" rotWithShape="0">
<a:srgbClr val="000000">
<a:alpha val="35000"/>
</a:srgbClr>
</a:outerShdw>
</a:effectLst>
<a:scene3d>
<a:camera prst="orthographicFront">
<a:rot lat="0" lon="0" rev="0"/>
</a:camera>
<a:lightRig rig="threePt" dir="t">
<a:rot lat="0" lon="0" rev="1200000"/>
</a:lightRig>
</a:scene3d>
<a:sp3d>
<a:bevelT w="63500" h="25400"/>
</a:sp3d>
</a:effectStyle>
</a:effectStyleLst>
<a:bgFillStyleLst>
<a:solidFill>
<a:schemeClr val="phClr"/>
</a:solidFill>
<a:gradFill rotWithShape="1">
<a:gsLst>
<a:gs pos="0">
<a:schemeClr val="phClr">
<a:tint val="40000"/>
<a:satMod val="350000"/>
</a:schemeClr>
</a:gs>
<a:gs pos="40000">
<a:schemeClr val="phClr">
<a:tint val="45000"/>
<a:shade val="99000"/>
<a:satMod val="350000"/>
</a:schemeClr>
</a:gs>
<a:gs pos="100000">
<a:schemeClr val="phClr">
<a:shade val="20000"/>
<a:satMod val="255000"/>
</a:schemeClr>
</a:gs>
</a:gsLst>
<a:path path="circle">
<a:fillToRect l="50000" t="-80000" r="50000" b="180000"/>
</a:path>
</a:gradFill>
<a:gradFill rotWithShape="1">
<a:gsLst>
<a:gs pos="0">
<a:schemeClr val="phClr">
<a:tint val="80000"/>
<a:satMod val="300000"/>
</a:schemeClr>
</a:gs>
<a:gs pos="100000">
<a:schemeClr val="phClr">
<a:shade val="30000"/>
<a:satMod val="200000"/>
</a:schemeClr>
</a:gs>
</a:gsLst>
<a:path path="circle">
<a:fillToRect l="50000" t="50000" r="50000" b="50000"/>
</a:path>
</a:gradFill>
</a:bgFillStyleLst>
</a:fmtScheme>
</a:themeElements>
<a:objectDefaults/>
<a:extraClrSchemeLst/>
</a:theme>',
            p_eof         => true
        );

        zip_util_pkg.add_file(t_excel, 'xl/theme/theme1.xml', t_xxx);
        t_xxx := null;
        for s in 1..workbook.sheets_tab.count loop
            t_col_min := 16384;
            t_col_max := 1;
            t_row_ind := workbook.sheets_tab(s).sheet_rows_tab.first;
            while t_row_ind is not null loop
                t_col_min := least(t_col_min,
                                   workbook.sheets_tab(s).sheet_rows_tab(t_row_ind).first);

                t_col_max := greatest(t_col_max,
                                      workbook.sheets_tab(s).sheet_rows_tab(t_row_ind).last);

                t_row_ind := workbook.sheets_tab(s).sheet_rows_tab.next(t_row_ind);
            end loop;

            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships" xmlns:xdr="http://schemas.openxmlformats.org/drawingml/2006/spreadsheetDrawing" xmlns:x14="http://schemas.microsoft.com/office/spreadsheetml/2009/9/main" xmlns:mc="http://schemas.openxmlformats.org/markup-compatibility/2006" mc:Ignorable="x14ac" xmlns:x14ac="http://schemas.microsoft.com/office/spreadsheetml/2009/9/ac">
<dimension ref="'
                                 || alfan_col(t_col_min)
                                 || workbook.sheets_tab(s).sheet_rows_tab.first
                                 || ':'
                                 || alfan_col(t_col_max)
                                 || workbook.sheets_tab(s).sheet_rows_tab.last
                                 || '"/>
<sheetViews>
<sheetView'
                                 ||
                                 case
                                     when s = 1 then
                                         ' tabSelected="1"'
                                 end
                                 || ' workbookViewId="0">'
            );

            if
                workbook.sheets_tab(s).pi_freeze_rows > 0
                and workbook.sheets_tab(s).pi_freeze_cols > 0
            then
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<pane xSplit="'
                                     || to_char(workbook.sheets_tab(s).pi_freeze_cols)
                                     || '" '
                                     || 'ySplit="'
                                     || to_char(workbook.sheets_tab(s).pi_freeze_rows)
                                     || '" '
                                     || 'topLeftCell="'
                                     || alfan_col(workbook.sheets_tab(s).pi_freeze_cols + 1)
                                     || to_char(workbook.sheets_tab(s).pi_freeze_rows + 1)
                                     || '" '
                                     || 'activePane="bottomLeft" state="frozen"/>'
                );
            else
                if workbook.sheets_tab(s).pi_freeze_rows > 0 then
                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<pane ySplit="'
                                         || to_char(workbook.sheets_tab(s).pi_freeze_rows)
                                         || '" topLeftCell="A'
                                         || to_char(workbook.sheets_tab(s).pi_freeze_rows + 1)
                                         || '" activePane="bottomLeft" state="frozen"/>'
                    );
                end if;

                if workbook.sheets_tab(s).pi_freeze_cols > 0 then
                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<pane xSplit="'
                                         || to_char(workbook.sheets_tab(s).pi_freeze_cols)
                                         || '" topLeftCell="'
                                         || alfan_col(workbook.sheets_tab(s).pi_freeze_cols + 1)
                                         || '1" activePane="bottomLeft" state="frozen"/>'
                    );

                end if;

            end if;

            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '</sheetView>
</sheetViews>
<sheetFormatPr defaultRowHeight="15" x14ac:dyDescent="0.25"/>'
            );
            if workbook.sheets_tab(s).widths_tab_tab.count > 0 then
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<cols>'
                );
                t_col_ind := workbook.sheets_tab(s).widths_tab_tab.first;
                while t_col_ind is not null loop
                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<col min="'
                                         || to_char(t_col_ind)
                                         || '" max="'
                                         || to_char(t_col_ind)
                                         || '" width="'
                                         || to_char(
                            workbook.sheets_tab(s).widths_tab_tab(t_col_ind),
                            'TM9',
                            'NLS_NUMERIC_CHARACTERS=.,'
                        )
                                         || '" customWidth="1"/>'
                    );

                    t_col_ind := workbook.sheets_tab(s).widths_tab_tab.next(t_col_ind);
                end loop;

                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '</cols>'
                );
            end if;

            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '<sheetData>'
            );
            t_row_ind := workbook.sheets_tab(s).sheet_rows_tab.first;
            while t_row_ind is not null loop
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<row r="'
                                     || t_row_ind
                                     || '" spans="'
                                     || to_char(t_col_min)
                                     || ':'
                                     || to_char(t_col_max)
                                     || '">'
                );

                t_col_ind := workbook.sheets_tab(s).sheet_rows_tab(t_row_ind).first;
                while t_col_ind is not null loop
                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<c r="'
                                         || alfan_col(t_col_ind)
                                         || to_char(t_row_ind)
                                         || '"'
                                         || ' '
                                         || workbook.sheets_tab(s).sheet_rows_tab(t_row_ind)(t_col_ind).vc_style_def
                                         || '>'
                                         ||
                                         case
                                             when workbook.sheets_tab(s).sheet_rows_tab(t_row_ind)(t_col_ind).formula is not null then
                                                 '<f>'
                                                 || to_char(workbook.sheets_tab(s).sheet_rows_tab(t_row_ind)(t_col_ind).formula)
                                                 || '</f>'
                                         end
                                         || '<v>'
                                         || to_char(workbook.sheets_tab(s).sheet_rows_tab(t_row_ind)(t_col_ind).nn_value_id,
                                                    'TM9',
                                                    'NLS_NUMERIC_CHARACTERS=.,')
                                         || '</v></c>'
                    );

                    t_col_ind := workbook.sheets_tab(s).sheet_rows_tab(t_row_ind).next(t_col_ind);

                end loop;

                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '</row>'
                );
                t_row_ind := workbook.sheets_tab(s).sheet_rows_tab.next(t_row_ind);
            end loop;

            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '</sheetData>'
            );
            for a in 1..workbook.sheets_tab(s).autofilters_tab.count loop
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<autoFilter ref="'
                                     || alfan_col(nvl(workbook.sheets_tab(s).autofilters_tab(a).pi_column_start,
                                                      t_col_min))
                                     || to_char(nvl(workbook.sheets_tab(s).autofilters_tab(a).pi_row_start,
                                                    workbook.sheets_tab(s).sheet_rows_tab.first))
                                     || ':'
                                     || alfan_col(coalesce(workbook.sheets_tab(s).autofilters_tab(a).pi_column_end,
                                                           workbook.sheets_tab(s).autofilters_tab(a).pi_column_start,
                                                           t_col_max))
                                     || to_char(nvl(workbook.sheets_tab(s).autofilters_tab(a).pi_row_end,
                                                    workbook.sheets_tab(s).sheet_rows_tab.last))
                                     || '"/>'
                );
            end loop;

            if workbook.sheets_tab(s).mergecells_tab.count > 0 then
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<mergeCells count="'
                                     || to_char(workbook.sheets_tab(s).mergecells_tab.count)
                                     || '">'
                );

                for m in 1..workbook.sheets_tab(s).mergecells_tab.count loop
                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<mergeCell ref="'
                                         || workbook.sheets_tab(s).mergecells_tab(m)
                                         || '"/>'
                    );
                end loop;

                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '</mergeCells>'
                );
            end if;
         --
            if workbook.sheets_tab(s).validations_tab.count > 0 then
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<dataValidations count="'
                                     || to_char(workbook.sheets_tab(s).validations_tab.count)
                                     || '">'
                );

                for m in 1..workbook.sheets_tab(s).validations_tab.count loop
                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<dataValidation'
                                         || ' type="'
                                         || workbook.sheets_tab(s).validations_tab(m).vc_validation_type
                                         || '"'
                                         || ' errorStyle="'
                                         || workbook.sheets_tab(s).validations_tab(m).vc_errorstyle
                                         || '"'
                                         || ' allowBlank="'
                                         ||
                                         case
                                             when nvl(workbook.sheets_tab(s).validations_tab(m).bo_allowblank,
                                                      true) then
                                                 '1'
                                             else
                                                 '0'
                                         end
                                         || '"'
                                         || ' sqref="'
                                         || workbook.sheets_tab(s).validations_tab(m).vc_sqref
                                         || '"'
                    );

                    if workbook.sheets_tab(s).validations_tab(m).vc_prompt is not null then
                        clob_vc_concat(
                            p_clob        => t_xxx,
                            p_vc_buffer   => t_tmp,
                            p_vc_addition => ' showInputMessage="1" prompt="'
                                             || workbook.sheets_tab(s).validations_tab(m).vc_prompt
                                             || '"'
                        );

                        if workbook.sheets_tab(s).validations_tab(m).vc_title is not null then
                            clob_vc_concat(
                                p_clob        => t_xxx,
                                p_vc_buffer   => t_tmp,
                                p_vc_addition => ' promptTitle="'
                                                 || workbook.sheets_tab(s).validations_tab(m).vc_title
                                                 || '"'
                            );

                        end if;

                    end if;

                    if workbook.sheets_tab(s).validations_tab(m).bo_showerrormessage then
                        clob_vc_concat(
                            p_clob        => t_xxx,
                            p_vc_buffer   => t_tmp,
                            p_vc_addition => ' showErrorMessage="1"'
                        );
                        if workbook.sheets_tab(s).validations_tab(m).vc_error_title is not null then
                            clob_vc_concat(
                                p_clob        => t_xxx,
                                p_vc_buffer   => t_tmp,
                                p_vc_addition => ' errorTitle="'
                                                 || workbook.sheets_tab(s).validations_tab(m).vc_error_title
                                                 || '"'
                            );

                        end if;

                        if workbook.sheets_tab(s).validations_tab(m).vc_error_txt is not null then
                            clob_vc_concat(
                                p_clob        => t_xxx,
                                p_vc_buffer   => t_tmp,
                                p_vc_addition => ' error="'
                                                 || workbook.sheets_tab(s).validations_tab(m).vc_error_txt
                                                 || '"'
                            );
                        end if;

                    end if;

                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '>'
                    );
                    if workbook.sheets_tab(s).validations_tab(m).vc_formula1 is not null then
                        clob_vc_concat(
                            p_clob        => t_xxx,
                            p_vc_buffer   => t_tmp,
                            p_vc_addition => '<formula1>'
                                             || workbook.sheets_tab(s).validations_tab(m).vc_formula1
                                             || '</formula1>'
                        );
                    end if;

                    if workbook.sheets_tab(s).validations_tab(m).vc_formula2 is not null then
                        clob_vc_concat(
                            p_clob        => t_xxx,
                            p_vc_buffer   => t_tmp,
                            p_vc_addition => '<formula2>'
                                             || workbook.sheets_tab(s).validations_tab(m).vc_formula2
                                             || '</formula2>'
                        );
                    end if;

                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '</dataValidation>'
                    );
                end loop;

                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '</dataValidations>'
                );
            end if;

            if workbook.sheets_tab(s).hyperlinks_tab.count > 0 then
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<hyperlinks>'
                );
                for h in 1..workbook.sheets_tab(s).hyperlinks_tab.count loop
                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<hyperlink ref="'
                                         || workbook.sheets_tab(s).hyperlinks_tab(h).vc_cell
                                         || '" r:id="rId'
                                         || to_char(h)
                                         || '"/>'
                    );
                end loop;

                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '</hyperlinks>'
                );
            end if;

            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '<pageMargins left="0.7" right="0.7" top="0.75" bottom="0.75" header="0.3" footer="0.3"/>'
            );
            if workbook.sheets_tab(s).comments_tab.count > 0 then
            -- AMEI, 20141129 Bugfix for
            -- t_xxx := t_xxx || '<legacyDrawing r:id="rId' || (workbook.sheets_tab (s).hyperlinks_tab.COUNT + 1) || '"/>';
            -- Raised ORA-06502: PL/SQL: numerischer oder Wertefehler,
            -- occurs when a at least on column has a Help Text,
            -- occurs NOT when NONE column has a Help Text at all.
            -- Bugfix by explicit conversion TO_CHAR(...)
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<legacyDrawing r:id="rId'
                                     || to_char(workbook.sheets_tab(s).hyperlinks_tab.count + 1)
                                     || '"/>'
                );
            end if;

            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '</worksheet>',
                p_eof         => true
            );

            zip_util_pkg.add_file(t_excel,
                                  'xl/worksheets/sheet'
                                  || to_char(s)
                                  || '.xml',
                                  t_xxx);

            t_xxx := null;
            if workbook.sheets_tab(s).hyperlinks_tab.count > 0
            or workbook.sheets_tab(s).comments_tab.count > 0 then
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">'
                );
                if workbook.sheets_tab(s).comments_tab.count > 0 then
                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<Relationship Id="rId'
                                         || to_char(workbook.sheets_tab(s).hyperlinks_tab.count + 2)
                                         || '" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/comments" Target="../comments'
                                         || s
                                         || '.xml"/>'
                    );

                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<Relationship Id="rId'
                                         || to_char(workbook.sheets_tab(s).hyperlinks_tab.count + 1)
                                         || '" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/vmlDrawing" Target="../drawings/vmlDrawing'
                                         || to_char(s)
                                         || '.vml"/>'
                    );

                end if;

                for h in 1..workbook.sheets_tab(s).hyperlinks_tab.count loop
                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<Relationship Id="rId'
                                         || to_char(h)
                                         || '" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/hyperlink" Target="'
                                         || workbook.sheets_tab(s).hyperlinks_tab(h).vc_url
                                         || '" TargetMode="External"/>'
                    );
                end loop;

                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '</Relationships>',
                    p_eof         => true
                );

                zip_util_pkg.add_file(t_excel,
                                      'xl/worksheets/_rels/sheet'
                                      || to_char(s)
                                      || '.xml.rels',
                                      t_xxx);

                t_xxx := null;
            end if;

            if workbook.sheets_tab(s).comments_tab.count > 0 then
                declare
                    cnt        pls_integer;
                    author_ind st_author;
                begin
                    gv_authors_tab.delete;
                    for c in 1..workbook.sheets_tab(s).comments_tab.count loop
                        gv_authors_tab(workbook.sheets_tab(s).comments_tab(c).vc_author) := 0;
                    end loop;

                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<comments xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">
<authors>'
                    );
                    cnt := 0;
                    author_ind := gv_authors_tab.first;
                    while author_ind is not null
                          or gv_authors_tab.next(author_ind) is not null loop
                        gv_authors_tab(author_ind) := cnt;
                        clob_vc_concat(
                            p_clob        => t_xxx,
                            p_vc_buffer   => t_tmp,
                            p_vc_addition => '<author>'
                                             || author_ind
                                             || '</author>'
                        );

                        cnt := cnt + 1;
                        author_ind := gv_authors_tab.next(author_ind);
                    end loop;

                end;

                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '</authors><commentList>'
                );
                for c in 1..workbook.sheets_tab(s).comments_tab.count loop
                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<comment ref="'
                                         || alfan_col(workbook.sheets_tab(s).comments_tab(c).pi_column_nr)
                                         || to_char(workbook.sheets_tab(s).comments_tab(c).pi_row_nr)
                                         || '" authorId="'
                                         || gv_authors_tab(workbook.sheets_tab(s).comments_tab(c).vc_author)
                                         || '"><text>'
                    );

                    if workbook.sheets_tab(s).comments_tab(c).vc_author is not null then
                        clob_vc_concat(
                            p_clob        => t_xxx,
                            p_vc_buffer   => t_tmp,
                            p_vc_addition => '<r><rPr><b/><sz val="9"/><color indexed="81"/><rFont val="Tahoma"/><charset val="1"/></rPr><t xml:space="preserve">'
                                             || workbook.sheets_tab(s).comments_tab(c).vc_author
                                             || ':</t></r>'
                        );

                    end if;

                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<r><rPr><sz val="9"/><color indexed="81"/><rFont val="Tahoma"/><charset val="1"/></rPr><t xml:space="preserve">'
                                         ||
                                         case
                                             when workbook.sheets_tab(s).comments_tab(c).vc_author is not null then
                                                 ''
                                         end
                                         || workbook.sheets_tab(s).comments_tab(c).vc_text
                                         || '</t></r></text></comment>'
                    );

                end loop;

                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '</commentList></comments>',
                    p_eof         => true
                );

                zip_util_pkg.add_file(t_excel,
                                      'xl/comments'
                                      || to_char(s)
                                      || '.xml',
                                      t_xxx);

                t_xxx := null;
                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '<xml xmlns:v="urn:schemas-microsoft-com:vml" xmlns:o="urn:schemas-microsoft-com:office:office" xmlns:x="urn:schemas-microsoft-com:office:excel">
<o:shapelayout v:ext="edit"><o:idmap v:ext="edit" data="2"/></o:shapelayout>
<v:shapetype id="_x0000_t202" coordsize="21600,21600" o:spt="202" path="m,l,21600r21600,l21600,xe"><v:stroke joinstyle="miter"/><v:path gradientshapeok="t" o:connecttype="rect"/></v:shapetype>'
                );
                for c in 1..workbook.sheets_tab(s).comments_tab.count loop
                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<v:shape id="_x0000_s'
                                         || to_char(c)
                                         || '" type="#_x0000_t202" style="position:absolute;margin-left:35.25pt;margin-top:3pt;z-index:'
                                         || to_char(c)
                                         || ';visibility:hidden;" fillcolor="#ffffe1" o:insetmode="auto">
<v:fill color2="#ffffe1"/><v:shadow on="t" color="black" obscured="t"/><v:path o:connecttype="none"/>
<v:textbox style="mso-direction-alt:auto"><div style="text-align:left"></div></v:textbox>
<x:ClientData ObjectType="Note"><x:MoveWithCells/><x:SizeWithCells/>'
                    );

                    t_w := workbook.sheets_tab(s).comments_tab(c).pi_width;
                    t_c := 1;
                    loop
                        if workbook.sheets_tab(s).widths_tab_tab.exists(workbook.sheets_tab(s).comments_tab(c).pi_column_nr + t_c) then
                            t_cw := 256 * workbook.sheets_tab(s).widths_tab_tab(workbook.sheets_tab(s).comments_tab(c).pi_column_nr +
                            t_c);

                            t_cw := trunc((t_cw + 18) / 256 * 7);                                              -- assume default 11 point Calibri
                        else
                            t_cw := 64;
                        end if;

                        exit when t_w < t_cw;
                        t_c := t_c + 1;
                        t_w := t_w - t_cw;
                    end loop;

                    t_h := workbook.sheets_tab(s).comments_tab(c).pi_height;
                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<x:Anchor>'
                                         || to_char(workbook.sheets_tab(s).comments_tab(c).pi_column_nr)
                                         || ',15,'
                                         || to_char(workbook.sheets_tab(s).comments_tab(c).pi_row_nr)
                                         || ',30,'
                                         || to_char(workbook.sheets_tab(s).comments_tab(c).pi_column_nr + t_c - 1)
                                         || ','
                                         || to_char(round(t_w))
                                         || ','
                                         || to_char(workbook.sheets_tab(s).comments_tab(c).pi_row_nr + 1 + trunc(t_h / 20))
                                         || ','
                                         || to_char(mod(t_h, 20))
                                         || '</x:Anchor>'
                    );

                    clob_vc_concat(
                        p_clob        => t_xxx,
                        p_vc_buffer   => t_tmp,
                        p_vc_addition => '<x:AutoFill>false</x:AutoFill><x:Row>'
                                         || to_char(workbook.sheets_tab(s).comments_tab(c).pi_row_nr - 1)
                                         || '</x:Row><x:Column>'
                                         || to_char(workbook.sheets_tab(s).comments_tab(c).pi_column_nr - 1)
                                         || '</x:Column></x:ClientData></v:shape>'
                    );

                end loop;

                clob_vc_concat(
                    p_clob        => t_xxx,
                    p_vc_buffer   => t_tmp,
                    p_vc_addition => '</xml>',
                    p_eof         => true
                );

                zip_util_pkg.add_file(t_excel,
                                      'xl/drawings/vmlDrawing'
                                      || to_char(s)
                                      || '.vml',
                                      t_xxx);

                t_xxx := null;
            end if;

        end loop;

        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
<Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/sharedStrings" Target="sharedStrings.xml"/>
<Relationship Id="rId2" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/>
<Relationship Id="rId3" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/theme" Target="theme/theme1.xml"/>'
        );
        for s in 1..workbook.sheets_tab.count loop
            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '<Relationship Id="rId'
                                 || to_char(9 + s)
                                 || '" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet" Target="worksheets/sheet'
                                 || to_char(s)
                                 || '.xml"/>'
            );
        end loop;

        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '</Relationships>',
            p_eof         => true
        );

        zip_util_pkg.add_file(t_excel, 'xl/_rels/workbook.xml.rels', t_xxx);
        t_xxx := null;
        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '<?xml version="1.0" encoding="UTF-8" standalone="yes"?><sst xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main" count="'
                             || workbook.pi_str_cnt
                             || '" uniqueCount="'
                             || to_char(workbook.strings_tab.count)
                             || '">'
        );

        for i in 0..workbook.str_ind_tab.count - 1 loop
            clob_vc_concat(
                p_clob        => t_xxx,
                p_vc_buffer   => t_tmp,
                p_vc_addition => '<si><t>'
                                 || dbms_xmlgen.convert(substr(
                    workbook.str_ind_tab(i),
                    1,
                    32000
                ))
                                 || '</t></si>'
            );
        end loop;

        clob_vc_concat(
            p_clob        => t_xxx,
            p_vc_buffer   => t_tmp,
            p_vc_addition => '</sst>',
            p_eof         => true
        );

        zip_util_pkg.add_file(t_excel, 'xl/sharedStrings.xml', t_xxx);
        t_xxx := null;
        zip_util_pkg.finish_zip(t_excel);
        clear_workbook;
        return t_excel;
    end finish;

    function query2sheet (
        p_sql            varchar2,
        p_column_headers boolean := true,
        p_sheet          pls_integer := null
    ) return blob as

        t_sheet     pls_integer;
        t_c         integer;
        t_col_cnt   integer;
        t_desc_tab  dbms_sql.desc_tab2;
        d_tab       dbms_sql.date_table;
        n_tab       dbms_sql.number_table;
        v_tab       dbms_sql.varchar2_table;
        t_bulk_size pls_integer := 200;
        t_r         integer;
        t_cur_row   pls_integer;
    begin
        t_sheet := coalesce(p_sheet, new_sheet);
        t_c := dbms_sql.open_cursor;
        dbms_sql.parse(t_c, p_sql, dbms_sql.native);
        dbms_sql.describe_columns2(t_c, t_col_cnt, t_desc_tab);
        for c in 1..t_col_cnt loop
            if p_column_headers then
                cell(c,
                     1,
                     t_desc_tab(c).col_name,
                     p_sheet => t_sheet);
            end if;

            case
                when t_desc_tab(c).col_type in ( 2, 100, 101 ) then
                    dbms_sql.define_array(t_c, c, n_tab, t_bulk_size, 1);
                when t_desc_tab(c).col_type in ( 12, 178, 179, 180, 181,
                                                 231 ) then
                    dbms_sql.define_array(t_c, c, d_tab, t_bulk_size, 1);
                when t_desc_tab(c).col_type in ( 1, 8, 9, 96, 112 ) then
                    dbms_sql.define_array(t_c, c, v_tab, t_bulk_size, 1);
                else
                    null;
            end case;

        end loop;

        t_cur_row :=
            case
                when p_column_headers then
                    2
                else
                    1
            end;
        t_r := dbms_sql.execute(t_c);
        loop
            t_r := dbms_sql.fetch_rows(t_c);
            if t_r > 0 then
                for c in 1..t_col_cnt loop
                    case
                        when t_desc_tab(c).col_type in ( 2, 100, 101 ) then
                            dbms_sql.column_value(t_c, c, n_tab);
                            for i in 0..t_r - 1 loop
                                if n_tab(i + n_tab.first) is not null then
                                    cell(c,
                                         t_cur_row + i,
                                         n_tab(i + n_tab.first),
                                         p_sheet => t_sheet);

                                end if;
                            end loop;

                            n_tab.delete;
                        when t_desc_tab(c).col_type in ( 12, 178, 179, 180, 181,
                                                         231 ) then
                            dbms_sql.column_value(t_c, c, d_tab);
                            for i in 0..t_r - 1 loop
                                if d_tab(i + d_tab.first) is not null then
                                    cell(c,
                                         t_cur_row + i,
                                         d_tab(i + d_tab.first),
                                         p_sheet => t_sheet);

                                end if;
                            end loop;

                            d_tab.delete;
                        when t_desc_tab(c).col_type in ( 1, 8, 9, 96, 112 ) then
                            dbms_sql.column_value(t_c, c, v_tab);
                            for i in 0..t_r - 1 loop
                                if v_tab(i + v_tab.first) is not null then
                                    cell(c,
                                         t_cur_row + i,
                                         v_tab(i + v_tab.first),
                                         p_sheet => t_sheet);

                                end if;
                            end loop;

                            v_tab.delete;
                        else
                            null;
                    end case;
                end loop;

            end if;

            exit when t_r != t_bulk_size;
            t_cur_row := t_cur_row + t_r;
        end loop;

        dbms_sql.close_cursor(t_c);
        return finish;
    exception
        when others then
            if dbms_sql.is_open(t_c) then
                dbms_sql.close_cursor(t_c);
            end if;
            return null;
    end query2sheet;

    function finish2 (
        p_clob                 in out nocopy clob,
        p_columns              pls_integer,
        p_rows                 pls_integer,
        p_xlsx_date_format     varchar2,
        p_xlsx_datetime_format varchar2
    ) return blob as
        t_excel blob;
        t_xxx   clob;
        t_str   varchar2(32767);
    begin
        dbms_lob.createtemporary(t_excel, true);
        dbms_lob.createtemporary(t_xxx, true);
	  --
        t_str := '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<worksheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main"
           xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
	<dimension ref="A1:'
                 || alfan_col(p_columns)
                 || p_rows
                 || '"/>
	<sheetViews>
		<sheetView tabSelected="1"
		           workbookViewId="0">
			<pane ySplit="1"
			      topLeftCell="A2"
			      activePane="bottomLeft"
			      state="frozen"/>
			<selection pane="bottomLeft"
			           activeCell="A2"
			           sqref="A2"/>
		</sheetView>
	</sheetViews><sheetData>';
        dbms_lob.writeappend(t_xxx,
                             length(t_str),
                             t_str);
        dbms_lob.append(t_xxx, p_clob);
        dbms_lob.freetemporary(p_clob);
        t_str := '</sheetData><autoFilter ref="A1:'
                 || alfan_col(p_columns)
                 || p_rows
                 || '"/>
</worksheet>';
        dbms_lob.writeappend(t_xxx,
                             length(t_str),
                             t_str);
        zip_util_pkg.add_file(t_excel, 'xl/worksheets/sheet1.xml', t_xxx);
        dbms_lob.trim(t_xxx, 0);
      --
        t_str := '<?xml version="1.0" encoding="utf-8" standalone="yes"?>
<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
	<Default Extension="xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.sheet.main+xml" />
	<Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml" />
	<Override PartName="/xl/worksheets/sheet1.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.worksheet+xml" />
	<Override PartName="/xl/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.spreadsheetml.styles+xml" />
	<Override PartName="/docProps/core.xml" ContentType="application/vnd.openxmlformats-package.core-properties+xml"/>
</Types>';
        dbms_lob.writeappend(t_xxx,
                             length(t_str),
                             t_str);
        zip_util_pkg.add_file(t_excel, '[Content_Types].xml', t_xxx);
        dbms_lob.trim(t_xxx, 0);
      --
        t_str := '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
	<Relationship Target="xl/workbook.xml" Id="r_main" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument"/>
	<Relationship Target="docProps/core.xml" Id="r_props" Type="http://schemas.openxmlformats.org/package/2006/relationships/metadata/core-properties"/>
</Relationships>';
        dbms_lob.writeappend(t_xxx,
                             length(t_str),
                             t_str);
        zip_util_pkg.add_file(t_excel, '_rels/.rels', t_xxx);
        dbms_lob.trim(t_xxx, 0);
      --
        t_str := '<?xml version="1.0" encoding="utf-8" standalone="yes"?>
<workbook xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main"
          xmlns:r="http://schemas.openxmlformats.org/officeDocument/2006/relationships">
	<sheets>
		<sheet name="Sheet1"
		       sheetId="1"
		       r:id="r_sheet1" />
	</sheets>
	<definedNames>
		<definedName name="_xlnm._FilterDatabase"
		             localSheetId="0"
		             hidden="1">Sheet1!$A$1:'
                 || alfan_col(p_columns)
                 || '$'
                 || p_rows
                 || '</definedName>
	</definedNames>
</workbook>';

        dbms_lob.writeappend(t_xxx,
                             length(t_str),
                             t_str);
        zip_util_pkg.add_file(t_excel, 'xl/workbook.xml', t_xxx);
        dbms_lob.trim(t_xxx, 0);
      --
        t_str := '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<cp:coreProperties xmlns:cp="http://schemas.openxmlformats.org/package/2006/metadata/core-properties"
                   xmlns:dc="http://purl.org/dc/elements/1.1/"
                   xmlns:dcterms="http://purl.org/dc/terms/"
                   xmlns:dcmitype="http://purl.org/dc/dcmitype/"
                   xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
	<dc:creator>'
                 || nvl(
            sys_context('APEX$SESSION', 'APP_USER'),
            sys_context('userenv', 'os_user')
        )
                 || '</dc:creator>
	<cp:lastModifiedBy>'
                 || nvl(
            sys_context('APEX$SESSION', 'APP_USER'),
            sys_context('userenv', 'os_user')
        )
                 || '</cp:lastModifiedBy>
	<dcterms:created xsi:type="dcterms:W3CDTF">'
                 || to_char(sysdate, 'yyyy-mm-dd"T"hh24:mi:ss')
                 || '</dcterms:created>
	<dcterms:modified xsi:type="dcterms:W3CDTF">'
                 || to_char(sysdate, 'yyyy-mm-dd"T"hh24:mi:ss')
                 || '</dcterms:modified>
</cp:coreProperties>';

        dbms_lob.writeappend(t_xxx,
                             length(t_str),
                             t_str);
        zip_util_pkg.add_file(t_excel, 'docProps/core.xml', t_xxx);
        dbms_lob.trim(t_xxx, 0);
      --
        t_str := '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<styleSheet xmlns="http://schemas.openxmlformats.org/spreadsheetml/2006/main">
	<numFmts count="2">
		<numFmt numFmtId="1000"
		        formatCode="'
                 || orafmt2excel(p_xlsx_date_format)
                 || '" />
		<numFmt numFmtId="1001"
		        formatCode="'
                 || orafmt2excel(p_xlsx_datetime_format)
                 || '" />
	</numFmts>
	<fonts count="2">
		<font />
		<font>
			<b/>
		</font>
	</fonts>
	<fills count="3">
		<fill>
			<patternFill patternType="none"/>
		</fill>
		<fill>
			<patternFill patternType="gray125"/>
		</fill>
		<fill>
			<patternFill patternType="solid">
				<fgColor rgb="FFE1E1E1"/>
				<bgColor indexed="64"/>
			</patternFill>
		</fill>
	</fills>
	<borders count="1">
		<border />
	</borders>
	<cellStyleXfs count="1">
		<xf />
	</cellStyleXfs>
	<cellXfs count="4">
		<xf />
		<xf fontId="1" fillId="2" applyFont="1" applyFill="1"/>
		<xf numFmtId="1000" />
		<xf numFmtId="1001" />
	</cellXfs>
</styleSheet>';

        dbms_lob.writeappend(t_xxx,
                             length(t_str),
                             t_str);
        zip_util_pkg.add_file(t_excel, 'xl/styles.xml', t_xxx);
        dbms_lob.trim(t_xxx, 0);
      --
        t_str := '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>
<Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships">
	<Relationship Target="worksheets/sheet1.xml" Id="r_sheet1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/worksheet"/>
	<Relationship Target="styles.xml" Id="r_styles" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles"/>
</Relationships>';
        dbms_lob.writeappend(t_xxx,
                             length(t_str),
                             t_str);
        zip_util_pkg.add_file(t_excel, 'xl/_rels/workbook.xml.rels', t_xxx);
        dbms_lob.trim(t_xxx, 0);
      --
        zip_util_pkg.finish_zip(t_excel);
        dbms_lob.freetemporary(t_xxx);
        return t_excel;
    exception
        when others then
            raise_application_error(-20002, '|+|'
                                            || sqlerrm
                                            || ','
                                            || dbms_utility.format_error_backtrace
                                            || '|+|');
    end finish2;

    function query2sheet2 (
        p_sql                  varchar2,
        p_xlsx_date_format     varchar2 := 'dd/mm/yyyy',
        p_xlsx_datetime_format varchar2 := 'dd/mm/yyyy hh24:mi:ss'
    ) return blob as

        t_c           integer;
        t_r           integer;
        t_desc_tab    dbms_sql.desc_tab2;
        t_clob_sql    clob;
        t_clob_result clob;
        t_column_name varchar2(30);
        t_column_type varchar2(10);
        t_str         varchar2(32767);
        t_cols_count  pls_integer := 0;
        t_rows_count  pls_integer := 0;
    begin
        dbms_lob.createtemporary(t_clob_sql, true);
        t_c := dbms_sql.open_cursor;
        dbms_sql.parse(t_c, p_sql, dbms_sql.native);
        dbms_sql.describe_columns2(t_c, t_cols_count, t_desc_tab);
        t_str := 'select xmlserialize(content xmlagg(t_xml)) as t_xml, count(*) as cnt from ( select ' || 'xmlelement("row",';
        dbms_lob.writeappend(t_clob_sql,
                             length(t_str),
                             t_str);
        for c in 1..t_cols_count loop
            t_column_name := t_desc_tab(c).col_name;
            t_str := 'xmlelement("c",xmlattributes(''inlineStr'' as "t",''1'' as "s"),xmlelement("is",xmlelement("t",xmlcdata('''
                     || t_column_name
                     || '''))))'
                     ||
                case
                    when c != t_cols_count then
                        ','
                end;

            dbms_lob.writeappend(t_clob_sql,
                                 length(t_str),
                                 t_str);
        end loop;

        t_str := ') as t_xml from dual ';
        dbms_lob.writeappend(t_clob_sql,
                             length(t_str),
                             t_str);
        t_str := ' union all select ' || 'xmlelement("row",';
        dbms_lob.writeappend(t_clob_sql,
                             length(t_str),
                             t_str);
        for c in 1..t_cols_count loop
            t_column_name := t_desc_tab(c).col_name;
            t_column_type :=
                case
                    when t_desc_tab(c).col_type in ( 2, 100, 101 ) then
                        'n' -- number
                    when t_desc_tab(c).col_type in ( 12, 178, 179, 180, 181,
                                                     231 ) then
                        'd' -- date
                    when t_desc_tab(c).col_type in ( 1, 9, 96, 112 ) then
                        'inlineStr' -- char
                    when t_desc_tab(c).col_type in ( 8 ) then
                        'long' -- long
                    else
                        'other'
                end;

            t_str := 'xmlelement("c",'
                     || 'xmlattributes('''
                     ||
                case
                    when t_column_type in ( 'long', 'other' ) then
                        'inlineStr'
                    else
                        t_column_type
                end
                     || ''' as "t"'
                     ||
                case
                    when t_column_type != 'd' then
                        '),'
                    else
                        ',case when nvl(trunc('
                        || t_column_name
                        || '),trunc(sysdate))=nvl('
                        || t_column_name
                        || ',trunc(sysdate)) then ''2'' else ''3'' end as "s"),'
                end
                     ||
                case
                    when t_column_type = 'inlineStr' then
                        'xmlelement("is",xmlelement("t",xmlcdata('
                        || t_column_name
                        || ')))'
                    when t_column_type = 'long'      then
                        'xmlelement("is",xmlelement("t",xmlcdata(''I don''''t know how to select longs'')))'
                    when t_column_type = 'other'     then
                        'xmlelement("is",xmlelement("t",xmlcdata(to_clob('
                        || t_column_name
                        || '))))'
                    else
                        'case '
                        || 'when '
                        || t_column_name
                        || ' is not null then xmlelement("v",'
                        ||
                        case
                            when t_column_type = 'd' then
                                    'case when nvl(trunc('
                                    || t_column_name
                                    || '),trunc(sysdate))=nvl('
                                    || t_column_name
                                    || ',trunc(sysdate)) then to_char('
                                    || t_column_name
                                    || ',''yyyymmdd'') else to_char('
                                    || t_column_name
                                    || ',''yyyymmdd"T"hh24miss'') end'
                            else
                                'xmlcdata('
                                || t_column_name
                                || ')'
                        end
                        || ') '
                        || 'else xmlelement("v") '
                        || 'end'
                end
                     || ')'
                     ||
                case
                    when c != t_cols_count then
                        ','
                end;

            dbms_lob.writeappend(t_clob_sql,
                                 length(t_str),
                                 t_str);
        end loop;

        t_str := ') as t_xml FROM ( '
                 || p_sql
                 || ' )) ';
        dbms_lob.writeappend(t_clob_sql,
                             length(t_str),
                             t_str);
        dbms_sql.parse(t_c, t_clob_sql, dbms_sql.native);
        dbms_lob.freetemporary(t_clob_sql);
        dbms_sql.define_column(t_c, 1, t_clob_result);
        dbms_sql.define_column(t_c, 2, t_rows_count);
        t_r := dbms_sql.execute_and_fetch(t_c);
        dbms_sql.column_value(t_c, 1, t_clob_result);
        dbms_sql.column_value(t_c, 2, t_rows_count);
        dbms_sql.close_cursor(t_c);
        return finish2(
            p_clob                 => t_clob_result,
            p_columns              => t_cols_count,
            p_rows                 => t_rows_count,
            p_xlsx_date_format     => p_xlsx_date_format,
            p_xlsx_datetime_format => p_xlsx_datetime_format
        );

    exception
        when others then
            if dbms_sql.is_open(t_c) then
                dbms_sql.close_cursor(t_c);
            end if;
            if dbms_lob.istemporary(t_clob_sql) = 1 then
                dbms_lob.freetemporary(t_clob_sql);
            end if;

            raise_application_error(-20001, '|+|'
                                            || sqlerrm
                                            || ','
                                            || dbms_utility.format_error_backtrace
                                            || '|+|');

    end query2sheet2;

    function query2sheet3 (
        p_sql                  in varchar2,
        p_binds                in t_bind_tab,
        p_headers              in t_header_tab,
        p_xlsx_date_format     varchar2 := 'dd/mm/yyyy',
        p_xlsx_datetime_format varchar2 := 'dd/mm/yyyy hh24:mi:ss'
    ) return blob as

        t_sheet         pls_integer;
        t_c             integer;
        t_col_cnt       integer;
        t_desc_tab      dbms_sql.desc_tab2;
        d_tab           dbms_sql.date_table;
        n_tab           dbms_sql.number_table;
        v_tab           dbms_sql.varchar2_table;
        t_bulk_size     pls_integer := 200;
        t_r             integer;
        t_cur_row       pls_integer;
        t_cur_bind_name varchar2(32767);
    begin
        t_sheet := coalesce(null, new_sheet);
        t_c := dbms_sql.open_cursor;
        dbms_sql.parse(t_c, p_sql, dbms_sql.native);
        dbms_sql.describe_columns2(t_c, t_col_cnt, t_desc_tab);
        if p_binds.count > 0 then
            t_cur_bind_name := p_binds.first();
            loop
                exit when t_cur_bind_name is null;
                dbms_sql.bind_variable(t_c,
                                       t_cur_bind_name,
                                       p_binds(t_cur_bind_name));
                t_cur_bind_name := p_binds.next(t_cur_bind_name);
            end loop;

        end if;

        for c in 1..t_col_cnt loop
            cell(c,
                 1,
                 case
                     when p_headers.exists(c) then
                         p_headers(c)
                     else
                         t_desc_tab(c).col_name
                 end,
                 p_sheet => t_sheet);

            case
                when t_desc_tab(c).col_type in ( 2, 100, 101 ) then
                    dbms_sql.define_array(t_c, c, n_tab, t_bulk_size, 1);
                when t_desc_tab(c).col_type in ( 12, 178, 179, 180, 181,
                                                 231 ) then
                    dbms_sql.define_array(t_c, c, d_tab, t_bulk_size, 1);
                when t_desc_tab(c).col_type in ( 1, 8, 9, 96, 112 ) then
                    dbms_sql.define_array(t_c, c, v_tab, t_bulk_size, 1);
                else
                    null;
            end case;

        end loop;

        t_cur_row :=
            case
                when true then
                    2
                else
                    1
            end;
        t_r := dbms_sql.execute(t_c);
        loop
            t_r := dbms_sql.fetch_rows(t_c);
            if t_r > 0 then
                for c in 1..t_col_cnt loop
                    case
                        when t_desc_tab(c).col_type in ( 2, 100, 101 ) then
                            dbms_sql.column_value(t_c, c, n_tab);
                            for i in 0..t_r - 1 loop
                                if n_tab(i + n_tab.first) is not null then
                                    cell(c,
                                         t_cur_row + i,
                                         n_tab(i + n_tab.first),
                                         p_sheet => t_sheet);

                                end if;
                            end loop;

                            n_tab.delete;
                        when t_desc_tab(c).col_type in ( 12, 178, 179, 180, 181,
                                                         231 ) then
                            dbms_sql.column_value(t_c, c, d_tab);
                            for i in 0..t_r - 1 loop
                                if d_tab(i + d_tab.first) is not null then
                                    cell(c,
                                         t_cur_row + i,
                                         d_tab(i + d_tab.first),
                                         p_sheet => t_sheet);

                                end if;
                            end loop;

                            d_tab.delete;
                        when t_desc_tab(c).col_type in ( 1, 8, 9, 96, 112 ) then
                            dbms_sql.column_value(t_c, c, v_tab);
                            for i in 0..t_r - 1 loop
                                if v_tab(i + v_tab.first) is not null then
                                    cell(c,
                                         t_cur_row + i,
                                         v_tab(i + v_tab.first),
                                         p_sheet => t_sheet);

                                end if;
                            end loop;

                            v_tab.delete;
                        else
                            null;
                    end case;
                end loop;

            end if;

            exit when t_r != t_bulk_size;
            t_cur_row := t_cur_row + t_r;
        end loop;

        dbms_sql.close_cursor(t_c);
        return finish;
    exception
        when others then
            if dbms_sql.is_open(t_c) then
                dbms_sql.close_cursor(t_c);
            end if;
            return null;
    end query2sheet3;

    procedure query2sheetx (
        p_sql            varchar2,
        p_column_headers boolean := true,
        p_directory      varchar2 := null,
        p_filename       varchar2 := null,
        p_sheet          pls_integer := null
    ) is

        t_sheet     pls_integer;
        t_c         integer;
        t_col_cnt   integer;
        t_desc_tab  dbms_sql.desc_tab2;
        d_tab       dbms_sql.date_table;
        n_tab       dbms_sql.number_table;
        v_tab       dbms_sql.varchar2_table;
        t_bulk_size pls_integer := 200;
        t_r         integer;
        t_cur_row   pls_integer;
    begin
        if p_sheet is null then
            t_sheet := new_sheet();
        end if;
        t_c := dbms_sql.open_cursor;
        dbms_sql.parse(t_c, p_sql, dbms_sql.native);
        dbms_sql.describe_columns2(t_c, t_col_cnt, t_desc_tab);
        for c in 1..t_col_cnt loop
            if p_column_headers then
                cell(c,
                     1,
                     t_desc_tab(c).col_name,
                     p_sheet => t_sheet);
            end if;
--      dbms_output.put_line( t_desc_tab( c ).col_name || ' ' || t_desc_tab( c ).col_type );
            case
                when t_desc_tab(c).col_type in ( 2, 100, 101 ) then
                    dbms_sql.define_array(t_c, c, n_tab, t_bulk_size, 1);
                when t_desc_tab(c).col_type in ( 12, 178, 179, 180, 181,
                                                 231 ) then
                    dbms_sql.define_array(t_c, c, d_tab, t_bulk_size, 1);
                when t_desc_tab(c).col_type in ( 1, 8, 9, 96, 112 ) then
                    dbms_sql.define_array(t_c, c, v_tab, t_bulk_size, 1);
                else
                    null;
            end case;

        end loop;
--
        t_cur_row :=
            case
                when p_column_headers then
                    2
                else
                    1
            end;
    --t_sheet := nvl( p_sheet, workbook.sheets.count() );
        t_sheet := coalesce(p_sheet, new_sheet);
--
        t_r := dbms_sql.execute(t_c);
        loop
            t_r := dbms_sql.fetch_rows(t_c);
            if t_r > 0 then
                for c in 1..t_col_cnt loop
                    case
                        when t_desc_tab(c).col_type in ( 2, 100, 101 ) then
                            dbms_sql.column_value(t_c, c, n_tab);
                            for i in 0..t_r - 1 loop
                                if n_tab(i + n_tab.first()) is not null then
                                    cell(c,
                                         t_cur_row + i,
                                         n_tab(i + n_tab.first()),
                                         p_sheet => t_sheet);

                                end if;
                            end loop;

                            n_tab.delete;
                        when t_desc_tab(c).col_type in ( 12, 178, 179, 180, 181,
                                                         231 ) then
                            dbms_sql.column_value(t_c, c, d_tab);
                            for i in 0..t_r - 1 loop
                                if d_tab(i + d_tab.first()) is not null then
                                    cell(c,
                                         t_cur_row + i,
                                         d_tab(i + d_tab.first()),
                                         p_sheet => t_sheet);

                                end if;
                            end loop;

                            d_tab.delete;
                        when t_desc_tab(c).col_type in ( 1, 8, 9, 96, 112 ) then
                            dbms_sql.column_value(t_c, c, v_tab);
                            for i in 0..t_r - 1 loop
                                if v_tab(i + v_tab.first()) is not null then
                                    cell(c,
                                         t_cur_row + i,
                                         v_tab(i + v_tab.first()),
                                         p_sheet => t_sheet);

                                end if;
                            end loop;

                            v_tab.delete;
                        else
                            null;
                    end case;
                end loop;

            end if;

            exit when t_r != t_bulk_size;
            t_cur_row := t_cur_row + t_r;
        end loop;

        dbms_sql.close_cursor(t_c);
  --  if ( p_directory is not null and  p_filename is not null )
  --  then
   --   save( p_directory, p_filename );
   -- end if;
    exception
        when others then
            if dbms_sql.is_open(t_c) then
                dbms_sql.close_cursor(t_c);
            end if;
            raise;
    end;

    procedure query2sheet_halo (
        p_sql            varchar2,
        p_column_headers boolean := true,
        p_sheet_header   varchar2 := null,
        p_sheet_footer   varchar2 := null,
        p_sheet          pls_integer := null
    ) is

        t_first_row            pls_integer;
        t_first_data_row       pls_integer;
        t_sheet                pls_integer;
        t_c                    integer;
        t_col_cnt              integer;
        t_desc_tab             dbms_sql.desc_tab2;
        d_tab                  dbms_sql.date_table;
        n_tab                  dbms_sql.number_table;
        v_tab                  dbms_sql.varchar2_table;
        t_bulk_size            pls_integer := 200;
        t_r                    integer;
        t_cur_row              pls_integer;
	/*format definitions*/
        t_sheet_header_fontid  pls_integer := get_font('Calibri',
                                                      p_bold     => true,
                                                      p_fontsize => 12);
        t_sheet_footer_fontid  pls_integer := get_font('Calibri',
                                                      p_bold     => true,
                                                      p_fontsize => 8);
        t_column_header_fontid pls_integer := get_font('Calibri',
                                                       p_bold     => true,
                                                       p_fontsize => 10);
        t_column_header_fillid pls_integer := get_fill('solid', 'EEEEEE');
        t_data_fontid          pls_integer := get_font('Calibri',
                                              p_fontsize => 10);
    begin
        if p_sheet is null then
	  --t_sheet := new_sheet();
            return; --do nothing
        else
            t_sheet := p_sheet;
        end if;
        if p_sheet_header is null then
            t_first_row := 2;
        else
            t_first_row := 3;
            cell(1, 1, p_sheet_header,
                 p_fontid => t_sheet_header_fontid,
                 p_sheet  => t_sheet);

        end if;

        t_c := dbms_sql.open_cursor;
        dbms_sql.parse(t_c, p_sql, dbms_sql.native);
        dbms_sql.describe_columns2(t_c, t_col_cnt, t_desc_tab);
        for c in 1..t_col_cnt loop
            if c = 1 then
                set_column_width(
                    p_col   => c,
                    p_width => 30,
                    p_sheet => t_sheet
                );
            else
                set_column_width(
                    p_col   => c,
                    p_width => 20,
                    p_sheet => t_sheet
                );
            end if;

            if p_column_headers then
        --cell( c, 1, t_desc_tab( c ).col_name, p_sheet => t_sheet );
                cell(c,
                     t_first_row,
                     t_desc_tab(c).col_name,
                     p_fontid => t_column_header_fontid,
                     p_fillid => t_column_header_fillid,
                     p_sheet  => t_sheet);

            end if;

            case
                when t_desc_tab(c).col_type in ( 2, 100, 101 ) then
                    dbms_sql.define_array(t_c, c, n_tab, t_bulk_size, 1);
                when t_desc_tab(c).col_type in ( 12, 178, 179, 180, 181,
                                                 231 ) then
                    dbms_sql.define_array(t_c, c, d_tab, t_bulk_size, 1);
                when t_desc_tab(c).col_type in ( 1, 8, 9, 96, 112 ) then
                    dbms_sql.define_array(t_c, c, v_tab, t_bulk_size, 1);
                else
                    null;
            end case;

        end loop;
    --t_cur_row := case when p_column_headers then 2 else 1 end;
        t_cur_row :=
            case
                when p_column_headers then
                    t_first_row + 1
                else
                    t_first_row
            end;
        t_first_data_row := t_cur_row;
    --t_sheet := COALESCE (p_sheet, new_sheet);
        t_r := dbms_sql.execute(t_c);
        loop
            t_r := dbms_sql.fetch_rows(t_c);
            if t_r > 0 then
                for c in 1..t_col_cnt loop
                    case
                        when t_desc_tab(c).col_type in ( 2, 100, 101 ) then
                            dbms_sql.column_value(t_c, c, n_tab);
                            for i in 0..t_r - 1 loop
                                if n_tab(i + n_tab.first()) is not null then
                                    cell(c,
                                         t_cur_row + i,
                                         n_tab(i + n_tab.first()),
                                         p_fontid => t_data_fontid,
                                         p_sheet  => t_sheet);

                                end if;
                            end loop;

                            n_tab.delete;
                        when t_desc_tab(c).col_type in ( 12, 178, 179, 180, 181,
                                                         231 ) then
                            dbms_sql.column_value(t_c, c, d_tab);
                            for i in 0..t_r - 1 loop
                                if d_tab(i + d_tab.first()) is not null then
                                    cell(c,
                                         t_cur_row + i,
                                         d_tab(i + d_tab.first()),
                                         p_fontid => t_data_fontid,
                                         p_sheet  => t_sheet);

                                end if;
                            end loop;

                            d_tab.delete;
                        when t_desc_tab(c).col_type in ( 1, 8, 9, 96, 112 ) then
                            dbms_sql.column_value(t_c, c, v_tab);
                            for i in 0..t_r - 1 loop
                                if v_tab(i + v_tab.first()) is not null then
                                    cell(c,
                                         t_cur_row + i,
                                         v_tab(i + v_tab.first()),
                                         p_fontid => t_data_fontid,
                                         p_sheet  => t_sheet);

                                end if;
                            end loop;

                            v_tab.delete;
                        else
                            null;
                    end case;
                end loop;

            end if;

            exit when t_r != t_bulk_size;
            t_cur_row := t_cur_row + t_r;
        end loop;

        if p_sheet_footer is not null then
            cell(1, t_cur_row + t_r + 1, p_sheet_footer,
                 p_fontid => t_sheet_footer_fontid,
                 p_sheet  => t_sheet);
        end if;
	/*additional formating*/
        freeze_rows(
            p_nr_rows => t_first_data_row - 1,
            p_sheet   => t_sheet
        );
        set_autofilter(
            p_column_start => 1,
            p_column_end   => t_col_cnt,
            p_row_start    => t_first_row,
            p_row_end      => t_first_row,
            p_sheet        => t_sheet
        );

        dbms_sql.close_cursor(t_c);
    exception
        when others then
            if dbms_sql.is_open(t_c) then
                dbms_sql.close_cursor(t_c);
            end if;
            raise;
    end;

    procedure defined_name_halo (
        p_tl_col     pls_integer                                                                           -- top left
        ,
        p_tl_row     pls_integer,
        p_br_col     pls_integer                                                                       -- bottom right
        ,
        p_br_row     pls_integer,
        p_name       varchar2,
        p_sheet_name varchar2,
        p_sheet      pls_integer := null,
        p_localsheet pls_integer := null
    ) as
        t_ind   pls_integer;
        t_sheet pls_integer;
    begin
        t_sheet := get_sheet_id(p_sheet);
        t_ind := workbook.defined_names_tab.count + 1;
        workbook.defined_names_tab(t_ind).vc_defined_name := p_name;
        workbook.defined_names_tab(t_ind).vc_defined_ref := ''''
                                                            || p_sheet_name
                                                            || ''''
                                                            || '!$'
                                                            || alfan_col(p_tl_col)
                                                            || '$'
                                                            || to_char(p_tl_row)
                                                            || ':$'
                                                            || alfan_col(p_br_col)
                                                            || '$'
                                                            || to_char(p_br_row);

        workbook.defined_names_tab(t_ind).pi_sheet := p_localsheet;
    end defined_name_halo;

end;
/

