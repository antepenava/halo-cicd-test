-- liquibase formatted sql
-- changeset HALODB:1764246609813 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\data_cleaning_bulk.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/data_cleaning_bulk.sql:null:d276a9316e9c13dd4786db58db5733d807e1d4cf:create

create or replace package body halodb.data_cleaning_bulk is
/******************************************************************************
   NAME:       DATA_CLEANING_BULK
   PURPOSE:    Clean data in HALO
   AUTHOR:     David Lomax
   
   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.51       2023/11/15  lomaxd     13. Fixed constants to align with new MPD_PI_SP.
   1.5        2023/10/27  lomaxd     12. Added Smart Logic to Substance Group creation; to set Base Substance Code and Substance Group Name if not explicitly provided.
   1.46       2023/10/13  lomaxd     11. HLP-6634: Clear invalid parent links from GPM up to a parent MP - fixed MASTER_ID to MASTER_PARENT_ID condition.
   1.45       2023/08/18  lomaxd     10. Added data cleaning of Substance Name Variation Types, so that top-level Substance cannot be set as Synonym (would break PI).
   1.44       2023/08/09  lomaxd     9. Added data cleaning of UoM in GOM_LV (LV_REFID=513), and linked values in MPD_MP_PP_ING for *_UNIT_ID.
   1.43       2023/07/17  lomaxd     8. Added data cleaning of PRODUCT_TYPE_ID for Devices/Combination products.
   1.42       2023/07/01  lomaxd     7. Added missing set default Owner/Term Type to MPD ST tables.
   1.41       2023/06/08  lomaxd     6. Added missing cleanup of GOM_MASTER_METADATA, and added CLEAN_GOE to make GOM_ORGENTITIES.CURRENT_REVISION consistent with GPM.CURRENT_REVISION.
   1.4        2023/06/01  lomaxd     5. Added separate DO_MEDICINES + DO_DEVICES procs.
   1.3        2023/05/20  lomaxd     4. Added RESTORE_DEVICE_MASTER_RECORDS to fix lost data.  Added clean GPM.
   1.2        2023/01/25  lomaxd     3. HLP-3190: Remove references to MPD_MP_GROUP.GROUP_NAME.
   1.1        2022/10/21  lomaxd     2. Disable triggers temporarily, logging added
   1.0        2022/10/20  lomaxd     1. Created this package
******************************************************************************/

    v_new_ts timestamp := current_timestamp;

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

   -- *************************************************** MAIN CODE ***************************************************

    procedure last_modified_date_fixes is
        v_count number;
    begin
        log_debug('LAST_MODIFIED_DATE_FIXES', 'BEGIN');

      -- ************** LAST_MODIFIED_DATEs missing **************

      -- Process Mastered tables - LAST_MODIFIED_DATE is probably recoverable from GPM
        for c_tbl in (
            select
                t.table_name
            from
                user_tables t
            where
                exists (
                    select
                        1
                    from
                        user_tab_cols c
                    where
                            t.table_name = c.table_name
                        and c.column_name = 'MASTER_ID'
                )
                and exists (
                    select
                        1
                    from
                        user_tab_cols c
                    where
                            t.table_name = c.table_name
                        and c.column_name = 'REVISION'
                )
                and exists (
                    select
                        1
                    from
                        user_tab_cols c
                    where
                            t.table_name = c.table_name
                        and c.column_name = 'LAST_MODIFIED_DATE'
                )
                and t.table_name not like '%$%'
                and t.table_name not like 'ZZ%'
                and t.table_name not like 'GOM%'
        ) loop
            log_debug('LAST_MODIFIED_DATE_FIXES', 'Setting '
                                                  || c_tbl.table_name
                                                  || '.LAST_MODIFIED_DATE where it is NULL...');
            v_count := halo_db_util.exec_no_err_commit_f(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'LAST_MODIFIED_DATE_FIXES',
                p_cmd         => 'UPDATE '
                         || c_tbl.table_name
                         || ' TGT SET TGT.LAST_MODIFIED_DATE = (SELECT NVL(GREATEST(GPM.MASTER_LASTCHANGED, GPM.MASTER_CREATETIME), CURRENT_TIMESTAMP) FROM GOM_PROCESS_MASTER GPM WHERE GPM.MASTER_ID = TGT.MASTER_ID AND GPM.REVISION = TGT.REVISION) WHERE TGT.LAST_MODIFIED_DATE IS NULL;'
            );

            commit;
            log_info('LAST_MODIFIED_DATE_FIXES',
                     'Setting '
                     || c_tbl.table_name
                     || '.LAST_MODIFIED_DATE where it is NULL...   ...fixed '
                     || to_char(v_count)
                     || ' records!');

        end loop;

      -- Process NON Mastered tables - LAST_MODIFIED_DATE set to UPDATED_DATE where populated
        for c_tbl in (
            select
                t.table_name
            from
                user_tables t
            where
                not exists (
                    select
                        1
                    from
                        user_tab_cols c
                    where
                            t.table_name = c.table_name
                        and c.column_name = 'MASTER_ID'
                )
                    and exists (
                    select
                        1
                    from
                        user_tab_cols c
                    where
                            t.table_name = c.table_name
                        and c.column_name = 'LAST_MODIFIED_DATE'
                )
                    and exists (
                    select
                        1
                    from
                        user_tab_cols c
                    where
                            t.table_name = c.table_name
                        and c.column_name = 'UPDATED_DATE'
                )
                    and t.table_name not like '%$%'
                    and t.table_name not like 'ZZ%'
                    and t.table_name not like 'GOM%'
        ) loop
            log_debug('LAST_MODIFIED_DATE_FIXES', 'Setting '
                                                  || c_tbl.table_name
                                                  || '.LAST_MODIFIED_DATE where it is NULL...');
            v_count := halo_db_util.exec_no_err_commit_f(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'LAST_MODIFIED_DATE_FIXES',
                p_cmd         => 'UPDATE '
                         || c_tbl.table_name
                         || ' TGT SET TGT.LAST_MODIFIED_DATE = TGT.UPDATED_DATE WHERE TGT.LAST_MODIFIED_DATE IS NULL AND TGT.UPDATED_DATE IS NOT NULL;'
            );

            commit;
            log_info('LAST_MODIFIED_DATE_FIXES',
                     'Setting '
                     || c_tbl.table_name
                     || '.LAST_MODIFIED_DATE where it is NULL...   ...fixed '
                     || to_char(v_count)
                     || ' records!');

        end loop;

      -- Process NON Mastered tables - LAST_MODIFIED_DATE set to CREATED_DATE where populated, fallback to CURRENT_TIMESTAMP
        for c_tbl in (
            select
                t.table_name
            from
                user_tables t
            where
                not exists (
                    select
                        1
                    from
                        user_tab_cols c
                    where
                            t.table_name = c.table_name
                        and c.column_name = 'MASTER_ID'
                )
                    and exists (
                    select
                        1
                    from
                        user_tab_cols c
                    where
                            t.table_name = c.table_name
                        and c.column_name = 'LAST_MODIFIED_DATE'
                )
                    and exists (
                    select
                        1
                    from
                        user_tab_cols c
                    where
                            t.table_name = c.table_name
                        and c.column_name = 'CREATED_DATE'
                )
                    and t.table_name not like '%$%'
                    and t.table_name not like 'ZZ%'
                    and t.table_name not like 'GOM%'
        ) loop
            log_debug('LAST_MODIFIED_DATE_FIXES', 'Setting '
                                                  || c_tbl.table_name
                                                  || '.LAST_MODIFIED_DATE where it is NULL...');
            v_count := halo_db_util.exec_no_err_commit_f(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'LAST_MODIFIED_DATE_FIXES',
                p_cmd         => 'UPDATE '
                         || c_tbl.table_name
                         || ' TGT SET TGT.LAST_MODIFIED_DATE = NVL(TGT.CREATED_DATE, CURRENT_TIMESTAMP) WHERE TGT.LAST_MODIFIED_DATE IS NULL;'
            );

            commit;
            log_info('LAST_MODIFIED_DATE_FIXES',
                     'Setting '
                     || c_tbl.table_name
                     || '.LAST_MODIFIED_DATE where it is NULL...   ...fixed '
                     || to_char(v_count)
                     || ' records!');

        end loop;

      -- Process NON Mastered tables - LAST_MODIFIED_DATE set to CURRENT_TIMESTAMP
        for c_tbl in (
            select
                t.table_name
            from
                user_tables t
            where
                not exists (
                    select
                        1
                    from
                        user_tab_cols c
                    where
                            t.table_name = c.table_name
                        and c.column_name = 'MASTER_ID'
                )
                    and exists (
                    select
                        1
                    from
                        user_tab_cols c
                    where
                            t.table_name = c.table_name
                        and c.column_name = 'LAST_MODIFIED_DATE'
                )
                    and not exists (
                    select
                        1
                    from
                        user_tab_cols c
                    where
                            t.table_name = c.table_name
                        and c.column_name = 'CREATED_DATE'
                )
                    and t.table_name not like '%$%'
                    and t.table_name not like 'ZZ%'
                    and t.table_name not like 'GOM%'
        ) loop
            log_debug('LAST_MODIFIED_DATE_FIXES', 'Setting '
                                                  || c_tbl.table_name
                                                  || '.LAST_MODIFIED_DATE where it is NULL...');
            v_count := halo_db_util.exec_no_err_commit_f(
                p_modulename  => k_module_name,
                p_packagename => k_package_name,
                p_procname    => 'LAST_MODIFIED_DATE_FIXES',
                p_cmd         => 'UPDATE '
                         || c_tbl.table_name
                         || ' TGT SET TGT.LAST_MODIFIED_DATE = CURRENT_TIMESTAMP WHERE TGT.LAST_MODIFIED_DATE IS NULL;'
            );

            commit;
            log_info('LAST_MODIFIED_DATE_FIXES',
                     'Setting '
                     || c_tbl.table_name
                     || '.LAST_MODIFIED_DATE where it is NULL...   ...fixed '
                     || to_char(v_count)
                     || ' records!');

        end loop;

        log_debug('LAST_MODIFIED_DATE_FIXES', 'END');
    end last_modified_date_fixes;

   -- *************************************************** MPD (Medicinal) ***************************************************

    procedure fix_mpd_mp_pp_ing_uom_refs is
        v_prev_max_fk number;
    begin
      -- Get Max used LV_NUMVAL1
        select
            max(lk.lv_numval1)
        into v_prev_max_fk
        from
            gom_lv lk
        where
            lk.lv_refid = 15;

      -- ************ 1st, back up FKs as text in UNIT from UNIT_ID FK Refs if there is no text (avoid loss) ************
        halo_db_util.disable_tbl_triggers('MPD_MP_PP_ING');

      -- Use LV_CHARVAL1

        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_numer_unit = (
                select
                    lk.lv_charval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_numval1 = tgt.low_amount_numer_unit_id
                    and lk.lv_charval1 is not null
            )
        where
            tgt.low_amount_numer_unit_id is not null
            and tgt.low_amount_numer_unit is null;

        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_denom_unit = (
                select
                    lk.lv_charval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_numval1 = tgt.low_amount_denom_unit_id
                    and lk.lv_charval1 is not null
            )
        where
            tgt.low_amount_denom_unit_id is not null
            and tgt.low_amount_denom_unit is null;

        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_numer_unit = (
                select
                    lk.lv_charval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_numval1 = tgt.high_amount_numer_unit_id
                    and lk.lv_charval1 is not null
            )
        where
            tgt.high_amount_numer_unit_id is not null
            and tgt.high_amount_numer_unit is null;

        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_denom_unit = (
                select
                    lk.lv_charval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_numval1 = tgt.high_amount_denom_unit_id
                    and lk.lv_charval1 is not null
            )
        where
            tgt.high_amount_denom_unit_id is not null
            and tgt.high_amount_denom_unit is null;

      -- Use LV_CHARVAL2 (cater for NULL values, and dups)
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_numer_unit = (
                select
                    lk.lv_charval2
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_numval1 = tgt.low_amount_numer_unit_id
                    and lk.lv_charval2 is not null
            )
        where
            tgt.low_amount_numer_unit_id is not null
            and tgt.low_amount_numer_unit is null;

        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_denom_unit = (
                select
                    lk.lv_charval2
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_numval1 = tgt.low_amount_denom_unit_id
                    and lk.lv_charval2 is not null
            )
        where
            tgt.low_amount_denom_unit_id is not null
            and tgt.low_amount_denom_unit is null;

        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_numer_unit = (
                select
                    lk.lv_charval2
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_numval1 = tgt.high_amount_numer_unit_id
                    and lk.lv_charval2 is not null
            )
        where
            tgt.high_amount_numer_unit_id is not null
            and tgt.high_amount_numer_unit is null;

        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_denom_unit = (
                select
                    lk.lv_charval2
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_numval1 = tgt.high_amount_denom_unit_id
                    and lk.lv_charval2 is not null
            )
        where
            tgt.high_amount_denom_unit_id is not null
            and tgt.high_amount_denom_unit is null;

      -- Use LV_CHARVAL3 (cater for NULL values, and dups)
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_numer_unit = (
                select
                    lk.lv_charval3
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_numval1 = tgt.low_amount_numer_unit_id
                    and lk.lv_charval3 is not null
            )
        where
            tgt.low_amount_numer_unit_id is not null
            and tgt.low_amount_numer_unit is null;

        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_denom_unit = (
                select
                    lk.lv_charval3
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_numval1 = tgt.low_amount_denom_unit_id
                    and lk.lv_charval3 is not null
            )
        where
            tgt.low_amount_denom_unit_id is not null
            and tgt.low_amount_denom_unit is null;

        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_numer_unit = (
                select
                    lk.lv_charval3
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_numval1 = tgt.high_amount_numer_unit_id
                    and lk.lv_charval3 is not null
            )
        where
            tgt.high_amount_numer_unit_id is not null
            and tgt.high_amount_numer_unit is null;

        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_denom_unit = (
                select
                    lk.lv_charval3
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_numval1 = tgt.high_amount_denom_unit_id
                    and lk.lv_charval3 is not null
            )
        where
            tgt.high_amount_denom_unit_id is not null
            and tgt.high_amount_denom_unit is null;

      -- ************ 2nd, fix UoM list in GOM_LV ************
        halo_db_util.disable_tbl_triggers('GOM_LV');

      -- Allocate new numbers to all duplicates
        merge into gom_lv tgt
        using (
            select
                lk2.rowid rid,
                lk2.*
            from
                gom_lv lk2
            where
                    lk2.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                and exists (
                    select
                        1
                    from
                        gom_lv lk
                    where
                            lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                        and lk.lv_numval1 = lk2.lv_numval1
                    group by
                        lv_numval1
                    having
                        count(1) > 1
                )
        ) src on ( src.rid = tgt.rowid )
        when matched then update
        set tgt.lv_numval1 = halo.gom_lv_numval1_id.nextval,
            tgt.lv_lastchanged = v_new_ts,
            tgt.last_modified_date = v_new_ts;

        halo_db_util.enable_tbl_triggers('GOM_LV');

      -- ************ 3rd, Clear *_UNIT_ID FK Refs to GOM_LV.NUMVAL1 ************

      -- 69,516
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_numer_unit_id = null
        where
            tgt.low_amount_numer_unit_id is not null
            and tgt.low_amount_numer_unit is not null;

      -- 0
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_denom_unit_id = null
        where
            tgt.low_amount_denom_unit_id is not null
            and tgt.low_amount_denom_unit is not null;

      -- 0
        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_numer_unit_id = null
        where
            tgt.high_amount_numer_unit_id is not null
            and tgt.high_amount_numer_unit is not null;

      -- 0
        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_denom_unit_id = null
        where
            tgt.high_amount_denom_unit_id is not null
            and tgt.high_amount_denom_unit is not null;

      -- ************ 4th, Repopulate *_UNIT_ID FKs to GOM_LV.NUMVAL1

      -- Try to match with LV_CHARVAL1

      -- 82,217
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_numer_unit_id = (
                select
                    lk.lv_numval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_charval1 = tgt.low_amount_numer_unit
            )
        where
            tgt.low_amount_numer_unit is not null
            and tgt.low_amount_numer_unit_id is null;

      -- 0
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_denom_unit_id = (
                select
                    lk.lv_numval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_charval1 = tgt.low_amount_denom_unit
            )
        where
            tgt.low_amount_denom_unit is not null
            and tgt.low_amount_denom_unit_id is null;

      -- 0
        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_numer_unit_id = (
                select
                    lk.lv_numval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_charval1 = tgt.high_amount_numer_unit
            )
        where
            tgt.high_amount_numer_unit is not null
            and tgt.high_amount_numer_unit_id is null;

      -- 0
        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_denom_unit_id = (
                select
                    lk.lv_numval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_charval1 = tgt.high_amount_denom_unit
            )
        where
            tgt.high_amount_denom_unit is not null
            and tgt.high_amount_denom_unit_id is null;

      -- Try to match with LV_CHARVAL2

      -- 24,410
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_numer_unit_id = (
                select
                    lk.lv_numval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_charval2 = tgt.low_amount_numer_unit
            )
        where
            tgt.low_amount_numer_unit is not null
            and tgt.low_amount_numer_unit_id is null;

      -- 0
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_denom_unit_id = (
                select
                    lk.lv_numval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_charval2 = tgt.low_amount_denom_unit
            )
        where
            tgt.low_amount_denom_unit is not null
            and tgt.low_amount_denom_unit_id is null;

      -- 0
        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_numer_unit_id = (
                select
                    lk.lv_numval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_charval2 = tgt.high_amount_numer_unit
            )
        where
            tgt.high_amount_numer_unit is not null
            and tgt.high_amount_numer_unit_id is null;

      -- 0
        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_denom_unit_id = (
                select
                    lk.lv_numval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_charval2 = tgt.high_amount_denom_unit
            )
        where
            tgt.high_amount_denom_unit is not null
            and tgt.high_amount_denom_unit_id is null;

      -- Try to match with LV_CHARVAL3

      -- 18,245
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_numer_unit_id = (
                select
                    lk.lv_numval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_charval3 = tgt.low_amount_numer_unit
            )
        where
            tgt.low_amount_numer_unit is not null
            and tgt.low_amount_numer_unit_id is null;

      -- 0
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_denom_unit_id = (
                select
                    lk.lv_numval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_charval3 = tgt.low_amount_denom_unit
            )
        where
            tgt.low_amount_denom_unit is not null
            and tgt.low_amount_denom_unit_id is null;

      -- 0
        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_numer_unit_id = (
                select
                    lk.lv_numval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_charval3 = tgt.high_amount_numer_unit
            )
        where
            tgt.high_amount_numer_unit is not null
            and tgt.high_amount_numer_unit_id is null;

      -- 0
        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_denom_unit_id = (
                select
                    lk.lv_numval1
                from
                    gom_lv lk
                where
                        lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom
                    and lk.lv_charval3 = tgt.high_amount_denom_unit
            )
        where
            tgt.high_amount_denom_unit is not null
            and tgt.high_amount_denom_unit_id is null;

      -- Flag affected Products only as changed!
        update mpd_mp_pp_ing tgt
        set
            tgt.last_modified_date = v_new_ts
        where
            low_amount_numer_unit_id > v_prev_max_fk
            or low_amount_denom_unit_id > v_prev_max_fk
            or high_amount_numer_unit_id > v_prev_max_fk
            or high_amount_denom_unit_id > v_prev_max_fk;

        halo_db_util.enable_tbl_triggers('MPD_MP_PP_ING');
        log_debug('FIX_MPD_MP_PP_ING_UOM_REFS', 'END');
    exception
        when others then
         -- Log Error
            log_error('FIX_MPD_MP_PP_ING_UOM_REFS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end fix_mpd_mp_pp_ing_uom_refs;

    procedure mpd_data_fixes is
        v_count number;
    begin
        log_debug('MPD_DATA_FIXES', 'BEGIN');

      -- ****************** ADMIN ROUTES ******************

      -- Set Owner on orphaned Admin Routes
        log_debug('MPD_DATA_FIXES', 'Setting Owner on orphaned Admin Routes...');
        update mpd_st_admin_route tgt
        set
            tgt.owner_org_id = k_default_owner_org_id
        where
            tgt.owner_org_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Owner on orphaned Admin Routes...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Set Term Type on Admin Routes
        log_debug('MPD_DATA_FIXES', 'Setting Term Type on Admin Routes...');
        update mpd_st_admin_route tgt
        set
            tgt.term_type_id = halo.mpd_lookups.k_tt_standard_id
        where
            tgt.term_type_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Term Type on Admin Routes...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- ****************** ATCs ******************

      -- Set Owner on orphaned ATCs
        log_debug('MPD_DATA_FIXES', 'Setting Owner on orphaned ATCs...');
        update mpd_st_atc tgt
        set
            tgt.owner_org_id = k_default_owner_org_id
        where
            tgt.owner_org_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Owner on orphaned ATCs...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Set Term Type on ATCs
        log_debug('MPD_DATA_FIXES', 'Setting Term Type on ATCs...');
        update mpd_st_atc tgt
        set
            tgt.term_type_id = halo.mpd_lookups.k_tt_standard_id
        where
            tgt.term_type_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Term Type on ATCs...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- ****************** MFLs ******************

      -- Set Owner on orphaned MFLs
        log_debug('MPD_DATA_FIXES', 'Setting Owner on orphaned MFLs...');
        update mpd_st_mfl tgt
        set
            tgt.owner_org_id = k_default_owner_org_id
        where
            tgt.owner_org_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Owner on orphaned MFLs...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- ****************** PHARM FORMS ******************

      -- Set Owner on orphaned Pharm Forms
        log_debug('MPD_DATA_FIXES', 'Setting Owner on orphaned Pharm Forms...');
        update mpd_st_pharm_form tgt
        set
            tgt.owner_org_id = k_default_owner_org_id
        where
            tgt.owner_org_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Owner on orphaned Pharm Forms...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Set Term Type on Pharm Forms
        log_debug('MPD_DATA_FIXES', 'Setting Term Type on Pharm Forms...');
        update mpd_st_pharm_form tgt
        set
            tgt.term_type_id = halo.mpd_lookups.k_tt_standard_id
        where
            tgt.term_type_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Term Type on Pharm Forms...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- ****************** SOURCES ******************

      -- Set Owner on orphaned Sources
        log_debug('MPD_DATA_FIXES', 'Setting Owner on orphaned Sources...');
        update mpd_st_source tgt
        set
            tgt.owner_org_id = k_default_owner_org_id
        where
            tgt.owner_org_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Owner on orphaned Sources...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- ****************** SUBSTANCE GROUPS ******************

      -- Clean duplicate Substance to Group memberships
        log_debug('MPD_DATA_FIXES', 'Clean duplicate Substance to Group memberships...');
        delete from mpd_substance_group_substance tgt
        where
            tgt.rowid in (
                select
                    rid
                from
                    (
                        select
                            row_number()
                            over(partition by sg.base_substance_halo_code, s.mpd_substance_id
                                 order by
                                     sgs.mpd_substance_group_id
                            )         rn, sgs.rowid rid
                        from
                                 mpd_substance_group sg
                            join mpd_substance_group_substance sgs on sg.mpd_substance_group_id = sgs.mpd_substance_group_id
                            join mpd_substance                 s on sgs.mpd_substance_id = s.mpd_substance_id
                    )
                where
                    rn > 1
            );

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Clean duplicate Substance to Group memberships...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Clean empty Substance Groups
        log_debug('MPD_DATA_FIXES', 'Clean empty Substance Groups...');
        delete from mpd_substance_group tgt
        where
            tgt.mpd_substance_group_id in (
                select
                    sg.mpd_substance_group_id
                from
                    mpd_substance_group sg
                where
                    not exists (
                        select
                            1
                        from
                            mpd_substance_group_substance sgs
                        where
                            sgs.mpd_substance_group_id = sg.mpd_substance_group_id
                    )
            );

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Clean empty Substance Groups...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Set Owner on orphaned Substance Groups
        log_debug('MPD_DATA_FIXES', 'Setting Owner on orphaned Substance Groups...');
        update gom_process_master tgt
        set
            tgt.master_orgentity_id = 1
        where
                tgt.master_wf_id = halo.master.k_wf_sig_id
            and tgt.master_orgentity_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Owner on orphaned Substance Groups...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Set Base Substance, if the Group contains only one
        log_debug('MPD_DATA_FIXES', 'Set Base Substance, if the Group contains only one...');
        merge into mpd_substance_group tgt
        using (
            select
                sg.mpd_substance_group_id,
                s.halo_code as base_substance_halo_code
            from
                     mpd_substance_group sg
                join gom_process_master            gpm on sg.master_id = gpm.master_id
                                               and sg.revision = gpm.revision
                join mpd_substance_group_substance sgs on sg.mpd_substance_group_id = sgs.mpd_substance_group_id
                join mpd_substance                 s on sgs.mpd_substance_id = s.mpd_substance_id
            where
                sg.base_substance_halo_code is null
                and exists (
                    select
                        1
                    from
                        mpd_substance_group_substance sgs2
                    where
                        sgs2.mpd_substance_group_id = sg.mpd_substance_group_id
                    group by
                        sgs2.mpd_substance_group_id
                    having
                        count(1) = 1
                )
        ) src on ( src.mpd_substance_group_id = tgt.mpd_substance_group_id )
        when matched then update
        set tgt.base_substance_halo_code = src.base_substance_halo_code;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Set Base Substance, if the Group contains only one...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Set Base Substance, to the Substance of the same name as the Substance Group
        log_debug('MPD_DATA_FIXES', 'Set Base Substance, to the Substance of the same name as the Substance Group...');
        merge into mpd_substance_group tgt
        using (
            select
                sg.mpd_substance_group_id,
                s.halo_code as base_substance_halo_code
            from
                     mpd_substance_group sg
                join gom_process_master            gpm on sg.master_id = gpm.master_id
                                               and sg.revision = gpm.revision
                join mpd_substance_group_substance sgs on sg.mpd_substance_group_id = sgs.mpd_substance_group_id
                join mpd_substance                 s on ( ( upper(gpm.master_title) = upper(s.substance_preferred_name) )
                                          and ( s.replaced_date is null )
                                          and ( s.nullified_date is null ) )
            where
                gpm.master_title is not null
                and sg.base_substance_halo_code is null
        ) src on ( src.mpd_substance_group_id = tgt.mpd_substance_group_id )
        when matched then update
        set tgt.base_substance_halo_code = src.base_substance_halo_code;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Set Base Substance, to the Substance of the same name as the Substance Group...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Set Substance Group Title, if the Group contains only one Substance
        log_debug('MPD_DATA_FIXES', 'Set Substance Group Title, if the Group contains only one Substance...');
        merge into gom_process_master tgt
        using (
            select
                sg.master_id,
                sg.revision,
                s.substance_preferred_name as master_title
            from
                     mpd_substance_group sg
                join gom_process_master            gpm on sg.master_id = gpm.master_id
                                               and sg.revision = gpm.revision
                join mpd_substance_group_substance sgs on sg.mpd_substance_group_id = sgs.mpd_substance_group_id
                join mpd_substance                 s on sgs.mpd_substance_id = s.mpd_substance_id
            where
                gpm.master_title is null
                and s.substance_preferred_name is not null
                and exists (
                    select
                        1
                    from
                        mpd_substance_group_substance sgs2
                    where
                        sgs2.mpd_substance_group_id = sg.mpd_substance_group_id
                    group by
                        sgs2.mpd_substance_group_id
                    having
                        count(1) = 1
                )
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision ) )
        when matched then update
        set tgt.master_title = src.master_title;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Set Substance Group Title, if the Group contains only one Substance...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Set the Base Substance to the shortest of the Substance Names (only if 1)
        log_debug('MPD_DATA_FIXES', 'Set the Base Substance to the shortest of the Substance Names (only if 1)...');
        merge into mpd_substance_group tgt
        using (
            select
                src2.mpd_substance_group_id,
                min(src2.halo_code) as base_substance_halo_code,
                count(1)
            from
                (
                    select
                        sg.mpd_substance_group_id,
                        s.halo_code,
                        rank()
                        over(partition by sg.mpd_substance_group_id
                             order by
                                 length(s.substance_preferred_name)
                        ) r
                    from
                             mpd_substance_group sg
                        join gom_process_master            gpm on sg.master_id = gpm.master_id
                                                       and sg.revision = gpm.revision --AND GPM.CURRENT_REVISION = 1
                        join mpd_substance_group_substance sgs on sg.mpd_substance_group_id = sgs.mpd_substance_group_id
                        join mpd_substance                 s on sgs.mpd_substance_id = s.mpd_substance_id
                    where
                        gpm.master_title is null
                        and sg.base_substance_halo_code is null
                ) src2
            where
                src2.r = 1
            group by
                src2.mpd_substance_group_id
            having
                count(1) = 1
        ) src on ( src.mpd_substance_group_id = tgt.mpd_substance_group_id )
        when matched then update
        set tgt.base_substance_halo_code = src.base_substance_halo_code;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Set the Base Substance to the shortest of the Substance Names (only if 1)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Set the Substance Group Title to the Base Substance Preferred Name
        log_debug('MPD_DATA_FIXES', 'Set the Substance Group Title to the Base Substance Preferred Name...');
        merge into gom_process_master tgt
        using (
            select
                sg.master_id,
                sg.revision,
                s.substance_preferred_name as master_title
            from
                     mpd_substance_group sg
                join gom_process_master gpm on sg.master_id = gpm.master_id
                                               and sg.revision = gpm.revision
                join mpd_substance      s on sg.base_substance_halo_code = s.halo_code
                                        and s.replaced_date is null
            where
                gpm.master_title is null
                and s.substance_preferred_name is not null
                and sg.base_substance_halo_code is not null
        ) src on ( ( src.master_id = tgt.master_id )
                   and ( src.revision = tgt.revision ) )
        when matched then update
        set tgt.master_title = src.master_title;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Set the Substance Group Title to the Base Substance Preferred Name...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- ****************** SUBSTANCES ******************

      -- Set Owner on orphaned Substances
        log_debug('MPD_DATA_FIXES', 'Setting Owner on orphaned Substances...');
        update mpd_substance tgt
        set
            tgt.owner_org_id = k_default_owner_org_id
        where
            tgt.owner_org_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Owner on orphaned Substances...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Set Term Type on Substances
        log_debug('MPD_DATA_FIXES', 'Setting Term Type on Substances...');
        update mpd_substance tgt
        set
            tgt.term_type_id = halo.mpd_lookups.k_tt_standard_id
        where
            tgt.term_type_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Term Type on Substances...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Copy Substance Preferred Name
        log_debug('MPD_DATA_FIXES', 'Copying Substance Preferred Name...');
        merge into mpd_substance tgt
        using (
            select
                s.mpd_substance_id,
                sn.substance_name,
                row_number()
                over(partition by s.mpd_substance_id
                     order by
                         sn.substance_name_type_id,
                         case nvl(sn.language_code, 'NULL')
                                 when 'EN'   then
                                     1
                                 when 'NULL' then
                                     2
                                 else
                                     3
                         end,
                         nvl(sn.deprecated_flag, 0)
                ) rn
            from
                     mpd_substance s
                join mpd_substance_name sn on s.mpd_substance_id = sn.mpd_substance_id
        ) src on ( ( src.mpd_substance_id = tgt.mpd_substance_id )
                   and ( src.rn = 1 ) )
        when matched then update
        set tgt.substance_preferred_name = trim(src.substance_name)
        where
            tgt.substance_preferred_name is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Copying Substance Preferred Name...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Delete Substance Preferred Name from child Name table
        log_debug('MPD_DATA_FIXES', 'Deleting redundant Substance Preferred Names from MPD_SUBSTANCE_NAME...');
        delete mpd_substance_name tgt
        where
                tgt.substance_name_type_id = 1
            and nvl(tgt.language_code, 'EN') = 'EN'
            and exists (
                select
                    1
                from
                    mpd_substance s
                where
                        s.mpd_substance_id = tgt.mpd_substance_id
                    and s.substance_preferred_name = tgt.substance_name
            );

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Deleting redundant Substance Preferred Names from MPD_SUBSTANCE_NAME...   ...deleted '
                 || to_char(v_count)
                 || ' records!');

      -- Fix bad Name Variation Types on Substances - preserving Variant for Variant Synonym
        log_debug('MPD_DATA_FIXES', 'Setting Name Variation Type on Substances (#1/2)...');
        update mpd_substance tgt
        set
            tgt.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_spn_sub_var_id
        where
            tgt.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_spn_sub_var_syn_id;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Name Variation Type on Substances (#1/2)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Fix bad Name Variation Types on Substances
        log_debug('MPD_DATA_FIXES', 'Setting Name Variation Type on Substances (#2/2)...');
        update mpd_substance tgt
        set
            tgt.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_spn_sub_id
        where
            nvl(tgt.name_variation_type_id,
                halo.mpd_pi_sp.k_pi_nvt_unknown_id) not in ( halo.mpd_pi_sp.k_pi_nvt_spn_sub_id, halo.mpd_pi_sp.k_pi_nvt_spn_sub_var_id
                );

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Name Variation Type on Substances (#2/2)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Update the Product Type of the 1:1 Substances
        log_debug('MPD_DATA_FIXES', 'Copying MPD_PI_ID back to MPD_SUBSTANCE for 1:1 records...');
        merge into mpd_substance tgt
        using (
         -- Get Substances which only exist in one type of Product
            select
                s1.mpd_substance_id,
                max(mp.product_type_id) as product_type_id
            from
                     mpd_substance s1                                              -- New Substance version
                join mpd_substance      s2 on s1.halo_code = s2.halo_code               -- All versions of the Substance
                join mpd_mp_pp_ing      i on s2.mpd_substance_id = i.mpd_substance_id   -- All products using all versions
                join mpd_mp_pp          pp on i.mpd_mp_pp_id = pp.mpd_mp_pp_id
                join mpd_mp             mp on pp.mpd_mp_id = mp.mpd_mp_id
                join gom_process_master gpm on ( ( mp.master_id = gpm.master_id )
                                                 and ( mp.revision = gpm.revision )
                                                 and ( gpm.current_revision = 1 )
                                                 and ( nvl(gpm.master_deactivated, 0) = 0 ) )
            where
                    i.ingredient_role_id = halo.mpd_lookups.k_irt_active_id
                and s1.replaced_date is null
            group by
                s1.mpd_substance_id
            having
                count(distinct mp.product_type_id) = 1  -- Only exists under ONE Product Type 
        ) src on ( src.mpd_substance_id = tgt.mpd_substance_id )
        when matched then update
        set tgt.product_type_id = src.product_type_id,
            tgt.last_modified_date = v_new_ts;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Copying MPD_PI_ID back to MPD_SUBSTANCE for 1:1 records...  updated '
                 || halo_db_util.format_number(v_count)
                 || ' Substance records!');

      -- ****************** PRODUCT GROUPS ******************

      -- Set Owner on orphaned Product Groups
        log_debug('MPD_DATA_FIXES', 'Setting Owner on orphaned Product Groups...');
        update gom_process_master tgt
        set
            tgt.master_orgentity_id = 1
        where
                tgt.master_wf_id = halo.master.k_wf_mp_grp_id
            and tgt.master_orgentity_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Owner on orphaned Product Groups...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Clean Product Groups:  Missing NVT
        log_debug('MPD_DATA_FIXES', 'Cleaning Product Groups: missing Name Variation Type...');
        update mpd_mp_group tgt
        set
            tgt.name_variation_type_id = halo.mpd_pi_sp.k_pi_nvt_grp_pgr_id
        where
            tgt.name_variation_type_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Cleaning Product Groups: missing Name Variation Type...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Clean Product Groups:  Missing Product Type ID
        log_debug('MPD_DATA_FIXES', 'Cleaning Product Groups: missing Product Type ID...');
        update mpd_mp_group tgt
        set
            tgt.product_type_id = mpd_pi_sp_bulk.k_product_type_unknown_id
        where
            tgt.product_type_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Cleaning Product Groups: missing Product Type ID...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Set Product Type of Groups, by deriving it from the member Medicinal Products
        log_debug('MPD_DATA_FIXES', 'Cleaning Product Groups: deriving Product Type ID...');
        merge into mpd_mp_group tgt
        using (
            select
                g.mpd_mp_group_id,
                min(mp.product_type_id) product_type_id
            from
                     mpd_mp_group g
                join gom_process_master_linked_records x on x.master_id = g.master_id
                                                            and x.revision = g.revision
                join mpd_mp                            mp on x.linked_master_id = mp.master_id
                join gom_process_master                gpm on mp.master_id = gpm.master_id
                                               and mp.revision = gpm.revision
                                               and ( nvl(gpm.current_revision, 0) = 1 )
                                               and ( nvl(gpm.master_deactivated, 0) = 0 )
            where
                mp.product_type_id <> halo.mpd_lookups.k_product_type_unknown_id   -- Because of COUNT DISTINCT
            group by
                g.mpd_mp_group_id
            having count(distinct mp.product_type_id) = 1
                   and min(mp.product_type_id) <> min(g.product_type_id)
        ) src on ( src.mpd_mp_group_id = tgt.mpd_mp_group_id )
        when matched then update
        set tgt.product_type_id = src.product_type_id;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Cleaning Product Groups: deriving Product Type ID...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- ****************** PRODUCTS ******************

      -- Set Owner on orphaned Products
        log_debug('MPD_DATA_FIXES', 'Setting Owner on orphaned Products...');
        update gom_process_master tgt
        set
            tgt.master_orgentity_id = 1
        where
                tgt.master_wf_id = halo.master.k_wf_mp_id
            and tgt.master_orgentity_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Owner on orphaned Products...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Set Owner on orphaned Products
        log_debug('MPD_DATA_FIXES', 'Setting Auth Type on Products...');
        update mpd_mp tgt
        set
            tgt.auth_type_id = halo.mpd_lookups.k_at_unknown_id
        where
            tgt.auth_type_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Setting Auth Type on Products...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Delete product versions from GPM without a record in MPD_MP
      -- ORA-04091: table GOM_PROCESS_MASTER is mutating, trigger/function may not see it
        if false then
            log_debug('MPD_DATA_FIXES', 'Deleting orphaned records from GOM_PROCESS_MASTER...');
            delete from gom_process_master gpm
            where
                gpm.master_wf_id in ( halo.master.k_wf_mp_id, halo.master.k_wf_mp_who_id )
                and gpm.master_coreprocess = halo.master.k_cp_products_id
                and not exists (
                    select
                        1
                    from
                        mpd_mp mp1
                    where
                            mp1.master_id = gpm.master_id
                        and mp1.revision = gpm.revision
                )
                and exists (
                    select
                        1
                    from
                        mpd_mp mp2
                    where
                        mp2.master_id = gpm.master_id
                );

            v_count := sql%rowcount;
            commit;
            log_info('MPD_DATA_FIXES',
                     'Deleting orphaned records from GOM_PROCESS_MASTER...   ...fixed '
                     || to_char(v_count)
                     || ' records!');
        end if;

      -- Fix the current version of products stage 1/2
        log_debug('MPD_DATA_FIXES', 'Fixing GOM_PROCESS_MASTER.CURRENT_REVISION stage 1/2...');
        update gom_process_master tgt
        set
            tgt.current_revision = 0
        where
            exists (
                select
                    1
                from
                    (
                        select
                            master_id,
                            revision,
                            current_revision,
                            row_number()
                            over(partition by master_id
                                 order by
                                     revision desc
                            ) rn
                        from
                            gom_process_master gpm
                        where
                            gpm.master_wf_id in ( halo.master.k_wf_mp_id, halo.master.k_wf_mp_who_id )
                            and gpm.master_coreprocess = halo.master.k_cp_products_id
                    ) src
                where
                        src.master_id = tgt.master_id
                    and src.rn = 1
                    and nvl(src.current_revision, 0) = 0
            )
            and tgt.current_revision = 1;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Fixing GOM_PROCESS_MASTER.CURRENT_REVISION stage 1/2...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Fix the current version of products stage 2/2
        log_debug('MPD_DATA_FIXES', 'Fixing GOM_PROCESS_MASTER.CURRENT_REVISION stage 2/2...');
        update gom_process_master tgt
        set
            tgt.current_revision = 1
        where
            exists (
                select
                    1
                from
                    (
                        select
                            master_id,
                            revision,
                            current_revision,
                            row_number()
                            over(partition by master_id
                                 order by
                                     revision desc
                            ) rn
                        from
                            gom_process_master gpm
                        where
                            gpm.master_wf_id in ( halo.master.k_wf_mp_id, halo.master.k_wf_mp_who_id )
                            and gpm.master_coreprocess = halo.master.k_cp_products_id
                    ) src
                where
                        src.master_id = tgt.master_id
                    and src.revision = tgt.revision
                    and src.rn = 1
                    and nvl(src.current_revision, 0) = 0
            );

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Fixing GOM_PROCESS_MASTER.CURRENT_REVISION stage 2/2...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Clean Products:  Missing Product Type ID
        log_debug('MPD_DATA_FIXES', 'Cleaning Products: missing Product Type ID...');
        update mpd_mp tgt
        set
            tgt.product_type_id = mpd_pi_sp_bulk.k_product_type_unknown_id
        where
            tgt.product_type_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Cleaning Products: missing Product Type ID...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Clean Products:  Wrong Product Type ID - Devices not permitted
        log_debug('MPD_DATA_FIXES', 'Cleaning Products: Changing Product Type ID for Devices as MPs...');
        update mpd_mp tgt
        set
            tgt.product_type_id = mpd_pi_sp_bulk.k_product_type_unknown_id
        where
            tgt.product_type_id = mpd_pi_sp_bulk.k_product_type_device_id;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Cleaning Products: Changing Product Type ID for Devices as MPs...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Change Medicines to Combinations
        log_debug('MPD_DATA_FIXES', 'Cleaning Devices: change Product Type ID to Combined Device + Medicine for Products in both MPD_DEVICE + MPD_MP...'
        );
        update mpd_mp tgt
        set
            tgt.product_type_id = mpd_pi_sp_bulk.k_product_type_med_with_device_id
        where
            nvl(tgt.product_type_id, mpd_pi_sp_bulk.k_product_type_unknown_id) in ( mpd_pi_sp_bulk.k_product_type_unknown_id, mpd_pi_sp_bulk.k_product_type_medicine_id
            , mpd_pi_sp_bulk.k_product_type_device_id )
            and exists (
                select
                    1
                from
                    mpd_device d
                where
                        d.master_id = tgt.master_id
                    and d.revision = tgt.revision
            );

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Cleaning Devices: change Product Type ID to Combined Device + Medicine for Products in both MPD_DEVICE + MPD_MP...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Clean Products:  Missing Auth Type ID
        log_debug('MPD_DATA_FIXES', 'Cleaning Products: missing Auth Type ID...');
        update mpd_mp tgt
        set
            tgt.auth_type_id = mpd_pi_sp_bulk.k_at_authorised_id
        where
            tgt.auth_type_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Cleaning Products: missing Auth Type ID...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Add missing Strength to Products
        log_debug('MPD_DATA_FIXES', 'Fixing missing Strength info (using LOW_AMOUNT_NUMER_UNIT_ID)...');
        merge into mpd_mp tgt
        using (
            select /*+ ORDERED FULL(MP) FULL(I) */
                mp.mpd_mp_id,
                to_char(i.low_amount_numer_value)
                || lk.lv_charval1 strength_part
            from
                     mpd_mp mp
                join mpd_mp_pp     pp on mp.mpd_mp_id = pp.mpd_mp_id
                join mpd_mp_pp_ing i on pp.mpd_mp_pp_id = i.mpd_mp_pp_id
                join gom_lv        lk on ( ( lk.lv_refid = halo.mpd_lookups.k_gom_lv_ref_id_uom )
                                    and ( lk.lv_numval1 = i.low_amount_numer_unit_id ) ) -- k_GOM_LV_REF_ID_UOM=HALO.MPD_LOOKUPS.k_GOM_LV_REF_ID_UOM
            where
                    i.ingredient_role_id = 1
                and i.low_amount_numer_value > 0
                and i.low_amount_numer_unit_id is not null  -- Use coded UoM
                and i.low_amount_denom_value is null
                and i.high_amount_numer_value is null
                and i.high_amount_denom_value is null
                and trim(mp.strength_part) is null
                and exists (
            -- Only for Products with 1 Active Ingredient
                    select /*+ ORDERED */
                        1
                    from
                             mpd_mp mp2
                        join mpd_mp_pp     pp2 on mp2.mpd_mp_id = pp2.mpd_mp_id
                        join mpd_mp_pp_ing i2 on pp2.mpd_mp_pp_id = i2.mpd_mp_pp_id
                    where
                            mp2.mpd_mp_id = mp.mpd_mp_id
                        and i2.ingredient_role_id = 1
                    group by
                        mp2.mpd_mp_id
                    having
                        count(1) = 1
                )
        ) src on ( src.mpd_mp_id = tgt.mpd_mp_id )
        when matched then update
        set tgt.strength_part = src.strength_part
        where
            trim(tgt.strength_part) is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Fixing missing Strength info (using LOW_AMOUNT_NUMER_UNIT_ID)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Add missing Strength to Products
        log_debug('MPD_DATA_FIXES', 'Fixing missing Strength info (using LOW_AMOUNT_NUMER_UNIT text)...');
        merge into mpd_mp tgt
        using (
            select /*+ ORDERED FULL(MP) FULL(I) */
                mp.mpd_mp_id,
                to_char(i.low_amount_numer_value)
                || trim(i.low_amount_numer_unit) strength_part
            from
                     mpd_mp mp
                join mpd_mp_pp     pp on mp.mpd_mp_id = pp.mpd_mp_id
                join mpd_mp_pp_ing i on pp.mpd_mp_pp_id = i.mpd_mp_pp_id
            where
                    i.ingredient_role_id = 1
                and i.low_amount_numer_value > 0
                and i.low_amount_numer_unit_id is null  -- Coded UoM is unavailable
                and i.low_amount_numer_unit is not null  -- Use text UoM
                and i.low_amount_denom_value is null
                and i.high_amount_numer_value is null
                and i.high_amount_denom_value is null
                and trim(mp.strength_part) is null
                and exists (
         -- Only for Products with 1 Active Ingredient
                    select /*+ ORDERED */
                        1
                    from
                             mpd_mp mp2
                        join mpd_mp_pp     pp2 on mp2.mpd_mp_id = pp2.mpd_mp_id
                        join mpd_mp_pp_ing i2 on pp2.mpd_mp_pp_id = i2.mpd_mp_pp_id
                    where
                            mp2.mpd_mp_id = mp.mpd_mp_id
                        and i2.ingredient_role_id = 1
                    group by
                        mp2.mpd_mp_id
                    having
                        count(1) = 1
                )
        ) src on ( src.mpd_mp_id = tgt.mpd_mp_id )
        when matched then update
        set tgt.strength_part = src.strength_part
        where
            trim(tgt.strength_part) is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Fixing missing Strength info (using LOW_AMOUNT_NUMER_UNIT text)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- MPD_MP_PP_ING
        log_debug('MPD_DATA_FIXES', 'Trimming PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text)...');
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_numer_unit = trim(regexp_replace(low_amount_numer_unit, '\s+', ' '))
        where
            tgt.low_amount_numer_unit <> trim(regexp_replace(low_amount_numer_unit, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming PP Ingredient strength info (using LOW_AMOUNT_DENOM_UNIT text)...');
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_denom_unit = trim(regexp_replace(low_amount_denom_unit, '\s+', ' '))
        where
            tgt.low_amount_denom_unit <> trim(regexp_replace(low_amount_denom_unit, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming PP Ingredient strength info (using LOW_AMOUNT_DENOM_UNIT text)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming PP Ingredient strength info (using HIGH_AMOUNT_NUMER_UNIT text)...');
        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_numer_unit = trim(regexp_replace(high_amount_numer_unit, '\s+', ' '))
        where
            tgt.high_amount_numer_unit <> trim(regexp_replace(high_amount_numer_unit, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming PP Ingredient strength info (using HIGH_AMOUNT_NUMER_UNIT text)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming PP Ingredient strength info (using HIGH_AMOUNT_DENOM_UNIT text)...');
        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_denom_unit = trim(regexp_replace(high_amount_denom_unit, '\s+', ' '))
        where
            tgt.high_amount_denom_unit <> trim(regexp_replace(high_amount_denom_unit, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming PP Ingredient strength info (using HIGH_AMOUNT_DENOM_UNIT text)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- Fix dups in LK_GOM_LV, and fix FK References in MPD_MP_PP_ING.
        fix_mpd_mp_pp_ing_uom_refs;

      -- MPD_MP_PP_ING
        log_debug('MPD_DATA_FIXES', 'Fix missing Ingredient role (using INGREDIENT_ROLE_ID)...');
        update mpd_mp_pp_ing tgt
        set
            tgt.ingredient_role_id = 1
        where
            nvl(tgt.ingredient_role_id, 0) = 0;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Fix missing Ingredient role (using INGREDIENT_ROLE_ID)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- MPD_MP_PP
        log_debug('MPD_DATA_FIXES', 'Trimming PP Unit of Presentation...');
        update mpd_mp_pp tgt
        set
            tgt.unit_of_presentation = trim(regexp_replace(unit_of_presentation, '\s+', ' '))
        where
            tgt.unit_of_presentation <> trim(regexp_replace(unit_of_presentation, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming PP Unit of Presentation...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming PP Scientific Name...');
        update mpd_mp_pp tgt
        set
            tgt.scientific_name = trim(regexp_replace(scientific_name, '\s+', ' '))
        where
            tgt.scientific_name <> trim(regexp_replace(scientific_name, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming PP Scientific Name...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- MPD_MP
        log_debug('MPD_DATA_FIXES', 'Trimming MP INVENTED_NAME_PART...');
        update mpd_mp tgt
        set
            tgt.invented_name_part = trim(regexp_replace(invented_name_part, '\s+', ' '))
        where
            tgt.invented_name_part <> trim(regexp_replace(invented_name_part, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP INVENTED_NAME_PART...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP SCIENTIFIC_NAME_PART...');
        update mpd_mp tgt
        set
            tgt.scientific_name_part = trim(regexp_replace(scientific_name_part, '\s+', ' '))
        where
            tgt.scientific_name_part <> trim(regexp_replace(scientific_name_part, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP SCIENTIFIC_NAME_PART...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP STRENGTH_PART...');
        update mpd_mp tgt
        set
            tgt.strength_part = trim(regexp_replace(strength_part, '\s+', ' '))
        where
            tgt.strength_part <> trim(regexp_replace(strength_part, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP STRENGTH_PART...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP PHARM_FORM_PART...');
        update mpd_mp tgt
        set
            tgt.pharm_form_part = trim(regexp_replace(pharm_form_part, '\s+', ' '))
        where
            tgt.pharm_form_part <> trim(regexp_replace(pharm_form_part, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP PHARM_FORM_PART...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP FORMULATION_PART...');
        update mpd_mp tgt
        set
            tgt.formulation_part = trim(regexp_replace(formulation_part, '\s+', ' '))
        where
            tgt.formulation_part <> trim(regexp_replace(formulation_part, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP FORMULATION_PART...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP INTENDED_USE_PART...');
        update mpd_mp tgt
        set
            tgt.intended_use_part = trim(regexp_replace(intended_use_part, '\s+', ' '))
        where
            tgt.intended_use_part <> trim(regexp_replace(intended_use_part, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP INTENDED_USE_PART...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP TARGET_POP_PART...');
        update mpd_mp tgt
        set
            tgt.target_pop_part = trim(regexp_replace(target_pop_part, '\s+', ' '))
        where
            tgt.target_pop_part <> trim(regexp_replace(target_pop_part, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP TARGET_POP_PART...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP CONTAINER_PACK_PART...');
        update mpd_mp tgt
        set
            tgt.container_pack_part = trim(regexp_replace(container_pack_part, '\s+', ' '))
        where
            tgt.container_pack_part <> trim(regexp_replace(container_pack_part, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP CONTAINER_PACK_PART...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP DEVICE_PART...');
        update mpd_mp tgt
        set
            tgt.device_part = trim(regexp_replace(device_part, '\s+', ' '))
        where
            tgt.device_part <> trim(regexp_replace(device_part, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP DEVICE_PART...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP TRADEMARK_NAME_PART...');
        update mpd_mp tgt
        set
            tgt.trademark_name_part = trim(regexp_replace(trademark_name_part, '\s+', ' '))
        where
            tgt.trademark_name_part <> trim(regexp_replace(trademark_name_part, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP TRADEMARK_NAME_PART...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP TIME_PERIOD_PART...');
        update mpd_mp tgt
        set
            tgt.time_period_part = trim(regexp_replace(time_period_part, '\s+', ' '))
        where
            tgt.time_period_part <> trim(regexp_replace(time_period_part, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP TIME_PERIOD_PART...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP FLAVOUR_PART...');
        update mpd_mp tgt
        set
            tgt.flavour_part = trim(regexp_replace(flavour_part, '\s+', ' '))
        where
            tgt.flavour_part <> trim(regexp_replace(flavour_part, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP FLAVOUR_PART...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP DELIMITER_PART...');
        update mpd_mp tgt
        set
            tgt.delimiter_part = trim(regexp_replace(delimiter_part, '\s+', ' '))
        where
            tgt.delimiter_part <> trim(regexp_replace(delimiter_part, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP DELIMITER_PART...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP PRODUCT_COMPANY_NAME...');
        update mpd_mp tgt
        set
            tgt.product_company_name = trim(regexp_replace(product_company_name, '\s+', ' '))
        where
            tgt.product_company_name <> trim(regexp_replace(product_company_name, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP PRODUCT_COMPANY_NAME...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP PRODUCT_OTHER_NAME...');
        update mpd_mp tgt
        set
            tgt.product_other_name = trim(regexp_replace(product_other_name, '\s+', ' '))
        where
            tgt.product_other_name <> trim(regexp_replace(product_other_name, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP PRODUCT_OTHER_NAME...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP PRODUCT_SHORT_NAME...');
        update mpd_mp tgt
        set
            tgt.product_short_name = trim(regexp_replace(product_short_name, '\s+', ' '))
        where
            tgt.product_short_name <> trim(regexp_replace(product_short_name, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP PRODUCT_SHORT_NAME...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP PRODUCT_GENERIC_NAME...');
        update mpd_mp tgt
        set
            tgt.product_generic_name = trim(regexp_replace(product_generic_name, '\s+', ' '))
        where
            tgt.product_generic_name <> trim(regexp_replace(product_generic_name, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP PRODUCT_GENERIC_NAME...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Trimming MP PRODUCT_CODE...');
        update mpd_mp tgt
        set
            tgt.product_code = trim(regexp_replace(product_code, '\s+', ' '))
        where
            tgt.product_code <> trim(regexp_replace(product_code, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Trimming MP PRODUCT_CODE...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- 1st pass
        log_debug('MPD_DATA_FIXES', 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 1st pass)...');
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_numer_unit_id = (
                select
                    lv_numval1
                from
                    gom_lv g
                where
                        g.lv_charval1 = tgt.low_amount_numer_unit
                    and g.lv_refid = mpd_pi_sp_bulk.k_gom_lv_ref_id_uom
            )
        where
            tgt.low_amount_numer_unit is not null
            and tgt.low_amount_numer_unit_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 1st pass)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 1st pass)...');
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_denom_unit_id = (
                select
                    lv_numval1
                from
                    gom_lv g
                where
                        g.lv_charval1 = tgt.low_amount_denom_unit
                    and g.lv_refid = mpd_pi_sp_bulk.k_gom_lv_ref_id_uom
            )
        where
            tgt.low_amount_denom_unit is not null
            and tgt.low_amount_denom_unit_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 1st pass)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 1st pass)...');
        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_numer_unit_id = (
                select
                    lv_numval1
                from
                    gom_lv g
                where
                        g.lv_charval1 = tgt.high_amount_numer_unit
                    and g.lv_refid = mpd_pi_sp_bulk.k_gom_lv_ref_id_uom
            )
        where
            tgt.high_amount_numer_unit is not null
            and tgt.high_amount_numer_unit_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 1st pass)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 1st pass)...');
        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_denom_unit_id = (
                select
                    lv_numval1
                from
                    gom_lv g
                where
                        g.lv_charval1 = tgt.high_amount_denom_unit
                    and g.lv_refid = mpd_pi_sp_bulk.k_gom_lv_ref_id_uom
            )
        where
            tgt.high_amount_numer_unit is not null
            and tgt.high_amount_numer_unit_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 1st pass)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');

      -- 2nd pass
        log_debug('MPD_DATA_FIXES', 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 2nd pass)...');
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_numer_unit_id = (
                select
                    lv_numval1
                from
                    gom_lv g
                where
                        g.lv_charval2 = upper(tgt.low_amount_numer_unit)
                    and g.lv_refid = mpd_pi_sp_bulk.k_gom_lv_ref_id_uom
            )
        where
            tgt.low_amount_numer_unit is not null
            and tgt.low_amount_numer_unit_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 2nd pass)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 2nd pass)...');
        update mpd_mp_pp_ing tgt
        set
            tgt.low_amount_denom_unit_id = (
                select
                    lv_numval1
                from
                    gom_lv g
                where
                        g.lv_charval2 = upper(tgt.low_amount_denom_unit)
                    and g.lv_refid = mpd_pi_sp_bulk.k_gom_lv_ref_id_uom
            )
        where
            tgt.low_amount_denom_unit is not null
            and tgt.low_amount_denom_unit_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 2nd pass)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 2nd pass)...');
        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_numer_unit_id = (
                select
                    lv_numval1
                from
                    gom_lv g
                where
                        g.lv_charval2 = upper(tgt.high_amount_numer_unit)
                    and g.lv_refid = mpd_pi_sp_bulk.k_gom_lv_ref_id_uom
            )
        where
            tgt.high_amount_numer_unit is not null
            and tgt.high_amount_numer_unit_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 2nd pass)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 2nd pass)...');
        update mpd_mp_pp_ing tgt
        set
            tgt.high_amount_denom_unit_id = (
                select
                    lv_numval1
                from
                    gom_lv g
                where
                        g.lv_charval2 = upper(tgt.high_amount_denom_unit)
                    and g.lv_refid = mpd_pi_sp_bulk.k_gom_lv_ref_id_uom
            )
        where
            tgt.high_amount_numer_unit is not null
            and tgt.high_amount_numer_unit_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DATA_FIXES',
                 'Coding PP Ingredient strength info (using LOW_AMOUNT_NUMER_UNIT text, 2nd pass)...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DATA_FIXES', 'END');
    exception
        when others then
         -- Log Error
            log_error('MPD_DATA_FIXES',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end mpd_data_fixes;

   -- *************************************************** MPD (Device) ***************************************************

    procedure mpd_device_data_fixes is
        v_count number;
    begin
      -- MPD_DEVICE

      --TRIM(REGEXP_REPLACE(PRODUCT_NAME_VARIATION, '\s+', ' '))

      -- Clean Products:  Missing Product Type ID
        log_debug('MPD_DEVICE_DATA_FIXES', 'Cleaning Products: missing Product Type ID...');
        update mpd_mp tgt
        set
            tgt.product_type_id = mpd_pi_sp_bulk.k_product_type_unknown_id
        where
            tgt.product_type_id is null;

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DEVICE_DATA_FIXES',
                 'Cleaning Products: missing Product Type ID...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
      
      -- Clean Products:  Missing Product Type ID
        log_debug('MPD_DEVICE_DATA_FIXES', 'Cleaning Devices: missing Product Type ID...');
        update mpd_device tgt
        set
            tgt.product_type_id = mpd_pi_sp_bulk.k_product_type_device_id
        where
            nvl(tgt.product_type_id, mpd_pi_sp_bulk.k_product_type_unknown_id) < mpd_pi_sp_bulk.k_product_type_device_id;  -- Anything except Device/Combination would be wrong
        v_count := sql%rowcount;
        commit;
        log_info('MPD_DEVICE_DATA_FIXES',
                 'Cleaning Devices: missing Product Type ID...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DEVICE_DATA_FIXES', 'Cleaning Devices: change Product Type ID to Combined Device + Medicine for Products in both MPD_DEVICE + MPD_MP...'
        );
        update mpd_device tgt
        set
            tgt.product_type_id = mpd_pi_sp_bulk.k_product_type_med_with_device_id
        where
                nvl(tgt.product_type_id, mpd_pi_sp_bulk.k_product_type_unknown_id) <> mpd_pi_sp_bulk.k_product_type_med_with_device_id
            and exists (
                select
                    1
                from
                    mpd_mp mp
                where
                        mp.master_id = tgt.master_id
                    and mp.revision = tgt.revision
            );

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DEVICE_DATA_FIXES',
                 'Cleaning Devices: change Product Type ID to Combined Device + Medicine for Products in both MPD_DEVICE + MPD_MP...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DEVICE_DATA_FIXES', 'Trimming MP MODEL_NUM...');
        update mpd_device tgt
        set
            tgt.model_num = trim(regexp_replace(model_num, '\s+', ' '))
        where
            tgt.model_num <> trim(regexp_replace(model_num, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DEVICE_DATA_FIXES',
                 'Trimming MP MODEL_NUM...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DEVICE_DATA_FIXES', 'Trimming MP DEVICE_TYPE_DESC...');
        update mpd_device tgt
        set
            tgt.device_type_desc = trim(regexp_replace(device_type_desc, '\s+', ' '))
        where
            tgt.device_type_desc <> trim(regexp_replace(device_type_desc, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DEVICE_DATA_FIXES',
                 'Trimming MP DEVICE_TYPE_DESC...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DEVICE_DATA_FIXES', 'Trimming MP DEVICE_SUB_TYPE_DESC...');
        update mpd_device tgt
        set
            tgt.device_sub_type_desc = trim(regexp_replace(device_sub_type_desc, '\s+', ' '))
        where
            tgt.device_sub_type_desc <> trim(regexp_replace(device_sub_type_desc, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DEVICE_DATA_FIXES',
                 'Trimming MP DEVICE_SUB_TYPE_DESC...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DEVICE_DATA_FIXES', 'Trimming MP TRADEMARK_NAME...');
        update mpd_device tgt
        set
            tgt.trademark_name = trim(regexp_replace(trademark_name, '\s+', ' '))
        where
            tgt.trademark_name <> trim(regexp_replace(trademark_name, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DEVICE_DATA_FIXES',
                 'Trimming MP TRADEMARK_NAME...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DEVICE_DATA_FIXES', 'Trimming MP DEVICE_IDENTIFIER...');
        update mpd_device tgt
        set
            tgt.device_identifier = trim(regexp_replace(device_identifier, '\s+', ' '))
        where
            tgt.device_identifier <> trim(regexp_replace(device_identifier, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DEVICE_DATA_FIXES',
                 'Trimming MP DEVICE_IDENTIFIER...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DEVICE_DATA_FIXES', 'Trimming MP UDI...');
        update mpd_device tgt
        set
            tgt.udi = trim(regexp_replace(udi, '\s+', ' '))
        where
            tgt.udi <> trim(regexp_replace(udi, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DEVICE_DATA_FIXES',
                 'Trimming MP UDI...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DEVICE_DATA_FIXES', 'Trimming MP DEVICE_TYPE_CODE...');
        update mpd_device tgt
        set
            tgt.device_type_code = trim(regexp_replace(device_type_code, '\s+', ' '))
        where
            tgt.device_type_code <> trim(regexp_replace(device_type_code, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DEVICE_DATA_FIXES',
                 'Trimming MP DEVICE_TYPE_CODE...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DEVICE_DATA_FIXES', 'Trimming MP DEVICE_SUB_TYPE_CODE...');
        update mpd_device tgt
        set
            tgt.device_sub_type_code = trim(regexp_replace(device_sub_type_code, '\s+', ' '))
        where
            tgt.device_sub_type_code <> trim(regexp_replace(device_sub_type_code, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DEVICE_DATA_FIXES',
                 'Trimming MP DEVICE_SUB_TYPE_CODE...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DEVICE_DATA_FIXES', 'Trimming MP LISTING_NUM...');
        update mpd_device tgt
        set
            tgt.listing_num = trim(regexp_replace(listing_num, '\s+', ' '))
        where
            tgt.listing_num <> trim(regexp_replace(listing_num, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DEVICE_DATA_FIXES',
                 'Trimming MP LISTING_NUM...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
        log_debug('MPD_DEVICE_DATA_FIXES', 'Trimming MP AVAILABILITY...');
        update mpd_device tgt
        set
            tgt.availability = trim(regexp_replace(availability, '\s+', ' '))
        where
            tgt.availability <> trim(regexp_replace(availability, '\s+', ' '));

        v_count := sql%rowcount;
        commit;
        log_info('MPD_DEVICE_DATA_FIXES',
                 'Trimming MP AVAILABILITY...   ...fixed '
                 || to_char(v_count)
                 || ' records!');
    end mpd_device_data_fixes;

   -- *************************************************** MIR ***************************************************

    procedure clean_mir_reporter_details is
    begin
        log_debug('CLEAN_MIR_REPORTER_DETAILS', 'BEGIN');

      -- Disable Triggers
        halo_db_util.disable_tbl_triggers(
            p_table        => 'MIR_CONTACT_INFO_REPORTER',
            p_raise_errors => false
        );
        halo_db_util.disable_tbl_triggers(
            p_table        => 'MIR_INITIAL_REPORTER_INFO',
            p_raise_errors => false
        );
        halo_db_util.disable_tbl_triggers(
            p_table        => 'MIR_REPORTER_DETAILS',
            p_raise_errors => false
        );

      -- Remove references to empty Reporter Details record, from Contact Info Reporter (Auth Rep)
        update mir_contact_info_reporter tgt
        set
            tgt.mir_contact_info_auth_rep_details_id = null
        where
            tgt.mir_contact_info_auth_rep_details_id in (
                select
                    mir_reporter_details_id
                from
                    mir_reporter_details
                where
                    org_name is null
                    and single_reg_num is null
                    and contact_first_name is null
                    and contact_last_name is null
                    and address is null
                    and street is null
                    and street_num is null
                    and city is null
                    and country is null
                    and po_box is null
                    and postcode is null
                    and phone is null
                    and fax is null
                    and email_address is null
                    and map_org_entities_id is null
                    and parent_org_name is null
                    and phone_extension is null
                    and alt_phone is null
                    and alt_email is null
                    and alt_phone_extension is null
                    and alt_contact_first_name is null
                    and alt_contact_last_name is null
            );

        commit;

      -- Remove references to empty Reporter Details record, from Contact Info Reporter (Mfr)
        update mir_contact_info_reporter tgt
        set
            tgt.mir_contact_info_mfr_rep_details_id = null
        where
            tgt.mir_contact_info_mfr_rep_details_id in (
                select
                    mir_reporter_details_id
                from
                    mir_reporter_details
                where
                    org_name is null
                    and single_reg_num is null
                    and contact_first_name is null
                    and contact_last_name is null
                    and address is null
                    and street is null
                    and street_num is null
                    and city is null
                    and country is null
                    and po_box is null
                    and postcode is null
                    and phone is null
                    and fax is null
                    and email_address is null
                    and map_org_entities_id is null
                    and parent_org_name is null
                    and phone_extension is null
                    and alt_phone is null
                    and alt_email is null
                    and alt_phone_extension is null
                    and alt_contact_first_name is null
                    and alt_contact_last_name is null
            );

        commit;

      -- Remove references to empty Reporter Details record, from Contact Info Reporter (Other Rep)
        update mir_contact_info_reporter tgt
        set
            tgt.mir_contact_info_other_rep_details_id = null
        where
            tgt.mir_contact_info_other_rep_details_id in (
                select
                    mir_reporter_details_id
                from
                    mir_reporter_details
                where
                    org_name is null
                    and single_reg_num is null
                    and contact_first_name is null
                    and contact_last_name is null
                    and address is null
                    and street is null
                    and street_num is null
                    and city is null
                    and country is null
                    and po_box is null
                    and postcode is null
                    and phone is null
                    and fax is null
                    and email_address is null
                    and map_org_entities_id is null
                    and parent_org_name is null
                    and phone_extension is null
                    and alt_phone is null
                    and alt_email is null
                    and alt_phone_extension is null
                    and alt_contact_first_name is null
                    and alt_contact_last_name is null
            );

        commit;

      -- Remove invalid references to non-existent Reporter Details record, from Contact Info Reporter (Auth Rep)
        update mir_contact_info_reporter tgt
        set
            tgt.mir_contact_info_auth_rep_details_id = null
        where
            tgt.mir_contact_info_auth_rep_details_id is not null
            and not exists (
                select
                    1
                from
                    mir_reporter_details rd
                where
                    rd.mir_reporter_details_id = tgt.mir_contact_info_auth_rep_details_id
            );

        commit;

      -- Remove invalid references to non-existent Reporter Details record, from Contact Info Reporter (Mfr)
        update mir_contact_info_reporter tgt
        set
            tgt.mir_contact_info_mfr_rep_details_id = null
        where
            tgt.mir_contact_info_mfr_rep_details_id is not null
            and not exists (
                select
                    1
                from
                    mir_reporter_details rd
                where
                    rd.mir_reporter_details_id = tgt.mir_contact_info_mfr_rep_details_id
            );

        commit;

      -- Remove invalid references to non-existent Reporter Details record, from Contact Info Reporter (Other Rep)
        update mir_contact_info_reporter tgt
        set
            tgt.mir_contact_info_other_rep_details_id = null
        where
            tgt.mir_contact_info_other_rep_details_id is not null
            and not exists (
                select
                    1
                from
                    mir_reporter_details rd
                where
                    rd.mir_reporter_details_id = tgt.mir_contact_info_other_rep_details_id
            );

        commit;

      -- Delete unused, unreferenced Reporter Details records
        delete from mir_reporter_details tgt
        where
            not exists (
                select
                    1
                from
                    mir_contact_info_reporter cir
                where
                    cir.mir_contact_info_auth_rep_details_id = tgt.mir_reporter_details_id
            )
                and not exists (
                select
                    1
                from
                    mir_contact_info_reporter cir
                where
                    cir.mir_contact_info_mfr_rep_details_id = tgt.mir_reporter_details_id
            )
                and not exists (
                select
                    1
                from
                    mir_contact_info_reporter cir
                where
                    cir.mir_contact_info_other_rep_details_id = tgt.mir_reporter_details_id
            )
                and not exists (
                select
                    1
                from
                    mir_initial_reporter_info ir
                where
                    ir.mir_reporter_details_id = tgt.mir_reporter_details_id
            );

        commit;

      -- Enable Triggers
        halo_db_util.enable_tbl_triggers(p_table => 'MIR_CONTACT_INFO_REPORTER');
        halo_db_util.enable_tbl_triggers(p_table => 'MIR_INITIAL_REPORTER_INFO');
        halo_db_util.enable_tbl_triggers(p_table => 'MIR_REPORTER_DETAILS');
        log_debug('CLEAN_MIR_REPORTER_DETAILS', 'END');
    end clean_mir_reporter_details;

    procedure clean_mir_contact_info_reporter is
    begin
        log_debug('CLEAN_MIR_CONTACT_INFO_REPORTER', 'BEGIN');

      -- Disable Triggers
        halo_db_util.disable_tbl_triggers(
            p_table        => 'MIR_ADMIN_INFO',
            p_raise_errors => false
        );
        halo_db_util.disable_tbl_triggers(
            p_table        => 'MIR_CONTACT_INFO_REPORTER',
            p_raise_errors => false
        );

      -- Remove references to duplicate Contact Info records (Auth Rep)
        update mir_admin_info tgt
        set
            tgt.mir_contact_info_rep_ar_id = null
        where
            tgt.mir_contact_info_rep_ar_id in (
                select
                    src.mir_contact_info_reporter_id
                from
                    (
                        select
                            c.mir_contact_info_reporter_id, row_number()
                                                            over(partition by c.master_id,
                                                                              c.revision
                                                                 order by
                                                                     nvl2(mir_contact_info_auth_rep_details_id, 1, 0) + nvl2(mir_contact_info_mfr_rep_details_id
                                                                     , 1, 0) + nvl2(mir_contact_info_other_rep_details_id, 1, 0) desc
                                                                     ,
                                                                     c.status_reporter nulls last,
                                                                     c.other_reporter_type_text nulls last,
                                                                     c.mir_reporter_details_type_id
                            ) rn
                        from
                            mir_contact_info_reporter c
                        where
                            ( master_id, revision ) in (
                                select
                                    master_id, revision
                                from
                                    mir_contact_info_reporter
                                group by
                                    master_id, revision
                                having
                                    count(1) > 1
                            )
                    ) src
                where
                    src.rn > 1
            );

        commit;

      -- Remove references to duplicate Contact Info records (Mfr)
        update mir_admin_info tgt
        set
            tgt.mir_contact_info_rep_mfr_id = null
        where
            tgt.mir_contact_info_rep_mfr_id in (
                select
                    src.mir_contact_info_reporter_id
                from
                    (
                        select
                            c.mir_contact_info_reporter_id, row_number()
                                                            over(partition by c.master_id,
                                                                              c.revision
                                                                 order by
                                                                     nvl2(mir_contact_info_auth_rep_details_id, 1, 0) + nvl2(mir_contact_info_mfr_rep_details_id
                                                                     , 1, 0) + nvl2(mir_contact_info_other_rep_details_id, 1, 0) desc
                                                                     ,
                                                                     c.status_reporter nulls last,
                                                                     c.other_reporter_type_text nulls last,
                                                                     c.mir_reporter_details_type_id
                            ) rn
                        from
                            mir_contact_info_reporter c
                        where
                            ( master_id, revision ) in (
                                select
                                    master_id, revision
                                from
                                    mir_contact_info_reporter
                                group by
                                    master_id, revision
                                having
                                    count(1) > 1
                            )
                    ) src
                where
                    src.rn > 1
            );

        commit;

      -- Remove references to duplicate Contact Info records (Other)
        update mir_admin_info tgt
        set
            tgt.mir_contact_info_rep_other_id = null
        where
            tgt.mir_contact_info_rep_other_id in (
                select
                    src.mir_contact_info_reporter_id
                from
                    (
                        select
                            c.mir_contact_info_reporter_id, row_number()
                                                            over(partition by c.master_id,
                                                                              c.revision
                                                                 order by
                                                                     nvl2(mir_contact_info_auth_rep_details_id, 1, 0) + nvl2(mir_contact_info_mfr_rep_details_id
                                                                     , 1, 0) + nvl2(mir_contact_info_other_rep_details_id, 1, 0) desc
                                                                     ,
                                                                     c.status_reporter nulls last,
                                                                     c.other_reporter_type_text nulls last,
                                                                     c.mir_reporter_details_type_id
                            ) rn
                        from
                            mir_contact_info_reporter c
                        where
                            ( master_id, revision ) in (
                                select
                                    master_id, revision
                                from
                                    mir_contact_info_reporter
                                group by
                                    master_id, revision
                                having
                                    count(1) > 1
                            )
                    ) src
                where
                    src.rn > 1
            );

        commit;

      -- Delete duplicate Contact Info records
        delete from mir_contact_info_reporter tgt
        where
            tgt.rowid in (
                select
                    src.rid
                from
                    (
                        select
                            c.rowid rid, c.*, row_number()
                                              over(partition by c.master_id,
                                                                c.revision
                                                   order by
                                                       nvl2(mir_contact_info_auth_rep_details_id, 1, 0) + nvl2(mir_contact_info_mfr_rep_details_id
                                                       , 1, 0) + nvl2(mir_contact_info_other_rep_details_id, 1, 0) desc,
                                                       c.status_reporter nulls last,
                                                       c.other_reporter_type_text nulls last,
                                                       c.mir_reporter_details_type_id
                            )       rn
                        from
                            mir_contact_info_reporter c
                        where
                            ( master_id, revision ) in (
                                select
                                    master_id, revision
                                from
                                    mir_contact_info_reporter
                                group by
                                    master_id, revision
                                having
                                    count(1) > 1
                            )
                    ) src
                where
                    src.rn > 1
            );

        commit;

      -- Add the missing constraint!
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'CLEAN_MIR_REPORTER_DETAILS',
            p_cmd         => 'ALTER TABLE MIR_CONTACT_INFO_REPORTER DROP CONSTRAINT AK_MIR_CONTACT_INFO_REPORTER'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'CLEAN_MIR_REPORTER_DETAILS',
            p_cmd         => 'ALTER TABLE MIR_CONTACT_INFO_REPORTER ADD CONSTRAINT AK_MIR_CONTACT_INFO_REPORTER UNIQUE (MASTER_ID, REVISION) NOVALIDATE'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'CLEAN_MIR_REPORTER_DETAILS',
            p_cmd         => 'ALTER TABLE MIR_CONTACT_INFO_REPORTER MODIFY CONSTRAINT AK_MIR_CONTACT_INFO_REPORTER VALIDATE'
        );

      -- Reenable triggers
        halo_db_util.enable_tbl_triggers(p_table => 'MIR_ADMIN_INFO');
        halo_db_util.enable_tbl_triggers(p_table => 'MIR_CONTACT_INFO_REPORTER');
        log_debug('CLEAN_MIR_CONTACT_INFO_REPORTER', 'END');
    end clean_mir_contact_info_reporter;

    procedure clean_goe is
        v_count number;
    begin
        log_debug('CLEAN_GOE', 'BEGIN');

      -- Initialise
      --v_start_ts := CURRENT_TIMESTAMP;
        halo_db_util.set_lock_timeout(600);

      -- Make CURRENT_REVISION consistent with GOM_PROCESS_MASTER
        log_debug('CLEAN_GOE', 'Updating GOM_ORGENTITIES.CURRENT_REVISION to match GOM_PROCESS_MASTER.CURRENT_REVISION...');
        merge into gom_orgentities tgt
        using (
            select
                o.orgentities_id,
                o.revision,
                nvl(gpm.current_revision, 0) current_revision
            from
                     gom_process_master gpm
                join gom_orgentities o on gpm.master_id = o.orgentities_id
                                          and gpm.revision = o.revision
            where
                nvl(gpm.current_revision, 0) <> nvl(o.current_revision, 0)
        ) src on ( ( src.orgentities_id = tgt.orgentities_id )
                   and ( src.revision = tgt.revision ) )
        when matched then update
        set tgt.current_revision = src.current_revision;

        v_count := sql%rowcount;
        commit;
        log_info('CLEAN_GOE',
                 'Updating GOM_ORGENTITIES.CURRENT_REVISION to match GOM_PROCESS_MASTER.CURRENT_REVISION...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows updated!');
        log_debug('CLEAN_GOE', 'END');
    end clean_goe;

    procedure clean_gpm is
        v_count number;
    begin
        log_debug('CLEAN_GPM', 'BEGIN');

      -- Initialise
      --v_start_ts := CURRENT_TIMESTAMP;
        halo_db_util.set_lock_timeout(600);

      -- Disable Triggers
        log_debug('CLEAN_GPM', 'Disabling Triggers...');
        halo_db_util.disable_tbl_triggers(
            p_table        => 'GOM_PROCESS_MASTER',
            p_raise_errors => false
        );
        halo_db_util.disable_tbl_triggers(
            p_table        => 'GOM_PROCESS_CHILD',
            p_raise_errors => false
        );
        halo_db_util.disable_tbl_triggers(
            p_table        => 'GOM_PROCESS_MASTER_LINKED_RECORDS',
            p_raise_errors => false
        );
        halo_db_util.disable_tbl_triggers(
            p_table        => 'GOM_PROCESS_MASTER_X_KEYWORDS',
            p_raise_errors => false
        );
        halo_db_util.disable_tbl_triggers(
            p_table        => 'GOM_PROCESS_MASTER_X_PRODUCT',
            p_raise_errors => false
        );
        halo_db_util.disable_tbl_triggers(
            p_table        => 'GOM_PROCESS_MASTER_X_TERRITORY',
            p_raise_errors => false
        );
        halo_db_util.disable_tbl_triggers(
            p_table        => 'GOM_PROCESS_REVIEW_COMMENTS',
            p_raise_errors => false
        );
        log_info('CLEAN_GPM', 'Disabling Triggers...   ...done!');

      -- Disable Constraints
        log_debug('CLEAN_GPM', 'Disabling Constraints...');
        halo_db_util.disable_tbl_constraints(
            p_table        => 'GOM_PROCESS_MASTER',
            p_cascade      => true,
            p_raise_errors => false
        );

        halo_db_util.disable_tbl_constraints(
            p_table        => 'GOM_PROCESS_CHILD',
            p_cascade      => true,
            p_raise_errors => false
        );

        halo_db_util.disable_tbl_constraints(
            p_table        => 'GOM_PROCESS_MASTER_LINKED_RECORDS',
            p_cascade      => true,
            p_raise_errors => false
        );

        halo_db_util.disable_tbl_constraints(
            p_table        => 'GOM_PROCESS_MASTER_X_KEYWORDS',
            p_cascade      => true,
            p_raise_errors => false
        );

        halo_db_util.disable_tbl_constraints(
            p_table        => 'GOM_PROCESS_MASTER_X_PRODUCT',
            p_cascade      => true,
            p_raise_errors => false
        );

        halo_db_util.disable_tbl_constraints(
            p_table        => 'GOM_PROCESS_MASTER_X_TERRITORY',
            p_cascade      => true,
            p_raise_errors => false
        );

        halo_db_util.disable_tbl_constraints(
            p_table        => 'GOM_PROCESS_REVIEW_COMMENTS',
            p_cascade      => true,
            p_raise_errors => false
        );

        log_info('CLEAN_GPM', 'Disabling Constraints...   ...done!');

      -- **** COMMON SHARED (ORGS) ****

      -- Delete from GPM where there is no GOM_ORGENTITIES record (clean Organisations)
        log_debug('CLEAN_GPM', 'Deleting empty Organisation records from GOM_PROCESS_MASTER...');
        delete from gom_process_master tgt
        where
                master_coreprocess = halo.master.k_cp_products_id
            and master_wf_id in ( halo.master.k_wf_org_int_id, halo.master.k_wf_org_ext_id )
            and not exists (
         -- No Organisation record
                select
                    1
                from
                    gom_orgentities o
                where
                        o.orgentities_id = tgt.master_id
                    and o.revision = tgt.revision
            )
            and not exists (
         -- Except legacy data
                select
                    1
                from
                    gom_process_child gpc
                where
                        gpc.child_id = tgt.master_id
                    and gpc.child_revision = tgt.revision
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAN_GPM',
                 'Deleting empty Organisation records from GOM_PROCESS_MASTER...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- **** MPD (all in one) ****

      -- Index dependencies
        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'CLEAN_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_GPM_MR ON GOM_PROCESS_MASTER TGT (MASTER_ID, REVISION) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'CLEAN_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_MR ON MPD_MP TGT (MASTER_ID, REVISION) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'CLEAN_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_DEVICE_MR ON MPD_DEVICE TGT (MASTER_ID, REVISION) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'CLEAN_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_LICENSE_MR ON MPD_MP_LICENSE TGT (MASTER_ID, REVISION) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'CLEAN_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SUBSTANCE_GROUP_MR ON MPD_SUBSTANCE_GROUP TGT (MASTER_ID, REVISION) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'CLEAN_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_GOM_PROCESS_CHILD_MR ON GOM_PROCESS_CHILD TGT (MASTER_ID, REVISION) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'CLEAN_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_MP_GROUP_MR ON MPD_MP_GROUP TGT (MASTER_ID, REVISION) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'CLEAN_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_MPD_SCI_ING_GRP_MR ON MPD_SCI_ING_GRP TGT (MASTER_ID, REVISION) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'CLEAN_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_GOM_PROCESS_MASTER_LINKED_RECORDS_MR ON GOM_PROCESS_MASTER_LINKED_RECORDS TGT (MASTER_ID, REVISION) LOGGING TABLESPACE USERS;'
        );

        halo_db_util.exec_no_err(
            p_modulename  => k_module_name,
            p_packagename => k_package_name,
            p_procname    => 'CLEAN_GPM',
            p_cmd         => 'CREATE /*+ ENABLE_PARALLEL_DML PARALLEL(TGT) */ UNIQUE INDEX IDX_GOM_PROCESS_MASTER_X_KEYWORDS_MR ON GOM_PROCESS_MASTER_X_KEYWORDS TGT (MASTER_ID, REVISION) LOGGING TABLESPACE USERS;'
        );

      -- Delete from GPM where there is no MPD_MP record (clean Products)
        log_debug('CLEAN_GPM', 'Deleting empty Product records from GOM_PROCESS_MASTER...');
        delete from gom_process_master tgt
        where
                master_coreprocess = halo.master.k_cp_products_id
            and master_wf_id in ( halo.master.k_wf_mp_who_id, halo.master.k_wf_mp_id, halo.master.k_wf_mp_license_id, halo.master.k_wf_sbg_id
            , halo.master.k_wf_devices_id )
            and not exists (
         -- No MP record
                select
                    1
                from
                    mpd_mp mp
                where
                        mp.master_id = tgt.master_id
                    and mp.revision = tgt.revision
            )
            and not exists (
         -- No Device record
                select
                    1
                from
                    mpd_device d
                where
                        d.master_id = tgt.master_id
                    and d.revision = tgt.revision
            )
            and not exists (
         -- No License record
                select
                    1
                from
                    mpd_mp_license l
                where
                        l.master_id = tgt.master_id
                    and l.revision = tgt.revision
            )
            and not exists (
         -- No Substance Group record
                select
                    1
                from
                    mpd_substance_group g
                where
                        g.master_id = tgt.master_id
                    and g.revision = tgt.revision
            )
            and not exists (
         -- No legacy data record
                select
                    1
                from
                    gom_process_child gpc
                where
                        gpc.child_id = tgt.master_id
                    and gpc.child_revision = tgt.revision
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAN_GPM',
                 'Deleting empty Product records from GOM_PROCESS_MASTER...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete from GPM where there is no MPD_MP_GROUP record (clean Product Groups)
        log_debug('CLEAN_GPM', 'Deleting empty Medicinal Product Group records from GOM_PROCESS_MASTER...');
        delete from gom_process_master tgt
        where
                master_coreprocess = halo.master.k_cp_products_id
            and master_wf_id = halo.master.k_wf_mp_grp_id
            and not exists (
         -- No MP Group record
                select
                    1
                from
                    mpd_mp_group g
                where
                        g.master_id = tgt.master_id
                    and g.revision = tgt.revision
            )
            and not exists (
         -- No legacy data record
                select
                    1
                from
                    gom_process_child gpc
                where
                        gpc.child_id = tgt.master_id
                    and gpc.child_revision = tgt.revision
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAN_GPM',
                 'Deleting empty Medicinal Product Group records from GOM_PROCESS_MASTER...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete from GPM where there is no MPD_SCI_ING_GRP record (clean Product Groups)
        log_debug('CLEAN_GPM', 'Deleting empty Scientific Ingredient Group records from GOM_PROCESS_MASTER...');
        delete from gom_process_master tgt
        where
                master_coreprocess = halo.master.k_cp_products_id
            and master_wf_id = halo.master.k_wf_sig_id
            and not exists (
         -- No Sci. Ing. Group record
                select
                    1
                from
                    mpd_sci_ing_grp g
                where
                        g.master_id = tgt.master_id
                    and g.revision = tgt.revision
            )
            and not exists (
         -- No legacy data record
                select
                    1
                from
                    gom_process_child gpc
                where
                        gpc.child_id = tgt.master_id
                    and gpc.child_revision = tgt.revision
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAN_GPM',
                 'Deleting empty Scientific Ingredient Group records from GOM_PROCESS_MASTER...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- **** COMMON ****

      -- Delete from GPC where there is no GPM record
        log_debug('CLEAN_GPM', 'Deleting orphaned records from GOM_PROCESS_CHILD...');
        delete from gom_process_child tgt
        where
            not exists (
         -- No parent GPM record (any version)
                select
                    1
                from
                    gom_process_master gpm
                where
                    gpm.master_id = tgt.child_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAN_GPM',
                 'Deleting orphaned records from GOM_PROCESS_CHILD...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Clear invalid parent links from GPM up to a parent MP (old, deprecated; should be no data)
        log_debug('CLEAN_GPM', 'Clearing invalid MASTER_PARENT_ID references from GOM_PROCESS_MASTER...');
        update gom_process_master tgt
        set
            tgt.master_parent_id = null
        where
            not exists (
         -- No parent GPM record (any version)
                select
                    1
                from
                    gom_process_master gpm
                where
                    gpm.master_id = tgt.master_parent_id  -- BUGFIX!
            );

        v_count := sql%rowcount;
        commit;
        log_debug('CLEAN_GPM',
                  'Clearing invalid MASTER_PARENT_ID references from GOM_PROCESS_MASTER...   ...'
                  || halo_db_util.format_number(v_count)
                  || ' rows deleted!');

      -- Delete Link Records for missing Masters
        log_debug('CLEAN_GPM', 'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS orphaned by MASTER_ID...');
        delete from gom_process_master_linked_records tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_master gpm
                where
                        gpm.master_id = tgt.master_id
                    and gpm.revision = tgt.revision
            );

        commit;
        log_info('CLEAN_GPM',
                 'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS orphaned by MASTER_ID...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Link Records for missing Linked Masters
        log_debug('CLEAN_GPM', 'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS orphaned by LINKED_MASTER_ID...');
        delete from gom_process_master_linked_records tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_master gpm
                where
                    gpm.master_id = tgt.linked_master_id
            );

        v_count := sql%rowcount;
        commit;
        log_info('CLEAN_GPM',
                 'Deleting from GOM_PROCESS_MASTER_LINKED_RECORDS orphaned by LINKED_MASTER_ID...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Keywords/Tags for missing Masters
        log_debug('CLEAN_GPM', 'Deleting from GOM_PROCESS_MASTER_X_KEYWORDS orphaned by MASTER_ID...');
        delete from gom_process_master_x_keywords tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_master gpm
                where
                    gpm.master_id = tgt.master_id
            );

        commit;
        log_info('CLEAN_GPM',
                 'Deleting from GOM_PROCESS_MASTER_X_KEYWORDS orphaned by MASTER_ID...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete Keywords/Tags for missing Masters
        log_debug('CLEAN_GPM', 'Deleting from GOM_MASTER_METADATA orphaned by MASTER_ID...');
        delete from gom_master_metadata tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_master gpm
                where
                    gpm.master_id = tgt.master_id
            );

        commit;
        log_info('CLEAN_GPM',
                 'Deleting from GOM_MASTER_METADATA orphaned by MASTER_ID...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete legacy Product links for missing Masters
        log_debug('CLEAN_GPM', 'Deleting from GOM_PROCESS_MASTER_X_PRODUCT orphaned by GXP_MASTER_ID...');
        delete from gom_process_master_x_product tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_master gpm
                where
                    gpm.master_id = tgt.gxp_master_id
            );

        commit;
        log_info('CLEAN_GPM',
                 'Deleting from GOM_PROCESS_MASTER_X_PRODUCT orphaned by GXP_MASTER_ID...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete legacy Territory links for missing Masters
        log_debug('CLEAN_GPM', 'Deleting from GOM_PROCESS_MASTER_X_TERRITORY orphaned by GXT_MASTER_ID...');
        delete from gom_process_master_x_territory tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_master gpm
                where
                    gpm.master_id = tgt.gxt_master_id
            );

        commit;
        log_info('CLEAN_GPM',
                 'Deleting from GOM_PROCESS_MASTER_X_TERRITORY orphaned by GXT_MASTER_ID...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- Delete legacy Review Comments for missing Masters
        log_debug('CLEAN_GPM', 'Deleting from GOM_PROCESS_REVIEW_COMMENTS orphaned by MASTER_ID...');
        delete from gom_process_review_comments tgt
        where
            not exists (
                select
                    1
                from
                    gom_process_master gpm
                where
                    gpm.master_id = tgt.master_id
            );

        commit;
        log_info('CLEAN_GPM',
                 'Deleting from GOM_PROCESS_REVIEW_COMMENTS orphaned by MASTER_ID...   ...'
                 || halo_db_util.format_number(v_count)
                 || ' rows deleted!');

      -- ************************** Reenable Constraints and Triggers **************************

      -- Enable Constraints - top down so that PKs referred by FKs are enabled to avoid error: "no matching unique or primary key for this column-list"
        log_info('CLEAN_GPM', 'Enabling Constraints...');
        halo_db_util.enable_tbl_constraints(
            p_table        => 'GOM_PROCESS_MASTER',
            p_raise_errors => false
        );
        halo_db_util.enable_tbl_constraints(
            p_table        => 'GOM_PROCESS_CHILD',
            p_raise_errors => false
        );
        halo_db_util.enable_tbl_constraints(
            p_table        => 'GOM_PROCESS_MASTER_LINKED_RECORDS',
            p_raise_errors => false
        );
        halo_db_util.enable_tbl_constraints(
            p_table        => 'GOM_PROCESS_MASTER_X_KEYWORDS',
            p_raise_errors => false
        );
        halo_db_util.enable_tbl_constraints(
            p_table        => 'GOM_PROCESS_MASTER_X_PRODUCT',
            p_raise_errors => false
        );
        halo_db_util.enable_tbl_constraints(
            p_table        => 'GOM_PROCESS_MASTER_X_TERRITORY',
            p_raise_errors => false
        );
        halo_db_util.enable_tbl_constraints(
            p_table        => 'GOM_PROCESS_REVIEW_COMMENTS',
            p_raise_errors => false
        );
        log_info('CLEAN_GPM', 'Enabling Constraints...   ...done!');

      -- Check Constraints
        v_count := 0;
        for c_cns in (
            select
                c.table_name,
                c.constraint_name
            from
                user_constraints c
            where
                c.table_name like 'MPD_%'
                and c.status <> 'ENABLED'
        ) loop
            v_count := v_count + 1;
            log_warn('CLEAN_GPM', 'Constraint not enabled: '
                                  || c_cns.constraint_name
                                  || ' for table: '
                                  || c_cns.table_name);

        end loop;

        if v_count > 0 then
            log_warn('CLEAN_GPM',
                     to_char(v_count)
                     || ' constraints were not enabled');
        else
            log_info('CLEAN_GPM', 'All MPD constraints enabled OK!');
        end if;

      -- Reenable Triggers
        log_debug('CLEAN_GPM', 'Enabling Triggers...');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_CHILD');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_LINKED_RECORDS');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_KEYWORDS');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_PRODUCT');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER_X_TERRITORY');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_REVIEW_COMMENTS');
        log_info('CLEAN_GPM', 'Enabling Triggers...   ...done!');
        log_debug('CLEAN_GPM', 'END');
    exception
        when others then
         -- Log Error
            log_error('CLEAN_GPM',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end clean_gpm;

    procedure restore_device_master_records is
        v_count number;
    begin
        log_debug('RESTORE_DEVICE_MASTER_RECORDS', 'END');

      -- Disable Triggers
        halo_db_util.disable_tbl_triggers(
            p_table        => 'GOM_PROCESS_MASTER',
            p_raise_errors => false
        );
        log_debug('RESTORE_DEVICE_MASTER_RECORDS', 'Restoring missing GOM_PROCESS_MASTER records for Devices...');
        insert /*+ APPEND */ into gom_process_master tgt (
            master_id,
            revision,
            master_title,
            master_description,
            master_lastchanged,
            master_createtime,
            master_orgentity_id,
            master_wf_id,
            master_coreprocess,
            current_revision,
            master_approved_revision,
            master_deactivated,
            source_system_ref,
            master_created_by,
            last_modified_date
        )
            select
                d.master_id,
                d.revision,
                d.trademark_name
                || ' '
                || model_num        as master_title,
                d.trademark_name
                || ' '
                || model_num        as master_description,
                current_timestamp   as master_lastchanged,
                current_timestamp   as master_createtime,
                1                   as master_orgentity_id,
                2188                as master_wf_id,
                14                  as master_coreprocess,
                1                   as current_revision,
                0                   as master_approved_revision,
                0                   as master_deactivated,
                d.sender_local_code as source_system_ref,
                'RESTORED'          master_created_by,
                current_timestamp   as last_modified_date
            from
                mpd_device d
            where
                not exists (
                    select
                        1
                    from
                        gom_process_master gpm
                    where
                            gpm.master_id = d.master_id
                        and gpm.revision = d.revision
                );

        v_count := sql%rowcount;
        commit;
        log_info('RESTORE_DEVICE_MASTER_RECORDS',
                 'Restoring missing GOM_PROCESS_MASTER records for Devices...   ...inserted '
                 || to_char(v_count)
                 || ' records!');

      -- Reenable Triggers
        log_debug('RESTORE_DEVICE_MASTER_RECORDS', 'Disabling Triggers...');
        halo_db_util.enable_tbl_triggers(p_table => 'GOM_PROCESS_MASTER');
        log_debug('RESTORE_DEVICE_MASTER_RECORDS', 'END');
    exception
        when others then
         -- Log Error
            log_error('RESTORE_DEVICE_MASTER_RECORDS',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end restore_device_master_records;

    procedure do_medicines is
    begin
        master_bulk.clean_revisions;
        mpd_data_fixes;
    end do_medicines;

    procedure do_devices is
    begin
        master_bulk.clean_revisions;
        mpd_device_data_fixes;
        clean_mir_reporter_details;
        clean_mir_contact_info_reporter;
    end do_devices;

    procedure do_all is
    begin
        log_debug('DO_ALL', 'BEGIN');
        master_bulk.clean_revisions;
        mpd_data_fixes;
        mpd_device_data_fixes;
        last_modified_date_fixes;
        clean_mir_reporter_details;
        clean_mir_contact_info_reporter;
        clean_gpm;
        clean_goe;
        log_info('DO_ALL', 'All data cleaning operations completed successfully!');
        log_debug('DO_ALL', 'END');
    exception
        when others then
         -- Log Error
            log_error('DO_ALL',
                      'Unhandled exception: '
                      || sqlerrm
                      || chr(13)
                      || chr(10)
                      || dbms_utility.format_error_backtrace());
    end do_all;

    procedure job_schedule is
    begin
        halo_db_util.job_schedule(k_job_name, k_job_str, 'PLSQL_BLOCK');
    end job_schedule;

    procedure start_scheduled_job is
    begin
        halo_db_util.start_scheduled_job(k_job_name);
    end start_scheduled_job;

    procedure stop_scheduled_job is
    begin
        halo_db_util.stop_scheduled_job(k_job_name);
    end stop_scheduled_job;

    procedure do_all_background is
    begin
        job_schedule;
        start_scheduled_job;
    end do_all_background;

end data_cleaning_bulk;
/

