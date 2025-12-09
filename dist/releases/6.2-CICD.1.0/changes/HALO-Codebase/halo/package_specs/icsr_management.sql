-- liquibase formatted sql
-- changeset HALO:1764246443136 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\icsr_management.sql
-- sqlcl_snapshot src/database/halo/package_specs/icsr_management.sql:null:98b93a7c9cd6da1bc34a606a8b1d65d880f3e2f0:create

create or replace package halo.icsr_management as
/******************************************************************************
   NAME:       ICSR_MANAGEMENT
   PURPOSE:    Do things with ICSRs
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.20       2024/06/17  lomaxd     4. Added TRANSLATE_ICSR.
   1.11       2022/08/13  lomaxd     3. Fixed package name logged ICSR_MANAGER --> ICSR_MANAGEMENT
   1.1        2022/01/26  psp        2. Added p_productAndEventMode
   1.0        2021/10/31  lomaxd     1. Created this package
******************************************************************************/

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'ICSR';
    k_package_name constant varchar2(50 char) := 'ICSR_MANAGEMENT';
    function get_current_revision (
        p_master_id in number
    ) return number;

    function clone_icsr (
        p_master_id           in number,
        p_revision            in number,
        p_new_master_id       in number,
        p_new_revision        in number,
        p_productandeventmode in number default 0
    ) return number;

    procedure translate_icsr (
        p_master_id in number,
        p_revision  in number
    );

    procedure truncate_all_bulk;

end icsr_management;
/

