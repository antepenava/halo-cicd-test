-- liquibase formatted sql
-- changeset HALODB:1764246821527 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_specs\auditing.sql
-- sqlcl_snapshot src/database/halodb/package_specs/auditing.sql:null:3fbd95f1209dac4d00c7ca35afd7e8c6f3943ce2:create

create or replace package halodb.auditing as
/******************************************************************************
   NAME:       AUDITING
   PURPOSE:

   REVISIONS:
   Ver        Date        Author           Description
   ---------  ----------  -----------      ------------------------------------
   4.0        2023/11/22  lomaxd           4. Added GET_CURRENT_REVISION, GET_AUDIT_LABEL, CREATE_AUDIT_TRIGGERS
   3.0        2022/12/13  PSP              3. HLP-2471: Added default user if blank
   2.0        2022/09/16  lomaxd           2. Moved audit procedures here.   
   1.0        2021/08/16  lomaxd           1. Created this package body.   
******************************************************************************/

   -- Other
    k_user_name constant varchar2(128 char) := 'HALODB';
    k_module_name constant varchar2(128 char) := 'Auditing';
    k_package_name constant varchar2(128 char) := 'AUDITING';

   -- Preferences
    k_trg_compact_lines constant boolean := true;
    procedure do_idx;

    procedure do_no_idx;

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

    procedure get_audit_label (
        p_item_name        in varchar2 default null,
        p_page_id          in varchar2,
        p_label            out varchar2,
        p_interactive_grid number default 0,
        p_source_name      in varchar2 default null
    );

    function get_current_revision (
        p_master_id in number
    ) return number;

    procedure delete_bulk;

end auditing;
/

