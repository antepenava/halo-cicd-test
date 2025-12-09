-- liquibase formatted sql
-- changeset HALO:1764246444393 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\mir_management.sql
-- sqlcl_snapshot src/database/halo/package_specs/mir_management.sql:null:5716b5fd0250647b6f6e2091aebf5fb58ce27404:create

create or replace package halo.mir_management as
/******************************************************************************
   NAME:       MIR_MANAGEMENT
   PURPOSE:    Do things with Device Cases (MIR, FSCA, PSR, SAE, Trend)
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.4        2022/12/02  lomaxd     5. Added DELETE_FSCA, DELETE_PSR, DELETE_TREND, DELETE_SAE
   1.3        2022/11/08  lomaxd     4. Added overload for CLONE_MIR, taking MIR_INCIDENT_ID as input.
   1.2        2022/09/15  lomaxd     3. HLP-2290: Remove MASTER_ID + REVISION from MIR_REPORTER_DETAILS to avoid mismatched data.  REPAIR_MIR_MISMATCHED_MASTER_IDS_BULK no longer needed.
   1.1        2022/09/06  lomaxd     2. Added DELETE_MIR without Revision. 
   1.0        2022/02/07  lomaxd     1. Created this package
******************************************************************************/

   -- Reporter Type constants
    k_rd_type_initial constant integer := 1;
    k_rd_type_mfr constant integer := 2;
    k_rd_type_ar constant integer := 3;
    k_rd_type_other constant integer := 4;

   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'MIR';
    k_package_name constant varchar2(50 char) := 'MIR_MANAGEMENT';
    function get_current_revision (
        p_master_id in number
    ) return number;

    procedure repair_mir_fks (
        p_master_id in number,
        p_revision  in number
    );

    procedure repair_mir_master_ids (
        p_master_id in number,
        p_revision  in number
    );

    procedure delete_mir (
        p_master_id in number,
        p_revision  in number
    );

    procedure delete_mir (
        p_master_id in number
    );

    procedure delete_fsca (
        p_master_id in number,
        p_revision  in number
    );

    procedure delete_psr (
        p_master_id in number,
        p_revision  in number
    );

    procedure delete_trend (
        p_master_id in number,
        p_revision  in number
    );

    procedure delete_sae (
        p_master_id in number,
        p_revision  in number
    );

    procedure truncate_all_bulk;

    procedure repair_mir_similar_inc (
        p_master_id in number,
        p_revision  in number
    );

    procedure repair_mir_fks_bulk;

    procedure repair_mir_master_ids_bulk;
   --PROCEDURE REPAIR_MIR_MISMATCHED_MASTER_IDS_BULK;
    procedure repair_sequences_bulk;

    function clone_mir (
        p_master_id     in number,
        p_revision      in number,
        p_new_master_id in number,
        p_new_revision  in number
    ) return number;

    function clone_mir (
        p_mir_incident_id in number,
        p_new_master_id   in number,
        p_new_revision    in number
    ) return number;

end mir_management;
/

