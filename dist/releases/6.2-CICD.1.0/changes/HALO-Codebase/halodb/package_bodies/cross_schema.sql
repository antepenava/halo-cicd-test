-- liquibase formatted sql
-- changeset HALODB:1764246605886 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\cross_schema.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/cross_schema.sql:null:43bf76fc36f761044b2c7041beb435521bc7f294:create

create or replace package body halodb.cross_schema is
/******************************************************************************
   NAME:       CROSS_SCHEMA
   PURPOSE:    
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.2        2024-02-27  lomaxd     3. Added DO_CIDX_MPD_PI + DO_CIDX_MPD_PI_MISSPELLING, DO_CIDX_MPD_SUBSTANCE, DO_CIDX_MPD_SUBSTANCE_NAME, DO_CIDX_MPD_SUBSTANCE_NAME_MISSPELLING.
   1.1        2023-12-20  lomaxd     2. Added API_AUTHENTICATE + GET_ROOT_TENANT_ID for MPD APIs.
   1.0        2023-10-18  lomaxd     1. Created this package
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

    procedure log_trace (
        p_procname in varchar2,
        p_logtext  varchar2
    ) is
    begin
        write_log(p_procname, halo_db_logger.k_ll_trace, p_logtext);
    end log_trace;

    procedure recompile_me is
    begin
        log_debug(
            p_procname => 'RECOMPILE_ME',
            p_logtext  => 'Dummy log entry.  Ignore.'
        );
    end recompile_me;

   -- *************************************************** MAIN CODE ***************************************************

    procedure rebuild_index (
        p_indexname in varchar2
    ) is
    begin
        log_debug('REBUILD_INDEX', 'BEGIN p_IndexName=' || p_indexname);
        halo_db_util.rebuild_index(p_indexname => p_indexname);
        log_debug('REBUILD_INDEX', 'END');
    end rebuild_index;

    procedure rebuild_tbl_indexes (
        p_tablename in varchar2
    ) is
    begin
        log_debug('REBUILD_TBL_INDEXES', 'BEGIN p_TableName=' || p_tablename);
        halo_db_util.rebuild_tbl_indexes(p_tablename => p_tablename);
        log_debug('REBUILD_TBL_INDEXES', 'END');
    end rebuild_tbl_indexes;

    procedure rebuild_all_indexes is
    begin
        log_debug('REBUILD_ALL_INDEXES', 'BEGIN');
        halo_db_util.rebuild_all_indexes;
        log_debug('REBUILD_ALL_INDEXES', 'END');
    end rebuild_all_indexes;

    procedure rebuild_unusable_indexes is
    begin
        log_debug('REBUILD_UNUSABLE_INDEXES', 'BEGIN');
        halo_db_util.rebuild_unusable_indexes;
        log_debug('REBUILD_UNUSABLE_INDEXES', 'END');
    end rebuild_unusable_indexes;

    procedure rebuild_unusable_tbl_indexes (
        p_tablename in varchar2
    ) is
    begin
        log_debug('REBUILD_UNUSABLE_TBL_INDEXES', 'BEGIN p_TableName=' || p_tablename);
        halo_db_util.rebuild_unusable_tbl_indexes(p_tablename => p_tablename);
        log_debug('REBUILD_UNUSABLE_TBL_INDEXES', 'END');
    end rebuild_unusable_tbl_indexes;

    procedure rebuild_unusable_tbls_indexes (
        p_pattern in varchar2
    ) is
    begin
        log_debug('REBUILD_UNUSABLE_TBLS_INDEXES', 'BEGIN p_Pattern=' || p_pattern);
        halo_db_util.rebuild_unusable_tbls_indexes(p_pattern => p_pattern);
        log_debug('REBUILD_UNUSABLE_TBLS_INDEXES', 'END');
    end rebuild_unusable_tbls_indexes;

    procedure refresh_domain_index (
        p_indexname in varchar2
    ) is
    begin
        log_debug('REFRESH_DOMAIN_INDEX', 'BEGIN p_IndexName=' || p_indexname);
        halo_db_util.refresh_domain_index(p_indexname => p_indexname);
        log_debug('REFRESH_DOMAIN_INDEX', 'END');
    end refresh_domain_index;

    procedure refresh_tbl_domain_indexes (
        p_tablename in varchar2
    ) is
    begin
        log_debug('REFRESH_TBL_DOMAIN_INDEXES', 'BEGIN p_TableName=' || p_tablename);
        halo_db_util.refresh_tbl_domain_indexes(p_tablename => p_tablename);
        log_debug('REFRESH_TBL_DOMAIN_INDEXES', 'END');
    end refresh_tbl_domain_indexes;

    procedure refresh_tbls_domain_indexes (
        p_pattern in varchar2
    ) is
    begin
        log_debug('REFRESH_TBLS_DOMAIN_INDEXES', 'BEGIN p_Pattern=' || p_pattern);
        halo_db_util.refresh_tbls_domain_indexes(p_pattern => p_pattern);
        log_debug('REFRESH_TBLS_DOMAIN_INDEXES', 'END');
    end refresh_tbls_domain_indexes;

    procedure optimize_domain_index (
        p_indexname in varchar2
    ) is
    begin
        log_debug('OPTIMIZE_DOMAIN_INDEX', 'BEGIN p_IndexName=' || p_indexname);
        halo_db_util.optimize_domain_index(p_indexname => p_indexname);
        log_debug('OPTIMIZE_DOMAIN_INDEX', 'END');
    end optimize_domain_index;

    procedure optimize_tbl_domain_indexes (
        p_tablename in varchar2
    ) is
    begin
        log_debug('OPTIMIZE_TBL_DOMAIN_INDEXES', 'BEGIN p_TableName=' || p_tablename);
        halo_db_util.optimize_tbl_domain_indexes(p_tablename => p_tablename);
        log_debug('OPTIMIZE_TBL_DOMAIN_INDEXES', 'END');
    end optimize_tbl_domain_indexes;

    procedure optimize_tbls_domain_indexes (
        p_pattern in varchar2
    ) is
    begin
        log_debug('OPTIMIZE_TBLS_DOMAIN_INDEXES', 'BEGIN p_Pattern=' || p_pattern);
        halo_db_util.optimize_tbls_domain_indexes(p_pattern => p_pattern);
        log_debug('OPTIMIZE_TBLS_DOMAIN_INDEXES', 'END');
    end optimize_tbls_domain_indexes;

    function api_authenticate (
        p_tenant_id      in number,
        p_auth_hash      in varchar2,
        p_auth_timestamp in timestamp
    ) return boolean is
    begin
        return prohalo_root.api_authenticate(
            p_tenant_id      => p_tenant_id,
            p_auth_hash      => p_auth_hash,
            p_auth_timestamp => p_auth_timestamp
        );
    end api_authenticate;

    function api_authenticate (
        p_tenant_id          in number,
        p_auth_hash          in varchar2,
        p_auth_timestamp_str in varchar2
    ) return boolean is
    begin
        return prohalo_root.api_authenticate(
            p_tenant_id          => p_tenant_id,
            p_auth_hash          => p_auth_hash,
            p_auth_timestamp_str => p_auth_timestamp_str
        );
    end api_authenticate;

    function get_root_tenant_id return number is
    begin
        return global_root_config.k_root_entity_id;
    end get_root_tenant_id;

    procedure event_management_start_job is
    begin
        log_debug('EVENT_MANAGEMENT_START_JOB', 'BEGIN');
        event_management_root.start_job;
        log_debug('EVENT_MANAGEMENT_START_JOB', 'END');
    end event_management_start_job;

    procedure do_cidx_mpd_pi is
    begin
        log_debug('DO_CIDX_MPD_PI', 'BEGIN');
        mpd_pi_sp_bulk.do_cidx_mpd_pi;
        log_debug('DO_CIDX_MPD_PI', 'END');
    end do_cidx_mpd_pi;

    procedure do_cidx_mpd_pi_misspelling is
    begin
        log_debug('DO_CIDX_MPD_PI_MISSPELLING', 'BEGIN');
        mpd_pi_sp_bulk.do_cidx_mpd_pi_misspelling;
        log_debug('DO_CIDX_MPD_PI_MISSPELLING', 'END');
    end do_cidx_mpd_pi_misspelling;

    procedure do_cidx_mpd_substance is
    begin
        log_debug('DO_CIDX_MPD_SUBSTANCE', 'BEGIN');
        product_management_bulk.do_cidx_mpd_substance;
        log_debug('DO_CIDX_MPD_SUBSTANCE', 'END');
    end do_cidx_mpd_substance;

    procedure do_cidx_mpd_substance_name is
    begin
        log_debug('DO_CIDX_MPD_SUBSTANCE_NAME', 'BEGIN');
        product_management_bulk.do_cidx_mpd_substance_name;
        log_debug('DO_CIDX_MPD_SUBSTANCE_NAME', 'END');
    end do_cidx_mpd_substance_name;

    procedure do_cidx_mpd_substance_name_misspelling is
    begin
        log_debug('DO_CIDX_MPD_SUBSTANCE_NAME_MISSPELLING', 'BEGIN');
        product_management_bulk.do_cidx_mpd_substance_name_misspelling;
        log_debug('DO_CIDX_MPD_SUBSTANCE_NAME_MISSPELLING', 'END');
    end do_cidx_mpd_substance_name_misspelling;

end cross_schema;
/

