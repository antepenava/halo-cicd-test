-- liquibase formatted sql
-- changeset HALO:1764246450764 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_specs\prohalo_factorydata.sql
-- sqlcl_snapshot src/database/halo/package_specs/prohalo_factorydata.sql:null:ae8dbfb366b3b2ef015acfb2e640dd94adddce3f:create

create or replace package halo.prohalo_factorydata is
/******************************************************************************
   PURPOSE:    Manages sync. of master data from ProHALO. The Package calls REST endpoints in the prohalo source system and updates local records with the master data from PROHALO.
   AUTHOR:     Peter Stroyer Pallesen

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   5.1        2025-05-06  JD         Added Territories Filter
   5.0        2025-04-11  JD         HLP-10075: Switch to multi-tenancy
   4.0        2024-07-12  Stjepan B. HLP-9041 : Changes to support multi-tenant solution
   3.0        2024-02-12  AJ         HLP-7772 : Removing k_PROHALO_root_org as it will be calculated GLOBAL_CONFIG.GET_ROOT_ORGANISATION
   2.0        2024-01-26  Stjepan B. HLP-7780 : Changes to support multi-tenant solution
   1.0        2022-12-13  PSP        HLP-3142 : Created

******************************************************************************/
   -- Logging
    k_user_name constant varchar2(50 char) := 'HALO';
    k_module_name constant varchar2(50 char) := 'PROHALO';
    k_package_name constant varchar2(50 char) := 'PROHALO_FACTORYDATA';
    k_ll_debug constant number := 1;
    k_ll_info constant number := 2;
    k_ll_warn constant number := 3;
    k_ll_error constant number := 4;

   -- PROHALO linkage - Note that these are, and should be, hardcoded
    k_externalentitiesurl constant varchar2(100) := 'https://halodev.insife.cloud/ords/halo/prohalo/externalentities'; --replace with final environment
    k_regintelurl constant varchar2(100) := 'https://halodev.insife.cloud/ords/halo/prohalo/regintel'; --replace with final environment
    k_countriesurl constant varchar2(100) := 'https://halodev.insife.cloud/ords/halo/prohalo/countries'; --replace with final environment
    k_linksurl constant varchar2(100) := 'https://halodev.insife.cloud/ords/halo/prohalo/links'; --replace with final environment
    k_attachmentsurl constant varchar2(100) := 'https://halodev.insife.cloud/ords/halo/prohalo/attachments'; --replace with final environment

   -- ! NOTE: Preliminary configuration - this is subject to change in PROHALO 1.0
    k_prohalo_root_org constant varchar2(100) := gom_get_common_profile_value('PROHALO', 'Root organization');
    k_prohalo_tenant_org constant varchar2(100) := gom_get_common_profile_value('PROHALO', 'Tenant organization');
    k_prohalo_authorization constant varchar2(100) := gom_decrypt(gom_get_common_profile_value('PROHALO', 'Authorization key'));
    k_prohalo_entity_id constant number := gom_get_common_profile_value('PROHALO', 'RegIntel Entity ID');
    k_prohalo_entitysecretkey constant varchar2(100) := gom_decrypt(gom_get_common_profile_value('PROHALO', 'RegIntel Entity Secret Key'
    ));
    k_prohalo_override constant varchar2(100) := nvl(
        gom_get_common_profile_value('PROHALO', 'Override mode (always update)'),
        0
    );
    k_prohalo_completetask constant varchar2(100) := nvl(
        gom_get_common_profile_value('PROHALO', 'Complete first task?'),
        0
    );
    k_prohalo_territoriesfilter constant varchar2(100) := gom_get_common_profile_value('PROHALO', 'Territories Filter');
    procedure sync_ext_entities (
        p_entity_id in number
    );

    procedure sync_reg_intel (
        p_entity_id in number
    );

    procedure sync_all_links (
        p_entity_id in number
    );

    procedure sync_all_attachments (
        p_entity_id in number
    );

    procedure sync_links (
        p_master_id        in number,
        p_revision         in number,
        p_entity_id        in number,
        p_target_master_id in number
    );

    procedure sync_attachments (
        p_master_id        in number,
        p_revision         in number,
        p_entity_id        in number,
        p_target_master_id in number
    );

end prohalo_factorydata;
/

