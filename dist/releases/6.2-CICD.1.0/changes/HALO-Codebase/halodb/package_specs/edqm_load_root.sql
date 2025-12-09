-- liquibase formatted sql
-- changeset HALODB:1764246822273 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\edqm_load_root.sql
-- sqlcl_snapshot src/database/halodb/package_specs/edqm_load_root.sql:null:a54aa03e6c52f9fff73564b6f5f66a8add79d81d:create

create or replace package halodb.edqm_load_root is

/******************************************************************************
   NAME:       EDQM_LOAD
   PURPOSE:    Import EDQM Dictionary (Admin Routes + Pharm Forms) from load tables
   AUTHOR:     David Lomax

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2022/06/24  lomaxd     1. Created this package
   2.0        2023/12/22  VK         2. Updated for 5.0
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALODB';
    k_module_name constant varchar2(50 char) := 'REFERENTIALS';
    k_package_name constant varchar2(50 char) := 'EDQM_LOAD_ROOT';

   -- Normal procs
    procedure truncate_all;

    procedure do_all_indexes;

    procedure do_all;

	-- New REST API
    function api_import_adm (
        p_edqm_json in clob
    ) return clob;

end edqm_load_root;
/

