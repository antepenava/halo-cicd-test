-- liquibase formatted sql
-- changeset HALO:1764246438277 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\auditing.sql
-- sqlcl_snapshot src/database/halo/package_specs/auditing.sql:null:e1abb0cb543dff5b0eec514339b68219a2f4dd9e:create

create or replace package halo.auditing as
/******************************************************************************
   NAME:       AUDITING
   PURPOSE:

   REVISIONS:
   Ver        Date        Author           Description
   ---------  ----------  -----------      ------------------------------------
   3.0        2022/12/13  PSP              3. HLP-2471: Added default user if blank
   2.0        2022/09/16  lomaxd           2. Moved audit procedures here.   
   1.0        2021/08/16  lomaxd           1. Created this package body.   
******************************************************************************/

   -- Other
    k_user_name constant varchar2(128 char) := 'HALO';
    k_module_name constant varchar2(128 char) := 'Auditing';
    k_package_name constant varchar2(128 char) := 'AUDITING';
    procedure set_rev_only (
        p_master_id in number
    );
   --PROCEDURE UNSET_REV_ONLY (p_Master_ID IN NUMBER);

    procedure get_audit_value (
        p_in_item_name        in varchar2 default null,
        p_in_page_id          in varchar2,
        p_in_value            in varchar2,
        p_in_interactive_grid in number default 0,
        p_in_master_id        in number default null,
        p_in_source_name      in varchar2 default null,
        p_out_decode_value    out varchar2,
        p_out_label           out varchar2
    );

    procedure get_audit_values (
        p_in_item_name         in varchar2 default null,
        p_in_page_id           in varchar2,
        p_in_value             in varchar2,
        p_in_interactive_grid  in number default 0,
        p_in_master_id         in number default null,
        p_in_source_name       in varchar2 default null,
        p_in_value_old         in varchar2,
        p_out_decode_value     out varchar2,
        p_out_label            out varchar2,
        p_out_decode_value_old out varchar2
    );

    procedure gom_audit_char_add (
        p_user_id         varchar2 default null,
        p_audit_timestamp timestamp,
        p_field_label     varchar2,
        p_field_value     varchar2,
        p_master_id       number,
        p_revision        number,
        p_audit_value_old varchar2 default null
    );

    function generate_trg_ddl return clob;

    procedure delete_bulk;

end auditing;
/

