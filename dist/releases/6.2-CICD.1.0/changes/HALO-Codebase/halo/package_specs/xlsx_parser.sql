-- liquibase formatted sql
-- changeset HALO:1764324907223 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\xlsx_parser.sql
-- sqlcl_snapshot src/database/halo/package_specs/xlsx_parser.sql:null:c10450e6a9b6fa5e26bb86eedd34e5074691ddd9:create

create or replace package halo.xlsx_parser authid current_user is ------------------------------------------------ 
-- Purpose:            Package for handling parsing of data in XLSX documents 
-- Input/Output:       See individual functions / procedures 
-- Version:            1.0, 2020-02-01 Created  [HALO Patch 2.1.1 / CSSERVICE-21896] 
--                     2.0 2021-06-22 Updated (bugfix for parent workflow id - JIRA HAL-15 ) 
------------------------------------------------  
    c_date_format constant varchar2(255) := 'YYYY-MM-DD'; 

    -- we currently support 50 columns - but this can easily be increased. Just increase the columns in the 
    -- record definition and add corresponing lines into the package body 
    type xlsx_row_t is record (
            line# number,
            col01 varchar2(32767),
            col02 varchar2(32767),
            col03 varchar2(32767),
            col04 varchar2(32767),
            col05 varchar2(32767),
            col06 varchar2(32767),
            col07 varchar2(32767),
            col08 varchar2(32767),
            col09 varchar2(32767),
            col10 varchar2(32767),
            col11 varchar2(32767),
            col12 varchar2(32767),
            col13 varchar2(32767),
            col14 varchar2(32767),
            col15 varchar2(32767),
            col16 varchar2(32767),
            col17 varchar2(32767),
            col18 varchar2(32767),
            col19 varchar2(32767),
            col20 varchar2(32767),
            col21 varchar2(32767),
            col22 varchar2(32767),
            col23 varchar2(32767),
            col24 varchar2(32767),
            col25 varchar2(32767),
            col26 varchar2(32767),
            col27 varchar2(32767),
            col28 varchar2(32767),
            col29 varchar2(32767),
            col30 varchar2(32767),
            col31 varchar2(32767),
            col32 varchar2(32767),
            col33 varchar2(32767),
            col34 varchar2(32767),
            col35 varchar2(32767),
            col36 varchar2(32767),
            col37 varchar2(32767),
            col38 varchar2(32767),
            col39 varchar2(32767),
            col40 varchar2(32767),
            col41 varchar2(32767),
            col42 varchar2(32767),
            col43 varchar2(32767),
            col44 varchar2(32767),
            col45 varchar2(32767),
            col46 varchar2(32767),
            col47 varchar2(32767),
            col48 varchar2(32767),
            col49 varchar2(32767),
            col50 varchar2(32767)
    );
    type xlsx_tab_t is
        table of xlsx_row_t; 

------------------------------------------------ 
    -- Purpose: table function parses the XLSX file and returns the first 15 columns. 
    -- pass either the XLSX blob directly or reference a name in the APEX_APPLICATION_TEMP_FILES table. 
    -- Input/Output: 
    -- p_xlsx_name      - NAME column of the APEX_APPLICATION_TEMP_FILES table 
    -- p_xlsx_content   - XLSX as a BLOB 
    -- p_worksheet_name - Worksheet to extract 
    --  
    -- usage: 
    -- 
    -- select * from table(  
    --    xlsx_parser.parse(  
    --        p_xlsx_name      => :P1_XLSX_FILE,  
    --        p_worksheet_name => :P1_WORKSHEET_NAME ) ); 
    -- 
    -- Version:            1.0, 2020-02-01 Created  [HALO Patch 2.1.1 / CSSERVICE-21896] 
------------------------------------------------ 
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
    );

------------------------------------------------ 
    -- Purpose: table function to list the available worksheets in an XLSX file 

    -- Input/Output: 
    -- p_xlsx_name    - NAME column of the APEX_APPLICATION_TEMP_FILES table 
    -- p_xlsx_content - XLSX as a BLOB 
    --  
    -- usage: 
    -- 
    -- select * from table(  
    --    xlsx_parser.get_worksheets(  
    --        p_xlsx_name      => :P1_XLSX_FILE ) ); 
    -- 
    -- Version:            1.0, 2020-02-01 Created  [HALO Patch 2.1.1 / CSSERVICE-21896] 
------------------------------------------------ 

    function get_worksheets (
        p_xlsx_content in blob default null,
        p_xlsx_name    in varchar2 default null
    ) return apex_t_varchar2
        pipelined; 

    --================================================================================================================== 
    -- date and datetimes are stored as a number in XLSX; this function converts that number to an ORACLE DATE 
    -- 
    -- p_xlsx_date_number   numeric XLSX date value 
    --  
    -- usage: 
    -- select xlsx_parser.get_date( 46172 ) from dual; 
    -- 
    function get_date (
        p_xlsx_date_number in number
    ) return date;

end xlsx_parser;
/

