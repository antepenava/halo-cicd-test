-- liquibase formatted sql
-- changeset HALO:1764246259702 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\master.sql
-- sqlcl_snapshot src/database/halo/package_bodies/master.sql:null:7078dcc8ff9f86f3568d173dbd05b3a3fc2020d2:create

create or replace package body halo.master is
/******************************************************************************
   NAME:       MASTER
   PURPOSE:    Provide helpers for Master records
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.82       2024/11/18  lomaxd     15. Bugfix for CREATE_NEW_REVISION overload.
   1.81       2024/11/05  lomaxd     14. HLP-5886: Added nullified date filter to Master Type lookup functions.
   1.80       2024/11/04  lomaxd     13. HLP-5886: Added Master Type for License (Ascendis Argus migration) in CREATE_NEW_REVISION + CREATE_INITIAL_REVISION_LICENSE.
   1.70       2024/02/08  lomaxd     12. Added CREATE_INITIAL_REVISION_MC_SERIOUS_TERMS.  Added MASTER_EXISTS + MASTER_EXISTS_1CV.
   1.64       2023/10/02  lomaxd     11. Patch GET_ROOT_ORG_ID for ProHalo.
   1.63       2023/06/04  lomaxd     10. Renamed REPAIR_GPM procedure to REPAIR_DUP_GPM.  REPAIR_DUP_GPM consolidates dup repair in GOM_PROCESS_MASTER + GOM_ORGENTITIES. 
   1.62       2023/06/01  lomaxd     9. Added missing WF types in CLEAN_REVISIONS (ORGS INT/EXT + DEVICES).
   1.61       2023/05/19  lomaxd     8. Root Org. lookup. in CREATE_NEW_RECORD, to replace hardcoding to 1.
   1.6        2023/02/09  lomaxd     7. HLP-2099: Added Substance Group events.
   1.5        2023/01/18  lomaxd     7. HLP-1379: Added wrappers for CREATE_INITIAL_REVISION_* + CREATE_INITIAL_REVISION_* with Owner ID
   1.4        2022/09/30  lomaxd     6. HLP-2278: Added wrappers for CREATE_INITIAL_REVISION + CREATE_INITIAL_REVISION_MP with Owner
   1.3        2022/09/01  psp        5. HLP-2190: Fixed error in CREATE_NEW_REVISION (p_Master_ID IN NUMBER, p_Deactivated IN NUMBER, p_Product_ID IN NUMBER, p_Source_Key IN VARCHAR2) (Added handling of approved_revision flag)
   1.2        2022/07/12  lomaxd     3. Added missing function CREATE_INITIAL_REVISION_DEVICE
   1.1        2022/06/07  lomaxd     2. Added Master Type parameter
   1.0        2022/01/01  lomaxd     1. Created this package
******************************************************************************/

   -- *************************************************** UTILITY CODE ***************************************************

    procedure write_log (
        p_procedurename in varchar2,
        p_loglevel      in number,
        p_text          in varchar2
    ) is
    begin
        halo_db_logger.write_log(k_module_name, k_user_name, k_package_name, p_procedurename, p_loglevel,
                                 p_text);
    end write_log;

    procedure log_error (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_error, p_logtext);
    end log_error;

    procedure log_warn (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_warn, p_logtext);
    end log_warn;

    procedure log_info (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_info, p_logtext);
    end log_info;

    procedure log_debug (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_debug, p_logtext);
    end log_debug;

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
    end recompile_me;

   -- *************************************************** HELPER FUNCTIONS: CODE TO ID ***************************************************

    function get_root_org_id return number is
        v_result number;
    begin
        log_debug('GET_ROOT_ORG_ID', 'BEGIN');

      -- Try ProHalo config item
        v_result := global_config.get_value_number(
            p_parameter => 'PROHALO',
            p_key       => 'Root organization'
        );

      -- Try to find it in GOM_ORGENTITIES
        if v_result is null then
            select
                nvl(
                    min(o.orgentities_id),
                    1
                ) as orgentities_id
            into v_result
            from
                     gom_orgentities o
                join gom_process_master gpm on ( ( o.orgentities_id = gpm.master_id )
                                                 and ( o.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 )
                                                 and ( nvl(gpm.master_deactivated, 0) = 0 ) )
            where
                ( gpm.current_revision = 1 )
                and ( nvl(gpm.master_deactivated, 0) = 0 )
                and ( upper(o.e2b_identifier) = upper('ROOT')
                      or upper(o.sender_local_code) = upper('ROOT')
                      or upper(orgentities_name) = upper('Root organization')
                      or upper(gpm.master_title) = upper('Root organization')
                      or o.orgentities_id = 1 );

        end if;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_ROOT_ORG_ID',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_root_org_id;

    function get_last_revision (
        p_master_id in number
    ) return number is
        v_result number;
    begin
        log_debug('GET_LAST_REVISION', 'BEGIN');

      -- Get the maximum revision
        select
            max(nvl(revision, 0))
        into v_result
        from
            gom_process_master gpm
        where
            gpm.master_id = p_master_id;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_LAST_REVISION',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_last_revision;

    function get_current_revision (
        p_master_id in number
    ) return number is
        v_result number;
    begin
        log_debug('GET_CURRENT_REVISION', 'BEGIN');

      -- Get the maximum revision
        select
            max(nvl(revision, 0))
        into v_result
        from
            gom_process_master gpm
        where
                gpm.master_id = p_master_id
            and gpm.current_revision = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_CURRENT_REVISION',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_current_revision;

    function get_approved_revision (
        p_master_id in number
    ) return number is
        v_result number;
    begin
        log_debug('GET_APPROVED_REVISION', 'BEGIN');

      -- Get the maximum revision
        select
            max(nvl(revision, 0))
        into v_result
        from
            gom_process_master gpm
        where
                gpm.master_id = p_master_id
            and gpm.master_approved_revision = 1;

        return v_result;
    exception
        when others then
         -- Log Error
            log_error('GET_APPROVED_REVISION',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end get_approved_revision;

    function create_new_record (
        p_org_entity_id   in gom_process_master.master_orgentity_id%type,
        p_product_id      in gom_process_master.master_product_id%type,
        p_wf_id           in gom_process_master.master_wf_id%type,
        p_wf_core_process in gom_process_master.master_coreprocess%type,
        p_title           in gom_process_master.master_title%type,
        p_description     in gom_process_master.master_description%type,
        p_parent_id       in gom_process_master.master_parent_id%type,
        p_master_type_id  in gom_process_master.master_type%type,   -- HLP-5886
        p_master_url      in gom_process_master.master_url%type,
        p_source_key      in gom_process_master.source_system_ref%type
    ) return number is
        v_master_id     number;
        v_org_entity_id number := p_org_entity_id;
    begin

      -- If no org specified, then look up the root org
        if v_org_entity_id is null then
            log_debug('CREATE_NEW_RECORD', 'No Owner specified for new record having Title: "'
                                           || p_title
                                           || '", will assign to ROOT Org.');
            v_org_entity_id := get_root_org_id;
        end if;

      -- Really insert the record into GPM
        insert into gom_process_master tgt (
            tgt.gom_process_master_id,
            tgt.master_id,
            tgt.revision,
            tgt.current_revision,
            tgt.master_orgentity_id,   -- Actual owner
            tgt.master_product_id,
            tgt.master_wf_id,
            tgt.master_coreprocess,
            tgt.master_title,
            tgt.master_description,
            tgt.master_parent_id,
            tgt.master_type,
            tgt.master_approved_revision,
            tgt.master_url,
            tgt.master_deactivated,
            tgt.source_system_ref,
            tgt.last_modified_date
        ) values ( seq_gom_process_master_pk.nextval,   -- PK
                   gom_process_master_seq.nextval,      -- MASTER_ID,
                   1,                                   -- REVISION,
                   1,                                   -- CURRENT_REVISION,
                   nvl(v_org_entity_id, 1),             -- MASTER_ORGENTITY_ID,   -- Actual owner
                   p_product_id,                        -- MASTER_PRODUCT_ID,
                   p_wf_id,                             -- MASTER_WF_ID,
                   p_wf_core_process,                   -- MASTER_COREPROCESS,
                   p_title,                             -- MASTER_TITLE,
                   p_description,                       -- MASTER_DESCRIPTION,
                   p_parent_id,                         -- MASTER_PARENT_ID,
                   p_master_type_id,                    -- MASTER_TYPE,   -- HLP-5886
                   0,                                   -- MASTER_APPROVED_REVISION,
                   p_master_url,                        -- MASTER_URL,
                   0,                                   -- MASTER_DEACTIVATED,
                   p_source_key,                        -- SOURCE_SYSTEM_REF
                   current_timestamp                    -- LAST_MODIFIED_DATE
                    ) returning master_id into v_master_id;

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_NEW_RECORD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_new_record;

    function create_initial_revision (
        p_core_process_id in number,
        p_master_type_id  in number,
        p_wf_id           in number,
        p_title           in varchar2,
        p_description     in varchar2,
        p_product_id      in number,
        p_source_key      in varchar2,
        p_owner_id        in number
    ) return number is
        v_master_id number;
    begin
        log_debug('CREATE_INITIAL_REVISION', 'BEGIN');
      
      -- If its an INSERT then allocate a new Master ID + Revision
      --GOM_CREATE_NEW_RECORD
        v_master_id := create_new_record(
            p_org_entity_id   => p_owner_id,
            p_product_id      => p_product_id,
            p_wf_id           => p_wf_id,
            p_wf_core_process => p_core_process_id,
            p_title           => coalesce(p_title, p_description),
            p_description     => coalesce(p_description, p_title),
            p_parent_id       => null,
            p_master_type_id  => p_master_type_id,   -- HLP-5886: Missing value
            p_master_url      => null,
            p_source_key      => p_source_key
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision;

    function create_initial_revision (
        p_core_process_id in number,
        p_master_type_id  in number,
        p_wf_id           in number,
        p_title           in varchar2,
        p_description     in varchar2,
        p_product_id      in number,
        p_source_key      in varchar2
    ) return number is
        v_master_id number;
    begin
        log_debug('CREATE_INITIAL_REVISION', 'BEGIN');

      -- Call CREATE_INITIAL_REVISION with default owner 1 (root) 
        v_master_id := create_initial_revision(
            p_core_process_id => p_core_process_id,
            p_master_type_id  => p_master_type_id,
            p_wf_id           => p_wf_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => p_product_id,
            p_source_key      => p_source_key,
            p_owner_id        => 1
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision;

   -- Wrapper for Organisation
    function create_initial_revision_org (
        p_title          in varchar2,
        p_description    in varchar2,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_entities_id,
            p_master_type_id  => nvl(p_master_type_id, k_mt_organisation_id),
            p_wf_id           => k_wf_organisation_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key,
            p_owner_id        => p_owner_id
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_ORG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_org;

   -- Wrapper for Organisation
    function create_initial_revision_org (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_entities_id,
            p_master_type_id  => k_mt_organisation_id,
            p_wf_id           => k_wf_organisation_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key,
            p_owner_id        => p_owner_id
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_ORG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_org;

   -- Wrapper for Organisation
    function create_initial_revision_org (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_entities_id,
            p_master_type_id  => k_mt_organisation_id,
            p_wf_id           => k_wf_organisation_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_ORG',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_org;

   -- Wrapper for Medicinal Product with Owner
    function create_initial_revision_mp (
        p_title          in varchar2,
        p_description    in varchar2,
        p_product_id     in number,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number
    ) return number is
        v_master_id number;
    begin
      -- Call with Owner
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => nvl(p_master_type_id, k_mt_mp_id),
            p_wf_id           => k_wf_mp_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => p_product_id,
            p_source_key      => p_source_key,
            p_owner_id        => p_owner_id
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_MP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_mp;

   -- Wrapper for Medicinal Product with Owner
    function create_initial_revision_mp (
        p_title       in varchar2,
        p_description in varchar2,
        p_product_id  in number,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number is
        v_master_id number;
    begin
      -- Call with Owner
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => k_mt_mp_id,
            p_wf_id           => k_wf_mp_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => p_product_id,
            p_source_key      => p_source_key,
            p_owner_id        => p_owner_id
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_MP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_mp;

   -- Wrapper for Medicinal Product
    function create_initial_revision_mp (
        p_title       in varchar2,
        p_description in varchar2,
        p_product_id  in number,
        p_source_key  in varchar2
    ) return number is
        v_master_id number;
    begin
      -- Call without Owner
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => k_mt_mp_id,
            p_wf_id           => k_wf_mp_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => p_product_id,
            p_source_key      => p_source_key
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_MP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_mp;

   -- Wrapper for License
   -- HLP-5886: Added Master Type
    function create_initial_revision_license (
        p_title          in varchar2,
        p_description    in varchar2,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number
    ) return number is
        v_master_id number;
    begin
      --v_master_id := CREATE_INITIAL_REVISION (p_Core_Process_ID => k_CP_PRODUCTS_ID, p_Master_Type_ID => k_MT_MP_LICENSE_ID, p_WF_ID => k_WF_MP_LICENSE_ID, p_Title => p_Title, p_Description => p_Description, p_Product_ID => NULL, p_Source_Key => p_Source_Key, p_Owner_ID => p_Owner_ID);
      -- Ascendis HLP-5886:
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => p_master_type_id,
            p_wf_id           => k_wf_mp_license_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key,
            p_owner_id        => p_owner_id
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_LICENSE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_license;

   -- Wrapper for License
    function create_initial_revision_license (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => k_mt_mp_license_id,
            p_wf_id           => k_wf_mp_license_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key,
            p_owner_id        => null
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_LICENSE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_license;

   -- Wrapper for License
    function create_initial_revision_license (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => k_mt_mp_license_id,
            p_wf_id           => k_wf_mp_license_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key,
            p_owner_id        => null
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_LICENSE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_license;

   -- Wrapper for Sci. Ing. Group (NPCG)
    function create_initial_revision_sci_ing_grp (
        p_title          in varchar2,
        p_description    in varchar2,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => nvl(p_master_type_id, k_mt_sig_id),
            p_wf_id           => k_wf_sig_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key,
            p_owner_id        => p_owner_id
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_SCI_ING_GRP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_sci_ing_grp;

   -- Wrapper for Sci. Ing. Group (NPCG)
    function create_initial_revision_sci_ing_grp (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => k_mt_sig_id,
            p_wf_id           => k_wf_sig_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key,
            p_owner_id        => p_owner_id
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_SCI_ING_GRP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_sci_ing_grp;

   -- Wrapper for Sci. Ing. Group (NPCG)
    function create_initial_revision_sci_ing_grp (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => k_mt_sig_id,
            p_wf_id           => k_wf_sig_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_SCI_ING_GRP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_sci_ing_grp;
   
   -- Wrapper for Medicinal Product Group
    function create_initial_revision_mp_grp (
        p_title          in varchar2,
        p_description    in varchar2,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => nvl(p_master_type_id, k_mt_mp_grp_id),
            p_wf_id           => k_wf_mp_grp_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key,
            p_owner_id        => p_owner_id
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_MP_GRP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_mp_grp;
   
   -- Wrapper for Medicinal Product Group
    function create_initial_revision_mp_grp (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => k_mt_mp_grp_id,
            p_wf_id           => k_wf_mp_grp_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key,
            p_owner_id        => p_owner_id
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_MP_GRP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_mp_grp;

   -- Wrapper for Medicinal Product Group
    function create_initial_revision_mp_grp (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => k_mt_mp_grp_id,
            p_wf_id           => k_wf_mp_grp_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_MP_GRP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_mp_grp;

   -- Wrapper for Substance Group
    function create_initial_revision_sub_grp (
        p_title          in varchar2,
        p_description    in varchar2,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => nvl(p_master_type_id, k_mt_sbg_id),
            p_wf_id           => k_wf_sbg_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key,
            p_owner_id        => p_owner_id
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_SUB_GRP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_sub_grp;

   -- Wrapper for Substance Group
    function create_initial_revision_sub_grp (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => k_mt_sbg_id,
            p_wf_id           => k_wf_sbg_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key,
            p_owner_id        => p_owner_id
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_SUB_GRP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_sub_grp;

   -- Wrapper for Substance Group
    function create_initial_revision_sub_grp (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => k_mt_sbg_id,
            p_wf_id           => k_wf_sbg_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_SUB_GRP',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_sub_grp;

   -- Wrapper for Devices
    function create_initial_revision_device (
        p_title          in varchar2,
        p_description    in varchar2,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => nvl(p_master_type_id, k_mt_devices_id),
            p_wf_id           => k_wf_devices_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key,
            p_owner_id        => p_owner_id
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_DEVICE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_device;

   -- Wrapper for Devices
    function create_initial_revision_device (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => k_mt_devices_id,
            p_wf_id           => k_wf_devices_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key,
            p_owner_id        => p_owner_id
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_DEVICE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_device;

   -- Wrapper for Devices
    function create_initial_revision_device (
        p_title       in varchar2,
        p_description in varchar2,
        p_source_key  in varchar2
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_products_id,
            p_master_type_id  => k_mt_devices_id,
            p_wf_id           => k_wf_devices_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => p_source_key
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_DEVICE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_device;

   -- Wrapper for MedDRA Serious Terms Collection
    function create_initial_revision_mc_serious_terms (
        p_title       in varchar2,
        p_description in varchar2
    ) return number is
        v_master_id number;
    begin
        v_master_id := create_initial_revision(
            p_core_process_id => k_cp_dictionaries_id,
            p_master_type_id  => k_mt_mc_serious_id,
            p_wf_id           => k_wf_meddra_col_id,
            p_title           => p_title,
            p_description     => p_description,
            p_product_id      => null,
            p_source_key      => 'MC_ST'
        );

        return v_master_id;
    exception
        when others then
         -- Log Error
            log_error('CREATE_INITIAL_REVISION_MC_SERIOUS_TERMS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_initial_revision_mc_serious_terms;

   -- This function creates a new Revision record in GOM_PROCESS_MASTER without cloning anything else
   -- HLP-5886: New overload adding Master Type, Title and Description.
    function create_new_revision (
        p_master_id      in number,
        p_deactivated    in number,
        p_product_id     in number,
        p_source_key     in varchar2,
        p_owner_id       in number,
        p_master_type_id in number,
        p_title          in varchar2,
        p_description    in varchar2
    ) return number is
        v_last_revision number;
        v_new_revision  number;
    begin
        log_debug('CREATE_NEW_REVISION', 'BEGIN p_Master_ID='
                                         || p_master_id
                                         || ', p_Deactivated='
                                         || p_deactivated
                                         || ', p_Product_ID='
                                         || p_product_id
                                         || ', p_Source_Key='
                                         || p_source_key
                                         || ', p_Owner_ID='
                                         || p_owner_id);
      
      -- Get the last and new revision numbers
        v_last_revision := get_last_revision(p_master_id);
        v_new_revision := v_last_revision + 1;
      
      -- Clone the last record for new revision
        log_info('CREATE_NEW_REVISION', 'v_last_revision='
                                        || v_last_revision
                                        || ', v_new_revision='
                                        || v_new_revision);
        insert into gom_process_master tgt (
            tgt.gom_process_master_id,
            tgt.master_id,
            tgt.revision,
            tgt.current_revision,
            tgt.master_lastchanged,
            tgt.master_createtime,
            tgt.master_orgentity_id,
            tgt.master_product_id,
            tgt.master_study_id,
            tgt.master_title,
            tgt.master_description,
            tgt.master_wf_id,
            tgt.master_notes,
            tgt.master_duedate,
            tgt.master_type,
            tgt.master_coreprocess,
            tgt.master_parent_id,
            tgt.master_orgentity_dest_id,
            tgt.master_user_id,
            tgt.master_workflow_complete,
            tgt.master_url,
            tgt.master_snippets,
            tgt.master_approved_revision,
            tgt.master_deactivated,
            tgt.master_priority,
            tgt.master_contents,
            tgt.master_priority_override,
            tgt.source_system_ref,
            tgt.last_modified_date
        )
            select
                seq_gom_process_master_pk.nextval               as gom_process_master_id,
                src.master_id                                   as master_id,
                v_new_revision                                  as revision,
                1                                               as current_revision,
                src.master_lastchanged                          as master_lastchanged,
                src.master_createtime                           as master_createtime,
                nvl(p_owner_id, src.master_orgentity_id)        as master_orgentity_id,
                coalesce(p_product_id, src.master_product_id)   as master_product_id,
                src.master_study_id                             as master_study_id,
                nvl(p_title, src.master_title)                  as master_title,         -- HLP-5886: Fix loss of Title in Ascendis
                nvl(p_description, src.master_description)      as master_description,   -- HLP-5886: Fix loss of Description in Ascendis
                src.master_wf_id                                as master_wf_id,
                src.master_notes                                as master_notes,
                src.master_duedate                              as master_duedate,
                nvl(p_master_type_id, src.master_type)          as master_type,          -- HLP-5886: Fix loss of Master Type in Ascendis
                src.master_coreprocess                          as master_coreprocess,
                src.master_parent_id                            as master_parent_id,
                src.master_orgentity_dest_id                    as master_orgentity_dest_id,
                src.master_user_id                              as master_user_id,
                0                                               as master_workflow_complete,
                src.master_url                                  as master_url,
                src.master_snippets                             as master_snippets,
                0                                               as master_approved_revision,
                coalesce(p_deactivated, src.master_deactivated) as master_deactivated,   -- Does not work because trigger reverts it!  Fix is below.
                src.master_priority                             as master_priority,
                src.master_contents                             as master_contents,
                src.master_priority_override                    as master_priority_override,
                trim(p_source_key)                              as source_system_ref,
                current_timestamp                               as last_modified_date
            from
                gom_process_master src
            where
                    master_id = p_master_id
                and revision = v_last_revision;

      -- Fix for Deactivation
        if p_deactivated = 1 then
            update gom_process_master tgt
            set
                tgt.master_deactivated = p_deactivated
            where
                    tgt.master_id = p_master_id
                and tgt.revision = v_new_revision;

        end if;
      
      -- Update prior versions to clear the CURRENT_REVISION flag
        update gom_process_master tgt
        set
            tgt.current_revision = 0
        where
                tgt.master_id = p_master_id
            and tgt.revision < v_new_revision
            and tgt.current_revision = 1;

        return v_new_revision;
    exception
        when others then
         -- Log Error
            log_error('CREATE_NEW_REVISION',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_new_revision;

   -- This function creates a new Revision record in GOM_PROCESS_MASTER without cloning anything else
   -- Wrapper without Master_Type, Title, Description
    function create_new_revision (
        p_master_id   in number,
        p_deactivated in number,
        p_product_id  in number,
        p_source_key  in varchar2,
        p_owner_id    in number
    ) return number is
        v_new_revision number;
    begin
        log_debug('CREATE_NEW_REVISION',
                  'BEGIN p_Master_ID='
                  || p_master_id
                  || ', p_Deactivated='
                  || p_deactivated
                  || ', p_Product_ID='
                  || p_product_id
                  || ', p_Source_Key='
                  || p_source_key
                  || ', p_Owner_ID='
                  || to_char(p_owner_id));
      --v_new_revision := CREATE_NEW_REVISION (p_Master_ID => p_Master_ID, p_Deactivated => p_Deactivated, p_Product_ID => p_Product_ID, p_Source_Key => p_Source_Key, p_Owner_ID => p_Owner_ID);
        v_new_revision := create_new_revision(
            p_master_id      => p_master_id,
            p_deactivated    => p_deactivated,
            p_product_id     => p_product_id,
            p_source_key     => p_source_key,
            p_owner_id       => p_owner_id,
            p_master_type_id => null,
            p_title          => null,
            p_description    => null
        );

        return v_new_revision;
    end create_new_revision;

   -- This function creates a new Revision record in GOM_PROCESS_MASTER without cloning anything else
   -- Wrapper without Owner, Master_Type, Title, Description
    function create_new_revision (
        p_master_id   in number,
        p_deactivated in number,
        p_product_id  in number,
        p_source_key  in varchar2
    ) return number is
        v_new_revision number;
    begin
        log_debug('CREATE_NEW_REVISION', 'BEGIN p_Master_ID='
                                         || p_master_id
                                         || ', p_Deactivated='
                                         || p_deactivated
                                         || ', p_Product_ID='
                                         || p_product_id
                                         || ', p_Source_Key='
                                         || p_source_key);

        v_new_revision := create_new_revision(
            p_master_id   => p_master_id,
            p_deactivated => p_deactivated,
            p_product_id  => p_product_id,
            p_source_key  => p_source_key,
            p_owner_id    => null
        );

        return v_new_revision;
    end create_new_revision;

   -- This function creates a new Revision record in GOM_PROCESS_MASTER without cloning anything else
   -- Wrapper with Master ID only
    function create_new_revision (
        p_master_id in number
    ) return number is
        v_new_revision number;
    begin
        log_debug('CREATE_NEW_REVISION', 'BEGIN p_Master_ID=' || p_master_id);
        v_new_revision := create_new_revision(
            p_master_id   => p_master_id,
            p_deactivated => null,
            p_product_id  => null,
            p_source_key  => null
        );

        return v_new_revision;
    exception
        when others then
         -- Log Error
            log_error('CREATE_NEW_REVISION',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_new_revision;

   -- This function creates a new Revision record in GOM_PROCESS_MASTER without cloning anything else
    function create_new_revision (
        p_master_id in number,
        p_owner_id  in number
    ) return number is
        v_new_revision number;
    begin
        log_debug('CREATE_NEW_REVISION', 'BEGIN p_Master_ID='
                                         || p_master_id
                                         || ', p_Owner_ID='
                                         || p_owner_id);
        v_new_revision := create_new_revision(
            p_master_id   => p_master_id,
            p_deactivated => null,
            p_product_id  => null,
            p_source_key  => null,
            p_owner_id    => p_owner_id
        );

        return v_new_revision;
    exception
        when others then
         -- Log Error
            log_error('CREATE_NEW_REVISION',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end create_new_revision;

   -- Nullify by creating new deactivated revision
   -- Added Owner
    function nullify_master (
        p_master_id  in number,
        p_product_id in number,
        p_source_key in varchar2,
        p_owner_id   in number
    ) return number is
        v_revision number;
    begin
        log_debug('NULLIFY_MASTER', 'BEGIN');

      -- Create a new revision for nullification
        v_revision := create_new_revision(
            p_master_id   => p_master_id,
            p_deactivated => 1,
            p_product_id  => p_product_id,
            p_source_key  => null,
            p_owner_id    => p_owner_id
        );

        return v_revision;
    exception
        when others then
         -- Log Error
            log_error('NULLIFY_MASTER',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end nullify_master;

   -- Nullify by creating new deactivated revision
   -- Wrapper without Owner
    function nullify_master (
        p_master_id  in number,
        p_product_id in number,
        p_source_key in varchar2
    ) return number is
        v_revision number;
    begin
        log_debug('NULLIFY_MASTER', 'BEGIN');

      -- Create a new revision for nullification
        v_revision := create_new_revision(
            p_master_id   => p_master_id,
            p_deactivated => 1,
            p_product_id  => p_product_id,
            p_source_key  => null,
            p_owner_id    => null
        );

        return v_revision;
    exception
        when others then
         -- Log Error
            log_error('NULLIFY_MASTER',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end nullify_master;

   -- Wrapper without Product ID
    function nullify_master (
        p_master_id in number,
        p_owner_id  in number
    ) return number is
        v_revision number;
    begin
        v_revision := nullify_master(
            p_master_id  => p_master_id,
            p_product_id => null,
            p_source_key => null,
            p_owner_id   => p_owner_id
        );

        return v_revision;
    exception
        when others then
         -- Log Error
            log_error('NULLIFY_MASTER',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end nullify_master;

   -- Wrapper without Product ID
    function nullify_master (
        p_master_id in number
    ) return number is
        v_revision number;
    begin
        v_revision := nullify_master(
            p_master_id  => p_master_id,
            p_product_id => null,
            p_source_key => null
        );

        return v_revision;
    exception
        when others then
         -- Log Error
            log_error('NULLIFY_MASTER',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end nullify_master;

    procedure delete_master_cascade (
        p_master_id in number
    ) is
    begin      
      -- Delete from ICSR
      -- Delete from MIR

      -- Delete from GOM_PROCESS_CHILD
        delete from gom_process_child tgt
        where
            tgt.child_id = p_master_id;

        delete from gom_master_metadata tgt
        where
            tgt.master_id = p_master_id;

        delete from gom_process_master tgt
        where
            tgt.master_id = p_master_id;

    exception
        when others then
         -- Log Error
            log_error('DELETE_MASTER_CASCADE',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end delete_master_cascade;

-- *************************************************** HELPER FUNCTIONS: FIND MASTERS ***************************************************

    function find_master (
        p_title in varchar2,
        p_cp_id in number,
        p_wf_id in number
    ) return number is
        v_master_id number;
    begin
        log_debug('FIND_MASTER', 'BEGIN');
        select
            master_id
        into v_master_id
        from
            gom_process_master gpm
        where
                upper(gpm.master_title) = upper(p_title)
            and gpm.master_coreprocess = p_cp_id
            and gpm.master_wf_id = p_wf_id
            and gpm.current_revision = 1
            and nvl(gpm.master_deactivated, 0) = 0;

        return v_master_id;
    exception
        when no_data_found then
            return null;
        when others then
         -- Log Error
            log_error('FIND_MASTER',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end find_master;

    function find_product_group (
        p_group_name in varchar2
    ) return number is
        v_master_id number;
    begin
        v_master_id := find_master(
            p_title => p_group_name,
            p_cp_id => k_cp_products_id,
            p_wf_id => k_wf_mp_grp_id
        );

        return v_master_id;
    end find_product_group;

    function is_nullified (
        p_master_id in number
    ) return number is
        v_nullified_flag number;
    begin
        log_debug('IS_NULLIFIED', 'BEGIN');
        select
            max(nvl(gpm.master_deactivated, 0))
        into v_nullified_flag
        from
            gom_process_master gpm
        where
            gpm.master_id = p_master_id;

        return v_nullified_flag;
        log_debug('IS_NULLIFIED', 'END');
    exception
        when others then
         -- Log Error
            log_error('IS_NULLIFIED',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end is_nullified;

    procedure set_parent (
        p_master_id in number,
        p_revision  in number,
        p_parent_id in number
    ) is
        v_revision number := p_revision;
        v_count    number;
    begin
        log_info('SET_PARENT', 'BEGIN p_Master_ID='
                               || p_master_id
                               || ', p_Revision='
                               || p_revision
                               || ', p_Parent_ID='
                               || p_parent_id);

      -- p_Parent_ID to be updated cannot be NULL.
      -- N.B. that p_Parent_ID CAN be null, in case of unsetting a Master Parent
        if ( p_master_id is not null ) then
            if p_revision is not null then
            -- Use the Revision specified
                v_revision := p_revision;
            else
            -- Get the latest revision
                select
                    max(revision)
                into v_revision
                from
                    gom_process_master gpm
                where
                    gpm.master_id = p_master_id;

            end if;

            if v_revision > 0 then
                update gom_process_master gpm
                set
                    gpm.master_parent_id = p_parent_id
                where
                        gpm.master_id = p_master_id
                    and gpm.revision = v_revision;

                v_count := sql%rowcount;
            end if;

        end if;

        log_info('SET_PARENT',
                 'END (updated '
                 || to_char(v_count)
                 || ' rows)');
    exception
        when others then
         -- Log Error
            log_error('SET_PARENT',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end set_parent;

    procedure link_record (
        p_master_id        in number,
        p_revision         in number,
        p_linked_master_id in number,
        p_link_type_id     in number,
        p_reason           in varchar2
    ) is
        v_revision number := p_revision;
        v_count    number;
    begin
        log_info('LINK_RECORD', 'BEGIN p_Master_ID='
                                || p_master_id
                                || ', p_Revision='
                                || p_revision
                                || ', p_Linked_Master_ID='
                                || p_linked_master_id
                                || ', p_Link_Type_ID='
                                || p_link_type_id
                                || ', p_Reason='
                                || p_reason);

      -- p_Parent_ID to be updated cannot be NULL
      -- p_Linked_Master_ID cannot be NULL (unlike SET_PARENT above)
        if
            ( p_master_id is not null )
            and ( p_linked_master_id is not null )
        then
            if p_revision is not null then
            -- Use the Revision specified
                v_revision := p_revision;
            else
            -- Get the latest revision
                select
                    max(revision)
                into v_revision
                from
                    gom_process_master gpm
                where
                    gpm.master_id = p_master_id;

            end if;

            if v_revision > 0 then
                merge into gom_process_master_linked_records tgt
                using (
                    select
                        p_master_id        master_id,
                        v_revision         revision,
                        p_linked_master_id linked_master_id,
                        p_link_type_id     link_type_id,
                        p_reason           reason
                    from
                        dual
                ) src on ( ( src.master_id = tgt.master_id )
                           and ( src.revision = tgt.revision )
                           and ( src.linked_master_id = tgt.linked_master_id ) )
                when not matched then
                insert (
                    tgt.id,
                    tgt.master_id,
                    tgt.linked_master_id,
                    tgt.link_type_id,
                    tgt.reason,
                    tgt.revision )
                values
                    ( gom_process_master_linked_records_seq.nextval,
                      src.master_id,
                      src.linked_master_id,
                      src.link_type_id,
                      src.reason,
                      src.revision )
                when matched then update
                set tgt.reason = src.reason;

                v_count := sql%rowcount;
            end if;

        end if;

        log_info('LINK_RECORD',
                 'END (updated '
                 || to_char(v_count)
                 || ' rows)');
    exception
        when others then
         -- Log Error
            log_error('LINK_RECORD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end link_record;

    procedure unlink_record (
        p_master_id        in number,
        p_revision         in number,
        p_linked_master_id in number,
        p_link_type_id     in number
    ) is
        v_revision number := p_revision;
        v_count    number;
    begin
        log_info('UNLINK_RECORD', 'BEGIN p_Master_ID='
                                  || p_master_id
                                  || ', p_Revision='
                                  || p_revision
                                  || ', p_Linked_Master_ID='
                                  || p_linked_master_id
                                  || ', p_Link_Type_ID='
                                  || p_link_type_id);

      -- p_Parent_ID to be updated cannot be NULL
      -- p_Linked_Master_ID cannot be NULL (unlike SET_PARENT above)
        if
            ( p_master_id is not null )
            and ( p_linked_master_id is not null )
        then
            if p_revision is not null then
            -- Use the Revision specified
                v_revision := p_revision;
            else
            -- Get the latest revision
                select
                    max(revision)
                into v_revision
                from
                    gom_process_master gpm
                where
                    gpm.master_id = p_master_id;

            end if;

         -- Delete any link
            delete from gom_process_master_linked_records tgt
            where
                    tgt.master_id = p_master_id
                and tgt.revision = v_revision
                and tgt.linked_master_id = p_linked_master_id
                and tgt.link_type_id = p_link_type_id;

        end if;

        log_info('UNLINK_RECORD',
                 'END (updated '
                 || to_char(v_count)
                 || ' rows)');
    exception
        when others then
         -- Log Error
            log_error('UNLINK_RECORD',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());

            raise;
    end unlink_record;

    function master_revision_exists (
        p_master_id in number,
        p_revision  in number
    ) return boolean is
        v_count number;
    begin
        select
            count(1)
        into v_count
        from
            gom_process_master gpm
        where
                master_id = p_master_id
            and revision = p_revision;

        if v_count > 0 then
            return true;
        else
            return false;
        end if;
    end master_revision_exists;

    function master_exists (
        p_master_id in number
    ) return boolean is
        v_count number;
    begin
        select
            count(1)
        into v_count
        from
            gom_process_master gpm
        where
            master_id = p_master_id;

        if v_count > 0 then
            return true;
        else
            return false;
        end if;
    end master_exists;

    function master_exists_1cv (
        p_master_id in number
    ) return boolean is
        v_count number;
    begin
        select
            count(1)
        into v_count
        from
            gom_process_master gpm
        where
                gpm.master_id = p_master_id
            and nvl(gpm.master_deactivated, 0) = 0
            and gpm.current_revision = 1;

        if v_count > 0 then
            return true;
        else
            return false;
        end if;
    end master_exists_1cv;

    procedure copy_gom_master_metadata (
        p_src_master_id in number,
        p_src_revision  in number,
        p_tgt_master_id in number,
        p_tgt_revision  in number
    ) is
    begin

      -- MP Custom fields
        merge into gom_master_metadata tgt
        using (
            select
                g.create_time,
                g.dataelement_id,
                g.dataelement_name,
                g.score,
                g.score_type,
                g.verified_state,
                g.verified_by_user,
                g.reason_description,
                g.reason_id,
                g.verified_lastchanged_time,
                g.seq1,
                g.seq2,
                g.dataelement_value,
                g.confidence_score
            from
                gom_master_metadata g
            where
                    g.master_id = p_src_master_id
                and g.master_revision = p_src_revision
        ) src on ( ( tgt.master_id = p_tgt_master_id )
                   and ( tgt.master_revision = p_tgt_revision )
                   and ( src.dataelement_name = tgt.dataelement_name ) )
        when not matched then
        insert (
            tgt.id,
            tgt.master_id,
            tgt.master_revision,
            tgt.create_time,
            tgt.dataelement_id,
            tgt.dataelement_name,
            tgt.score,
            tgt.score_type,
            tgt.verified_state,
            tgt.verified_by_user,
            tgt.reason_description,
            tgt.reason_id,
            tgt.verified_lastchanged_time,
            tgt.seq1,
            tgt.seq2,
            tgt.dataelement_value,
            tgt.confidence_score )
        values
            ( gom_master_metadata_seq.nextval,
              p_tgt_master_id,
              p_tgt_revision,
              src.create_time,
              src.dataelement_id,
              src.dataelement_name,
              src.score,
              src.score_type,
              src.verified_state,
              src.verified_by_user,
              src.reason_description,
              src.reason_id,
              src.verified_lastchanged_time,
              src.seq1,
              src.seq2,
              src.dataelement_value,
              src.confidence_score );

    end copy_gom_master_metadata;

    function get_master_type_id (
        p_wf_id       in number,
        p_description in varchar2,
        p_tag         in varchar2,
        p_is_factory  in number
    ) return number is
        v_result number;
    begin
        begin
         -- Get Master Type ID by Tag + Is-Factory
            select
                lv_numval1
            into v_result
            from
                gom_lv lk
            where
                    lk.lv_refid = 10
                and lk.lv_numval2 = nvl(p_wf_id, lk.lv_numval2)
                and lk.lv_charval2 = trim(p_tag)
                and lk.lv_is_factory = p_is_factory
                and lk.nullified_date is null;

        exception
            when no_data_found then
                begin
               -- Get Master Type ID by Description + Is-Factory
                    select
                        lv_numval1
                    into v_result
                    from
                        gom_lv lk
                    where
                            lk.lv_refid = 10
                        and lk.lv_numval2 = nvl(p_wf_id, lk.lv_numval2)
                        and upper(lk.lv_charval1) = upper(trim(p_description))
                        and lk.lv_is_factory = p_is_factory
                        and lk.nullified_date is null;

                exception
                    when others then
                        null;
                end;
            when others then
                null;
        end;

        if
            ( v_result is null )
            and ( p_wf_id is not null )
            and ( p_description is not null )
            and ( p_tag is not null )
            and ( p_is_factory is not null )
            and ( p_description <> p_tag )
        then
            log_debug('GET_MASTER_TYPE_ID',
                      'Creating Master Type ID for '
                      || p_tag
                      || ', with description '
                      || p_description
                      || ', under WF ID '
                      || to_char(p_wf_id)
                      || '...');

         -- Get new Master Type ID
            v_result := gom_lv_numval1_id.nextval;

         -- Register new Master Type ID
            insert into gom_lv (
                lv_id,
                lv_lastchanged,
                lv_refid,
                lv_numval1,
                lv_numval2,
                lv_charval1,
                lv_charval2,
                lv_createtime,
                lv_is_factory
            ) values ( gom_lv_seq.nextval,
                       current_timestamp,
                       10,
                       v_result,
                       p_wf_id,
                       trim(p_description),
                       upper(trim(p_tag)),
                       current_timestamp,
                       p_is_factory );

            log_info('GET_MASTER_TYPE_ID',
                     'Creating Master Type ID for '
                     || p_tag
                     || ', with description '
                     || p_description
                     || ', under WF ID '
                     || to_char(p_wf_id)
                     || '...   record inserted!');

        end if;

        return v_result;
    end get_master_type_id;

    function get_master_type_code (
        p_master_type_id in number
    ) return varchar2 is
        v_result varchar2(4000 char);
    begin

      -- Get Master Type by ID, and return Code or Description if there is no code
        select
            trim(nvl(lv_charval2, lv_charval1)) as mt_code
        into v_result
        from
            gom_lv lk
        where
                lk.lv_refid = 10
            and lk.lv_numval1 = p_master_type_id
            and lk.nullified_date is null;

        return v_result;
    end get_master_type_code;

end;
/

