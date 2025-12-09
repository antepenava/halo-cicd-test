-- liquibase formatted sql
-- changeset HALO:1764246451785 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\xlsx_builder_pkg.sql
-- sqlcl_snapshot src/database/halo/package_specs/xlsx_builder_pkg.sql:null:9ba718116401b448295915964db0093b471bf494:create

create or replace package halo.xlsx_builder_pkg authid current_user is
   /**********************************************
   **
   ** Author: Anton Scheffer
   ** Date: 19-02-2011
   ** Website: http://technology.amis.nl/blog
   ** See also: http://technology.amis.nl/blog/?p=10995
   **
   ** Changelog:
   **   Date: 21-02-2011
   **     Added Aligment, horizontal, vertical, wrapText
   **   Date: 06-03-2011
   **     Added Comments, MergeCells, fixed bug for dependency on NLS-settings
   **   Date: 16-03-2011
   **     Added bold and italic fonts
   **   Date: 22-03-2011
   **     Fixed issue with timezone's set to a region(name) instead of a offset
   **   Date: 08-04-2011
   **     Fixed issue with XML-escaping from text
   **   Date: 27-05-2011
   **     Added MIT-license
   **   Date: 11-08-2011
   **     Fixed NLS-issue with column width
   **   Date: 29-09-2011
   **     Added font color
   **   Date: 16-10-2011
   **     fixed bug in add_string
   **   Date: 26-04-2012
   **     Fixed set_autofilter (only one autofilter per sheet, added _xlnm._FilterDatabase)
   **     Added list_validation = drop-down
   **   Date: 27-08-2013
   **     Added freeze_pane
   **   Date: 01-03-2014 (MK)
   **     Changed new_sheet to function returning sheet id
   **   Date: 22-03-2014 (MK)
   **     Added function to convert Oracle Number Format to Excel Format
   **   Date: 07-04-2014 (MK)
   **     Removed references to UTL_FILE
   **     query2sheet is now function returning BLOB
   **     changed date handling to be based on 01-01-1900
   **   Date: 08-04-2014 (MK)
   **     internal function for date to excel serial conversion added
   **   Date: 01-12-2014 (AMEI)
   **     Some Naming-conventions (and renaming of elements accordingly), new FUNCTION get_sheet_id
   **     Triggered by: @SEE AMEI, 20141129 Bugfix:
   **     For concatenation operations (in particular where record fields are involved) added a lot of TO_CHAR (...)
   **     to make sure correct explicit conversion (mayby not all caught where necessary)
   **     To make this easier to recognize, inducted some naming conventions and renamed some elements.
   **   Date: 26-04-2017 (MP)
   **     Added new function "query2sheet2" which is faster.
   **     For dates used following logic:
   **       - if trunc([column])=[column], then outputed cell value is formatted to format YYYYMMDD;
   **       - otherwise, outputted cell value is formatted to format YYYYMMDDTHH24MISS;
   **   Date: 24-09-2019 (PH)
   **     Added optional parameter "p_hidden" to function "new_sheet" to create a hidden sheet
   **     Added optional parameter "p_sheet_datasource" to procedure "list_validation" to allow dropdowns with data from a different sheet
   ******************************************************************************
   ******************************************************************************
   Copyright (C) 2011, 2012 by Anton Scheffer
   Permission is hereby granted, free of charge, to any person obtaining a copy
   of this software and associated documentation files (the "Software"), to deal
   in the Software without restriction, including without limitation the rights
   to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
   copies of the Software, and to permit persons to whom the Software is
   furnished to do so, subject to the following conditions:
   The above copyright notice and this permission notice shall be included in
   all copies or substantial portions of the Software.
   THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
   IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
   FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
   AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
   LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
   OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
   THE SOFTWARE.
   ******************************************************************************
   ******************************************************************************
   * @headcom
   */
   /**
   * Record with data about column alignment.
   * @param vertical   Vertical alignment.
   * @param horizontal Horizontal alignment.
   * @param wrapText   Switch to allow or disallow word wrap.
   */
    type t_alignment_rec is record (
            vc_vertical   varchar2(11),
            vc_horizontal varchar2(16),
            bo_wraptext   boolean
    );
    type t_bind_tab is
        table of varchar2(32767) index by varchar2(32767);
    type t_header_tab is
        table of varchar2(32767) index by pls_integer;
   /**
   * Clears the whole workbook to start fresh.
   */
    procedure clear_workbook;
   /**
   * Create a new sheet in the workbook.
   * @param p_sheetname Name Excel should display for the new worksheet.
   * @return ID of newly created worksheet.
   */
    function new_sheet (
        p_sheetname varchar2 := null,
        p_hidden    boolean := false
    ) return pls_integer;
   /**
   * Converts an Oracle date format to the corresponding Excel date format.
   * @param p_format The Oracle date format to convert.
   * @return Corresponding Excel date format.
   */
    function orafmt2excel (
        p_format varchar2 := null
    ) return varchar2;
   /**
   * Converts an Oracle number format to the corresponding Excel number format.
   * @param The Oracle number format to convert.
   * @return Corresponding Excel number format.
   */
    function oranumfmt2excel (
        p_format varchar2
    ) return varchar2;
   /**
   * Get ID for given number format.
   * @param p_format Wanted number formatting using Excle number format.
   *                 Use OraNumFmt2Excel to convert from Oracle to Excel.
   * @return ID for given number format.
   */
    function get_numfmt (
        p_format varchar2 := null
    ) return pls_integer;
   /**
   * Get ID for given font settings.
   * @param p_name
   * @param p_family
   * @param p_fontsize
   * @param p_theme
   * @param p_underline
   * @param p_italic
   * @param p_bold
   * @param p_rgb
   * @return ID for given font definition
   */
    function get_font (
        p_name      varchar2,
        p_family    pls_integer := 2,
        p_fontsize  number := 8,
        p_theme     pls_integer := 1,
        p_underline boolean := false,
        p_italic    boolean := false,
        p_bold      boolean := false,
        p_rgb       varchar2 := null                        -- this is a hex ALPHA Red Green Blue value, but RGB works also
    ) return pls_integer;
   /**
   * Get ID for given cell fill
   * @param p_patternType Pattern for the fill.
   * @param p_fgRGB       Color using an ARGB or RGB hex value
   * @return ID for given cell fill.
   */
    function get_fill (
        p_patterntype varchar2,
        p_fgrgb       varchar2 := null
    ) return pls_integer;
   /**
   * Get ID for given border definition.
   * Possible values for all parameters:
   * none, thin, medium, dashed, dotted, thick, double, hair, mediumDashed,
   * dashDot, mediumDashDot, dashDotDot, mediumDashDotDot, slantDashDot
   * @param p_top    Style for top border
   * @param p_bottom Style for bottom border
   * @param p_left   Style for left border
   * @param p_right  Style for right border
   * @return ID for given border definition
   */
    function get_border (
        p_top    varchar2 := 'thin',
        p_bottom varchar2 := 'thin',
        p_left   varchar2 := 'thin',
        p_right  varchar2 := 'thin'
    ) return pls_integer;
   /**
   * Function to get a record holding alignment data.
   * @param p_vertical   Vertical alignment.
   *                     (bottom, center, distributed, justify, top)
   * @param p_horizontal Horizontal alignment.
   *                     (center, centerContinuous, distributed, fill, general, justify, left, right)
   * @param p_wraptext   Switch to allow or disallow text wrapping.
   * @return Record with alignment data.
   */
    function get_alignment (
        p_vertical   varchar2 := null,
        p_horizontal varchar2 := null,
        p_wraptext   boolean := null
    ) return t_alignment_rec;
   /**
   * Puts a number value into a cell of the spreadsheet.
   * @param p_col       Column number where the cell is located
   * @param p_row       Row number where the cell is located
   * @param p_value     The value to put into the cell
   * @param p_numFmtId  ID of number format
   * @param p_fontId    ID of font defintion
   * @param p_fillId    ID of fill definition
   * @param p_borderId  ID of border definition
   * @param p_alignment The wanted alignment
   * @param p_sheet     Worksheet the cell is located, if omitted last worksheet is used
   */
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
    );
   /**
   * Puts a character value into a cell of the spreadsheet.
   * @param p_col       Column number where the cell is located
   * @param p_row       Row number where the cell is located
   * @param p_value     The value to put into the cell
   * @param p_numFmtId  ID of formatting definition
   * @param p_fontId    ID of font defintion
   * @param p_fillId    ID of fill definition
   * @param p_borderId  ID of border definition
   * @param p_alignment The wanted alignment
   * @param p_sheet     Worksheet the cell is located, if omitted last worksheet is used
   * @param p_formula   The formula you put into the cell
   */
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
    );
   /**
   * Puts a date value into a cell of the spreadsheet.
   * @param p_col       Column number where the cell is located
   * @param p_row       Row number where the cell is located
   * @param p_value     The value to put into the cell
   * @param p_numFmtId  ID of format definition
   * @param p_fontId    ID of font defintion
   * @param p_fillId    ID of fill definition
   * @param p_borderId  ID of border definition
   * @param p_alignment The wanted alignment
   * @param p_sheet     Worksheet the cell is located, if omitted last worksheet is used
   */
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
    );

    procedure hyperlink (
        p_col   pls_integer,
        p_row   pls_integer,
        p_url   varchar2,
        p_value varchar2 := null,
        p_sheet pls_integer := null
    );

    procedure comment (
        p_col    pls_integer,
        p_row    pls_integer,
        p_text   varchar2,
        p_author varchar2 := null,
        p_width  pls_integer := 150                                                                               -- pixels
        ,
        p_height pls_integer := 100                                                                               -- pixels
        ,
        p_sheet  pls_integer := null
    );

    procedure mergecells (
        p_tl_col pls_integer                                                                                 -- top left
        ,
        p_tl_row pls_integer,
        p_br_col pls_integer                                                                             -- bottom right
        ,
        p_br_row pls_integer,
        p_sheet  pls_integer := null
    );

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
    );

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
    );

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
    );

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
    );

    procedure set_column_width (
        p_col   pls_integer,
        p_width number,
        p_sheet pls_integer := null
    );

    procedure set_column (
        p_col       pls_integer,
        p_numfmtid  pls_integer := null,
        p_fontid    pls_integer := null,
        p_fillid    pls_integer := null,
        p_borderid  pls_integer := null,
        p_alignment t_alignment_rec := null,
        p_sheet     pls_integer := null
    );

    procedure set_row (
        p_row       pls_integer,
        p_numfmtid  pls_integer := null,
        p_fontid    pls_integer := null,
        p_fillid    pls_integer := null,
        p_borderid  pls_integer := null,
        p_alignment t_alignment_rec := null,
        p_sheet     pls_integer := null
    );

    procedure freeze_rows (
        p_nr_rows pls_integer := 1,
        p_sheet   pls_integer := null
    );

    procedure freeze_cols (
        p_nr_cols pls_integer := 1,
        p_sheet   pls_integer := null
    );

    procedure freeze_pane (
        p_col   pls_integer,
        p_row   pls_integer,
        p_sheet pls_integer := null
    );

    procedure set_autofilter (
        p_column_start pls_integer := null,
        p_column_end   pls_integer := null,
        p_row_start    pls_integer := null,
        p_row_end      pls_integer := null,
        p_sheet        pls_integer := null
    );

    function finish return blob;

    function query2sheet (
        p_sql            varchar2,
        p_column_headers boolean := true,
        p_sheet          pls_integer := null
    ) return blob;

    function finish2 (
        p_clob                 in out nocopy clob,
        p_columns              pls_integer,
        p_rows                 pls_integer,
        p_xlsx_date_format     varchar2,
        p_xlsx_datetime_format varchar2
    ) return blob;

    function query2sheet2 (
        p_sql                  varchar2,
        p_xlsx_date_format     varchar2 := 'dd/mm/yyyy',
        p_xlsx_datetime_format varchar2 := 'dd/mm/yyyy hh24:mi:ss'
    ) return blob;

    function query2sheet3 (
        p_sql                  in varchar2,
        p_binds                in t_bind_tab,
        p_headers              in t_header_tab,
        p_xlsx_date_format     varchar2 := 'dd/mm/yyyy',
        p_xlsx_datetime_format varchar2 := 'dd/mm/yyyy hh24:mi:ss'
    ) return blob;

    procedure query2sheetx (
        p_sql            varchar2,
        p_column_headers boolean := true,
        p_directory      varchar2 := null,
        p_filename       varchar2 := null,
        p_sheet          pls_integer := null
    );

    procedure query2sheet_halo (
        p_sql            varchar2,
        p_column_headers boolean := true,
        p_sheet_header   varchar2 := null,
        p_sheet_footer   varchar2 := null,
        p_sheet          pls_integer := null
    );

    procedure defined_name_halo (
        p_tl_col     pls_integer,
        p_tl_row     pls_integer,
        p_br_col     pls_integer,
        p_br_row     pls_integer,
        p_name       varchar2,
        p_sheet_name varchar2,
        p_sheet      pls_integer := null,
        p_localsheet pls_integer := null
    );

end;
/

