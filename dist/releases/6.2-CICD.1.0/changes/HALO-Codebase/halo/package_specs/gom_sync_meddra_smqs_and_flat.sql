-- liquibase formatted sql
-- changeset HALO:1764246440032 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\gom_sync_meddra_smqs_and_flat.sql
-- sqlcl_snapshot src/database/halo/package_specs/gom_sync_meddra_smqs_and_flat.sql:null:24d286264791cf92fac4b861e4220c62e30488da:create

create or replace package halo.gom_sync_meddra_smqs_and_flat as
    k_delimiter constant varchar2(1) := ',';
    procedure migrated_mq_flattening_script (
        p_meddra_version number,
        p_smq_code       number default null,
        p_active_only    in number default 1,
        p_workflow_id    number,
        p_scope          number
    );

    procedure recursive_mq_flatten_mq_sync (
        p_parent_master_id number,
        p_parent_revision  number,
        p_workflow_id      number,
        p_scope            number,
        p_depth            number
    );

    procedure flatten_all_child_mq (
        p_parent_master_id number,
        p_parent_revision  number,
        p_workflow_id      number,
        p_scope            number,
        p_depth            number
    );

    procedure gom_sync_llts_from_meddra_collection (
        p_master_id      in number,
        p_meddra_version in varchar2 default gom_get_common_profile_value('Dictionaries', 'MedDRA version'),
        p_language_code  in varchar2 default 'EN'
    );

    procedure gom_sync_meddra_smqs (
        p_meddra_version        in number, /* MedDRA version - i.e. 26.1*/
        p_smq_code              in number default null, /* Optional filter to run only for a specific SMQ - blank for all */
        p_include_llt           in number default 1, /* set to 0 to exclude LLTs in the created / updated HALO collections */
        p_upversion_if_complete in number default 1, /* set to 1 to up-revision the target records (if existing record workflow is complete) */
        p_include_smq_content   in number default 1, /* set to 0 to load the SMQ list without any content */
        p_active_only           in number default 1, /* Set to 1 to include active (status/term_status = A) items only */
        p_workflow_id           in number, /* target workflow */
        p_scope                 in number /* 1 - broad, 2 - narrow */
    );

end;
/

