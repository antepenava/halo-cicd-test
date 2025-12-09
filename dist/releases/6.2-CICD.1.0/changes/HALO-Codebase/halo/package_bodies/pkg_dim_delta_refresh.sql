-- liquibase formatted sql
-- changeset HALO:1764324858427 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\pkg_dim_delta_refresh.sql
-- sqlcl_snapshot src/database/halo/package_bodies/pkg_dim_delta_refresh.sql:null:b555e6a21b92d7c67354161517c84e67343fbec4:create

create or replace package body halo.pkg_dim_delta_refresh as

/******************************************************************************
    NAME:       PROC_AGGR_DELTA_REFRESH
    PURPOSE:    ETL Procedure for data refresh in Dimension table 
    AUTHOR:     ARYAN GOEL

    Ver         Date        Author      Description
    ---------   ----------  ---------   ------------------------------------
    5.0         2025/10/09  AA          HLP-15378  Change join condition to master_id instead of linked_master_id and add revision check 
    4.0         2025/07/16  Amit Kr.    HLP-13744: Performance Improvement: Removed logging procedures proc_mart_activity_log & proc_mart_error_log
                                            Used PKG_DIM_AGG_REP_LOG package for activity log and error log
    3.0         2025/07/07  Amit Kr.    HLP-13744: Performance Improvement: Add configuration to check which dimension is enabled to load data in proc_aggr_delta_refresh procedure
                                            Added fetch_size limit and pass it to dimension related procedure 
    2.0         2025/07/01  Amit Kr.    HLP-13744: Performance Improvement: 
                                            Created PROC_TRUNCATE_AGG_REP_TEMP_TABLES procedure to delete data from agg reporting temp tables for delta refresh
                                            Created PROC_LOAD_AGG_REP_TEMP_TABLES procedure to load data in agg reporting temp tables (TEMP_ICSR_XXXXXXX_AGG_REP_LOAD) for delta refresh
    1.0         2024/07/16  AG          Created this Procedure
******************************************************************************/

    procedure proc_truncate_agg_rep_temp_tables (
        p_entity_id in number default 0
    ) is
        v_db_object varchar2(4000) := 'PKG_DIM_DELTA_REFRESH.PROC_TRUNCATE_AGG_REP_TEMP_TABLES';
        v_sql       varchar2(4000);
    begin
        if p_entity_id = 0 then
            v_sql := 'TRUNCATE TABLE halo.TEMP_ICSR_PROD_EVNT_G_K_9_I_AGG_REP_LOAD';
        else
            v_sql := 'DELETE from halo.TEMP_ICSR_PROD_EVNT_G_K_9_I_AGG_REP_LOAD where entity_id =' || p_entity_id;
        end if;

        execute immediate ( v_sql );
        if p_entity_id = 0 then
            v_sql := 'TRUNCATE TABLE halo.TEMP_ICSR_KEYWORD_AGG_REP_LOAD';
        else
            v_sql := 'DELETE from halo.TEMP_ICSR_KEYWORD_AGG_REP_LOAD where entity_id =' || p_entity_id;
        end if;

        execute immediate ( v_sql );
        if p_entity_id = 0 then
            v_sql := 'TRUNCATE TABLE halo.TEMP_ICSR_PROD_G_K_R_AGG_REP_LOAD';
        else
            v_sql := 'DELETE from halo.TEMP_ICSR_PROD_G_K_R_AGG_REP_LOAD where entity_id =' || p_entity_id;
        end if;

        execute immediate ( v_sql );
        if p_entity_id = 0 then
            v_sql := 'TRUNCATE TABLE halo.TEMP_ICSR_REC_LVL_AGG_REP_LOAD';
        else
            v_sql := 'DELETE from halo.TEMP_ICSR_REC_LVL_AGG_REP_LOAD where entity_id =' || p_entity_id;
        end if;

        execute immediate ( v_sql );
        if p_entity_id = 0 then
            v_sql := 'TRUNCATE TABLE halo.TEMP_ICSR_CASE_EVNT_AGG_REP_LOAD';
        else
            v_sql := 'DELETE from halo.TEMP_ICSR_CASE_EVNT_AGG_REP_LOAD where entity_id =' || p_entity_id;
        end if;

        execute immediate ( v_sql );
        if p_entity_id = 0 then
            v_sql := 'TRUNCATE TABLE halo.TEMP_ICSR_CASE_PROD_AGG_REP_LOAD';
        else
            v_sql := 'DELETE from halo.TEMP_ICSR_CASE_PROD_AGG_REP_LOAD where entity_id =' || p_entity_id;
        end if;

        execute immediate ( v_sql );

        --WHODD DATA--
        if p_entity_id = 0 then
            v_sql := 'TRUNCATE TABLE halo.TEMP_ICSR_WHODD_DATA_AGG_REP_LOAD';
        else
            v_sql := 'DELETE from halo.TEMP_ICSR_WHODD_DATA_AGG_REP_LOAD where entity_id =' || p_entity_id;
        end if;

        execute immediate ( v_sql );

        --ATC DATA--
        if p_entity_id = 0 then
            v_sql := 'TRUNCATE TABLE halo.TEMP_ICSR_ATC_DATA_AGG_REP_LOAD';
        else
            v_sql := 'DELETE from halo.TEMP_ICSR_ATC_DATA_AGG_REP_LOAD where entity_id =' || p_entity_id;
        end if;

        execute immediate ( v_sql );

        -----Submission----
        if p_entity_id = 0 then
            v_sql := 'TRUNCATE TABLE halo.TEMP_ICSR_SUBMISSION_AGG_REP_LOAD';
        else
            v_sql := 'DELETE from halo.TEMP_ICSR_SUBMISSION_AGG_REP_LOAD where entity_id =' || p_entity_id;
        end if;

        execute immediate ( v_sql );
    exception
        when others then
            pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE truncating TEMP_ICSR_XXXXXXX_AGG_REP_LOAD table'
                                                   || ' '
                                                   || sqlerrm
                                                   || ' '
                                                   || sqlcode
                                                   || ' '
                                                   || dbms_utility.format_error_backtrace, v_db_object, p_entity_id);

            rollback;
            return;
    end;

    procedure proc_load_agg_rep_temp_tables (
        p_entity_id                         in number,
        p_enable_evnt_prod_line_import      in number default 0,
        p_enable_case_per_line_import       in number default 0,
        p_enable_revision_per_line_import   in number default 0,
        p_enable_activities_per_line_import in number default 0
    ) is
        v_db_object varchar2(4000) := 'PKG_DIM_DELTA_REFRESH.PROC_LOAD_AGG_REP_TEMP_TABLES';
        v_sql       varchar2(4000);
    begin
        if p_enable_evnt_prod_line_import = 1
        or p_enable_case_per_line_import = 1
        or p_enable_revision_per_line_import = 1 then
            begin
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : START LOADING data into TEMP_ICSR_PROD_G_K_R_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
                insert into temp_icsr_prod_g_k_r_agg_rep_load (
                    master_id,
                    revision,
                    product_id,
                    aggr_g_k_4_r_9_1,
                    aggr_dist_g_k_4_r_9_1,
                    aggr_g_k_4_r_9_2b,
                    aggr_dist_g_k_4_r_9_2b,
                    aggr_g_k_4_r_10_1,
                    aggr_dist_g_k_4_r_10_1,
                    aggr_incident_drug_dose_d,
                    aggr_incident_drug_dose_distinct_d,
                    aggr_incident_drug_dose_interval_d,
                    aggr_incident_drug_dose_interval_distinct_d,
                    aggr_incident_drug_batch_num,
                    aggr_incident_drug_batch_num_distinct,
                    aggr_incident_drug_dosage_admin_start_end_date_d,
                    aggr_incident_drug_dosage_admin_start_end_date_distinct_d,
                    aggr_incident_drug_administration_frequency,
                    aggr_incident_drug_administration_frequency_distinct,
                    aggr_incident_drug_administration_duration_d,
                    aggr_incident_drug_administration_duration_distinct_d,
                    aggr_incident_drug_dose_description,
                    aggr_incident_drug_dose_description_distinct,
                    drug_dosage_roa_code_id,
                    drug_dosage_roa_code_id_distinct,
                    incident_drug_indication,
                    incident_drug_substance_strength_value_d,
                    incident_drug_substance_name,
                    incident_drug_indication_meddra_code,
                    incident_drug_additional_info_code,
                    incident_drug_substance_group_name,
                    product_group_name,
                    entity_id
                )
                    with cte_dim_ref as (
                        select
                            entity_id,
                            master_id,
                            revision
                        from
                            halo.dimension_refresh
                        where
                                master_coreprocess = 1
                            and entity_id = p_entity_id
                    ), with_gk4r as (
                        select
                            id,
                            main_rec.entity_id,
                            main_rec.master_id,
                            main_rec.revision,
                            product_id,
                            g_k_4_r_6a,
                            g_k_4_r_6b,
                            g_k_4_r_1a,
                            g_k_4_r_1b,
                            g_k_4_r_2,
                            g_k_4_r_3,
                            g_k_4_r_10_1,
                            g_k_4_r_4,
                            g_k_4_r_5,
                            g_k_4_r_9_1,
                            g_k_4_r_8,
                            g_k_4_r_7,
                            g_k_4_r_11_1,
                            g_k_4_r_10_1_codelist,
                            g_k_4_r_11_1_codelist,
                            frequency_b_4_k_5_3,
                            seq_num,
                            g_k_4_r_9_2a,
                            g_k_4_r_9_2b,
                            g_k_4_r_10_2a,
                            g_k_4_r_10_2b,
                            g_k_4_r_11_2a,
                            g_k_4_r_11_2b,
                            g_k_4_r_cn_1,
                            g_k_4_r_9_1_codelist
                        from
                                 halo.gom_e2br3_g_k_4_r gk4r
                            join cte_dim_ref main_rec on main_rec.master_id = gk4r.master_id
                                                         and main_rec.revision = gk4r.revision
                                                         and main_rec.entity_id = gk4r.entity_id
                    ), cte_aggr_gk4r as (
                        select
                            entity_id,
                            master_id,
                            revision,
                            product_id,
                            listagg(g_k_4_r_9_1, '; ' on overflow truncate '...' without count) within group(
                            order by
                                seq_num
                            ) as aggr_g_k_4_r_9_1,
                            listagg(g_k_4_r_9_2b, '; ' on overflow truncate '...' without count) within group(
                            order by
                                seq_num
                            ) as aggr_g_k_4_r_9_2b,
                            listagg(g_k_4_r_10_1, '; ' on overflow truncate '...' without count) within group(
                            order by
                                seq_num
                            ) as aggr_g_k_4_r_10_1,
                            listagg(
                                case
                                    when g_k_4_r_1b is not null then
                                        g_k_4_r_1a
                                        || ' '
                                        || g_k_4_r_1b
                                    else
                                        ''
                                end, '; ' on overflow truncate '...' without count) within group(
                            order by
                                seq_num
                            ) as aggr_incident_drug_dose_d,
                            listagg(
                                case
                                    when g_k_4_r_3 is not null then
                                        g_k_4_r_2
                                        || ' '
                                        || g_k_4_r_3
                                    else
                                        ''
                                end, '; ' on overflow truncate '...' without count) within group(
                            order by
                                seq_num
                            ) as aggr_incident_drug_dose_interval_d,
                            listagg(g_k_4_r_7, '; ' on overflow truncate '...' without count) within group(
                            order by
                                seq_num
                            ) as aggr_incident_drug_batch_num,
                            listagg(
                                case
                                    when g_k_4_r_4 is null
                                         or g_k_4_r_5 is null then
                                        'UNK'
                                    else
                                        nvl(
                                            case
                                                when upper(g_k_4_r_4) in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                         'NASK', 'NINF', 'PINF') then
                                                    g_k_4_r_4
                                                when regexp_like(g_k_4_r_4,
                                                                 '^[[:digit:]]+$') then
                                                        case
                                                            when length(g_k_4_r_4) = 8  then
                                                                to_char(to_date(g_k_4_r_4, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                            when length(g_k_4_r_4) = 14 then
                                                                to_char(to_date(g_k_4_r_4, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                                )
                                                            when length(g_k_4_r_4) = 6  then
                                                                to_char(to_date(g_k_4_r_4, 'YYYYMM'), 'MON-YYYY')
                                                            when length(g_k_4_r_4) = 4  then
                                                                to_char(to_date(g_k_4_r_4, 'YYYY'), 'YYYY')
                                                        end
                                                else
                                                    null
                                            end,
                                            '')
                                        || ' - '
                                        || nvl(
                                            case
                                                when upper(g_k_4_r_5) in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                         'NASK', 'NINF', 'PINF') then
                                                    g_k_4_r_5
                                                when regexp_like(g_k_4_r_5,
                                                                 '^[[:digit:]]+$') then
                                                        case
                                                            when length(g_k_4_r_5) = 8  then
                                                                to_char(to_date(g_k_4_r_5, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                            when length(g_k_4_r_5) = 14 then
                                                                to_char(to_date(g_k_4_r_5, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                                )
                                                            when length(g_k_4_r_5) = 6  then
                                                                to_char(to_date(g_k_4_r_5, 'YYYYMM'), 'MON-YYYY')
                                                            when length(g_k_4_r_5) = 4  then
                                                                to_char(to_date(g_k_4_r_5, 'YYYY'), 'YYYY')
                                                        end
                                                else
                                                    null
                                            end,
                                            '')
                                end,
                                '; ' on overflow truncate '...' without count) within group(
                            order by
                                id
                            ) as aggr_incident_drug_dosage_admin_start_end_date_d,
                            listagg(nvl(frequency_b_4_k_5_3, 'UNK'),
                                    '; ' on overflow truncate '...' without count) within group(
                            order by
                                id
                            ) as aggr_incident_drug_administration_frequency,
                            listagg(
                                case
                                    when g_k_4_r_6b is not null then
                                        g_k_4_r_6a
                                        || ' '
                                        ||(
                                            select
                                                lk.lv_charval2
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lower(lk.lv_charval1) = lower(g_k_4_r_6b)
                                                and lk.lv_refid = 508
                                        )

                                                                        --lk.lv_charval2
                                    else
                                        'UNK'
                                end,
                                '; ' on overflow truncate '...' without count) within group(
                            order by
                                id
                            ) as aggr_incident_drug_administration_duration_d,
                            listagg(g_k_4_r_8, '; ' on overflow truncate '...' without count) within group(
                            order by
                                seq_num
                            ) as aggr_incident_drug_dose_description
                        from
                            with_gk4r
                        group by
                            entity_id,
                            master_id,
                            revision,
                            product_id
                    ), cte_aggr_gk4r_distinct as (
                        select
                            entity_id,
                            master_id,
                            revision,
                            product_id,
                            listagg(distinct rtrim(ltrim(upper(g_k_4_r_9_1))),
                                             '; ' on overflow truncate '...' without count) within group(
                            order by
                                seq_num
                            ) as aggr_dist_g_k_4_r_9_1,
                            listagg(distinct g_k_4_r_9_2b, '; ' on overflow truncate '...' without count) within group(
                            order by
                                seq_num
                            ) as aggr_dist_g_k_4_r_9_2b,
                            listagg(distinct g_k_4_r_10_1, '; ' on overflow truncate '...' without count) within group(
                            order by
                                seq_num
                            ) as aggr_dist_g_k_4_r_10_1,
                            listagg(distinct
                                case
                                    when g_k_4_r_1b is not null then
                                        g_k_4_r_1a
                                        || ' '
                                        || g_k_4_r_1b
                                    else
                                        ''
                                end, '; ' on overflow truncate '...' without count) within group(
                            order by
                                seq_num
                            ) as aggr_incident_drug_dose_distinct_d,
                            listagg(distinct
                                case
                                    when g_k_4_r_3 is not null then
                                        g_k_4_r_2
                                        || ' '
                                        || g_k_4_r_3
                                    else
                                        ''
                                end, '; ' on overflow truncate '...' without count) within group(
                            order by
                                seq_num
                            ) as aggr_incident_drug_dose_interval_distinct_d,
                            listagg(distinct g_k_4_r_7, '; ' on overflow truncate '...' without count) within group(
                            order by
                                seq_num
                            ) as aggr_incident_drug_batch_num_distinct,
                            listagg(distinct
                                case
                                    when g_k_4_r_4 is null
                                         or g_k_4_r_5 is null then
                                        'UNK'
                                    else
                                        nvl(
                                            case
                                                when upper(g_k_4_r_4) in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                         'NASK', 'NINF', 'PINF') then
                                                    g_k_4_r_4
                                                when regexp_like(g_k_4_r_4,
                                                                 '^[[:digit:]]+$') then
                                                        case
                                                            when length(g_k_4_r_4) = 8  then
                                                                to_char(to_date(g_k_4_r_4, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                            when length(g_k_4_r_4) = 14 then
                                                                to_char(to_date(g_k_4_r_4, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                                )
                                                            when length(g_k_4_r_4) = 6  then
                                                                to_char(to_date(g_k_4_r_4, 'YYYYMM'), 'MON-YYYY')
                                                            when length(g_k_4_r_4) = 4  then
                                                                to_char(to_date(g_k_4_r_4, 'YYYY'), 'YYYY')
                                                        end
                                                else
                                                    null
                                            end,
                                            '')
                                        || ' - '
                                        || nvl(
                                            case
                                                when upper(g_k_4_r_5) in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                         'NASK', 'NINF', 'PINF') then
                                                    g_k_4_r_5
                                                when regexp_like(g_k_4_r_5,
                                                                 '^[[:digit:]]+$') then
                                                        case
                                                            when length(g_k_4_r_5) = 8  then
                                                                to_char(to_date(g_k_4_r_5, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                            when length(g_k_4_r_5) = 14 then
                                                                to_char(to_date(g_k_4_r_5, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS'
                                                                )
                                                            when length(g_k_4_r_5) = 6  then
                                                                to_char(to_date(g_k_4_r_5, 'YYYYMM'), 'MON-YYYY')
                                                            when length(g_k_4_r_5) = 4  then
                                                                to_char(to_date(g_k_4_r_5, 'YYYY'), 'YYYY')
                                                        end
                                                else
                                                    null
                                            end,
                                            '')
                                end,
                                '; ' on overflow truncate '...' without count) within group(
                            order by
                                id
                            ) as aggr_incident_drug_dosage_admin_start_end_date_distinct_d,
                            listagg(distinct nvl(frequency_b_4_k_5_3, 'UNK'),
                                             '; ' on overflow truncate '...' without count) within group(
                            order by
                                id
                            ) as aggr_incident_drug_administration_frequency_distinct,
                            listagg(distinct
                                case
                                    when g_k_4_r_6b is not null then
                                        g_k_4_r_6a
                                        || ' '
                                        ||(
                                            select
                                                lk.lv_charval2
                                            from
                                                halo.gom_lv lk
                                            where
                                                    lower(lk.lv_charval1) = lower(g_k_4_r_6b)
                                                and lk.lv_refid = 508
                                        )
                                    else
                                        'UNK'
                                end,
                                '; ' on overflow truncate '...' without count) within group(
                            order by
                                id
                            ) as aggr_incident_drug_administration_duration_distinct_d,
                            listagg(distinct g_k_4_r_8, '; ' on overflow truncate '...' without count) within group(
                            order by
                                seq_num
                            ) as aggr_incident_drug_dose_description_distinct
                        from
                            with_gk4r
                        group by
                            entity_id,
                            master_id,
                            revision,
                            product_id
                    ), with_gk4r_admin as (
                        select
                            gk4r.entity_id,
                            gk4r.master_id,
                            gk4r.revision,
                            gk4r.product_id,
                            listagg(msar.admin_route_name, '; ' on overflow truncate '...' without count) within group(
                            order by
                                gk4r.seq_num
                            ) drug_dosage_roa_code_id,
                            listagg(distinct msar.admin_route_name, '; ' on overflow truncate '...' without count) within group(
                            order by
                                gk4r.seq_num
                            ) drug_dosage_roa_code_id_distinct
                        from
                                 with_gk4r gk4r
                            join halo.mpd_st_admin_route msar on gk4r.g_k_4_r_10_1_codelist = msar.mpd_st_admin_route_id
                        where
                            gk4r.entity_id = p_entity_id
                        group by
                            gk4r.entity_id,
                            gk4r.master_id,
                            gk4r.revision,
                            gk4r.product_id
                    ), with_gk7r as (
                        select
                            main_rec.entity_id,
                            gk7r.master_id,
                            gk7r.revision,
                            gk7r.product_id,
                            listagg(gk7r.g_k_7_r_1, '; ' on overflow truncate '...' without count) within group(
                            order by
                                gk7r.id
                            ) as incident_drug_indication,
                            listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(
                            order by
                                gk7r.id
                            ) as incident_drug_indication_meddra_code
                        from
                                 halo.gom_e2br3_g_k_7_r gk7r
                            join cte_dim_ref                main_rec on main_rec.master_id = gk7r.master_id
                                                         and main_rec.revision = gk7r.revision
                                                         and main_rec.entity_id = gk7r.entity_id
                            left join halo.meddra_low_level_term mllt on mllt.llt_code = gk7r.g_k_7_r_2b
                                                                         and mllt.meddra_version = gk7r.g_k_7_r_2a
                                                                         and mllt.language_code = 'EN'
                        group by
                            main_rec.entity_id,
                            gk7r.master_id,
                            gk7r.revision,
                            gk7r.product_id
                    ), with_gk10r as (
                        select
                            main_rec.entity_id,
                            gk10r.master_id,
                            gk10r.revision,
                            gk10r.product_id,
                            listagg(lv.lv_charval2, '; ' on overflow truncate '...' without count) within group(
                            order by
                                gk10r.id
                            ) as incident_drug_additional_info_code
                        from
                                 halo.gom_e2br3_g_k_10_r gk10r
                            join cte_dim_ref main_rec on main_rec.master_id = gk10r.master_id
                                                         and main_rec.revision = gk10r.revision
                                                         and main_rec.entity_id = gk10r.entity_id
                            join halo.gom_lv lv on lv.lv_charval1 = gk10r.g_k_10_r
                                                   and lv.lv_refid = 606
                        group by
                            main_rec.entity_id,
                            gk10r.master_id,
                            gk10r.revision,
                            gk10r.product_id
                    ), with_gk_2_3_r as (
                        select
                            main_rec.entity_id,
                            gk_2_3_r.master_id,
                            gk_2_3_r.revision,
                            gk_2_3_r.product_id,
                            listagg(gk_2_3_r.g_k_2_3_r_1, '; ' on overflow truncate '...' without count) within group(
                            order by
                                gk_2_3_r.g_k_2_3_r_1
                            ) as incident_drug_substance_name,
                            listagg(
                                case
                                    when gk_2_3_r.g_k_2_3_r_3b is not null then
                                        gk_2_3_r.g_k_2_3_r_3a
                                        || ' '
                                        || gk_2_3_r.g_k_2_3_r_3b
                                    else
                                        ''
                                end, '; ' on overflow truncate '...' without count) within group(
                            order by
                                gk_2_3_r.id
                            ) incident_drug_substance_strength_value_d
                        from
                                 halo.gom_e2br3_g_k_2_3_r gk_2_3_r
                            join cte_dim_ref main_rec on main_rec.master_id = gk_2_3_r.master_id
                                                         and main_rec.revision = gk_2_3_r.revision
                                                         and main_rec.entity_id = gk_2_3_r.entity_id
                        group by
                            main_rec.entity_id,
                            gk_2_3_r.master_id,
                            gk_2_3_r.revision,
                            gk_2_3_r.product_id
                    ), with_sub_grp as (
                        select
                            main_rec.entity_id,
                            gk_2_3_r.master_id,
                            gk_2_3_r.revision,
                            gk_2_3_r.product_id,
                            listagg(distinct gpm.master_title, '; ' on overflow truncate) incident_drug_substance_group_name
                        from
                                 halo.gom_e2br3_g_k_2_3_r gk_2_3_r
                            join cte_dim_ref                        main_rec on main_rec.master_id = gk_2_3_r.master_id
                                                         and main_rec.revision = gk_2_3_r.revision
                                                         and main_rec.entity_id = gk_2_3_r.entity_id
                            join halo.map_icsr_substance_term       m on gk_2_3_r.map_icsr_substance_term_id = m.map_icsr_substance_term_id
                            join halo.mpd_substance                 s on m.mpd_substance_id = s.mpd_substance_id
                            join halo.mpd_substance_group_substance mgss on s.mpd_substance_id = mgss.mpd_substance_id
                            join halo.mpd_substance_group           mgs on mgss.mpd_substance_group_id = mgs.mpd_substance_group_id
                            join halo.gom_process_master            gpm on mgs.master_id = gpm.master_id
                                                                and mgs.revision = gpm.revision
                                                                and main_rec.entity_id = gpm.entity_id
                        group by
                            main_rec.entity_id,
                            gk_2_3_r.master_id,
                            gk_2_3_r.revision,
                            gk_2_3_r.product_id
                    ), with_pd_grp as (
                        select
                            main_rec.entity_id,
                            gk.master_id,
                            gk.revision,
                            gk.id product_id,
                            listagg(gpm_prod.master_title, '; ' on overflow truncate '...' without count) within group(
                            order by
                                gpm_prod.master_id
                            )     product_group_name -- AA Removed distinct keyword
                        from
                                 halo.gom_e2br3_g_k gk
                            join cte_dim_ref                            main_rec on main_rec.master_id = gk.master_id
                                                         and main_rec.revision = gk.revision
                                                         and main_rec.entity_id = gk.entity_id
                            join halo.map_reported_term                 m on m.map_reported_term_id = gk.map_reported_term_id
                            join halo.mpd_pi                            pi on m.mpd_pi_id = pi.mpd_pi_id
                                                   and ( pi.nullified_date is null )
                            join halo.mpd_pi_link_mp                    l on m.mpd_pi_id = l.mpd_pi_id
                            join halo.mpd_mp                            mp on l.mpd_mp_id = mp.mpd_mp_id
                            join halo.gom_process_master_linked_records gmpl_grp on mp.master_id = gmpl_grp.linked_master_id
                                                                                    and mp.revision = gmpl_grp.linked_revision   -- AA Added revision condition
                                                                                    and main_rec.entity_id = gmpl_grp.entity_id
                            join halo.gom_process_master                gpm_prod on gpm_prod.master_id = gmpl_grp.master_id
                                                                     and gpm_prod.revision = gmpl_grp.revision
                                                                     and gpm_prod.entity_id = main_rec.entity_id
                                                                     and gpm_prod.master_deactivated = 0
                                                                     and gpm_prod.current_revision = 1
                        group by
                            main_rec.entity_id,
                            gk.master_id,
                            gk.revision,
                            gk.id
                    )
                    select
                        gk.master_id,
                        gk.revision,
                        gk.id as product_id,
                        gk4r.aggr_g_k_4_r_9_1,
                        gk4r_distinct.aggr_dist_g_k_4_r_9_1,
                        gk4r.aggr_g_k_4_r_9_2b,
                        gk4r_distinct.aggr_dist_g_k_4_r_9_2b,
                        gk4r.aggr_g_k_4_r_10_1,
                        gk4r_distinct.aggr_dist_g_k_4_r_10_1,
                        gk4r.aggr_incident_drug_dose_d,
                        gk4r_distinct.aggr_incident_drug_dose_distinct_d,
                        gk4r.aggr_incident_drug_dose_interval_d,
                        gk4r_distinct.aggr_incident_drug_dose_interval_distinct_d,
                        gk4r.aggr_incident_drug_batch_num,
                        gk4r_distinct.aggr_incident_drug_batch_num_distinct,
                        gk4r.aggr_incident_drug_dosage_admin_start_end_date_d,
                        gk4r_distinct.aggr_incident_drug_dosage_admin_start_end_date_distinct_d,
                        gk4r.aggr_incident_drug_administration_frequency,
                        gk4r_distinct.aggr_incident_drug_administration_frequency_distinct,
                        gk4r.aggr_incident_drug_administration_duration_d,
                        gk4r_distinct.aggr_incident_drug_administration_duration_distinct_d,
                        gk4r.aggr_incident_drug_dose_description,
                        gk4r_distinct.aggr_incident_drug_dose_description_distinct,
                        with_gk4r_admin.drug_dosage_roa_code_id,
                        with_gk4r_admin.drug_dosage_roa_code_id_distinct,
                        with_gk7r.incident_drug_indication,
                        with_gk_2_3_r.incident_drug_substance_strength_value_d,
                        with_gk_2_3_r.incident_drug_substance_name,
                        with_gk7r.incident_drug_indication_meddra_code,
                        with_gk10r.incident_drug_additional_info_code,
                        with_sub_grp.incident_drug_substance_group_name,
                        with_pd_grp.product_group_name,
                        main_rec.entity_id
                    from
                             cte_dim_ref main_rec
                        join halo.gom_e2br3_g_k     gk on gk.master_id = main_rec.master_id
                                                      and gk.revision = main_rec.revision
                                                      and gk.entity_id = main_rec.entity_id
                        left join cte_aggr_gk4r          gk4r on gk.master_id = gk4r.master_id
                                                        and gk.revision = gk4r.revision
                                                        and gk.id = gk4r.product_id
                                                        and gk.entity_id = gk4r.entity_id
                        left join cte_aggr_gk4r_distinct gk4r_distinct on gk.master_id = gk4r_distinct.master_id
                                                                          and gk.revision = gk4r_distinct.revision
                                                                          and gk.id = gk4r_distinct.product_id
                                                                          and gk.entity_id = gk4r_distinct.entity_id
                        left join with_gk4r_admin on gk.master_id = with_gk4r_admin.master_id
                                                     and gk.revision = with_gk4r_admin.revision
                                                     and gk.id = with_gk4r_admin.product_id
                                                     and gk.entity_id = with_gk4r_admin.entity_id
                        left join with_gk7r on gk.master_id = with_gk7r.master_id
                                               and gk.revision = with_gk7r.revision
                                               and gk.id = with_gk7r.product_id
                                               and gk.entity_id = with_gk7r.entity_id
                        left join with_gk10r on gk.master_id = with_gk10r.master_id
                                                and gk.revision = with_gk10r.revision
                                                and gk.id = with_gk10r.product_id
                                                and gk.entity_id = with_gk10r.entity_id
                        left join with_gk_2_3_r on gk.master_id = with_gk_2_3_r.master_id
                                                   and gk.revision = with_gk_2_3_r.revision
                                                   and gk.id = with_gk_2_3_r.product_id
                                                   and gk.entity_id = with_gk_2_3_r.entity_id
                        left join with_sub_grp on gk.master_id = with_sub_grp.master_id
                                                  and gk.revision = with_sub_grp.revision
                                                  and gk.id = with_sub_grp.product_id
                                                  and gk.entity_id = with_sub_grp.entity_id
                        left join with_pd_grp on gk.master_id = with_pd_grp.master_id
                                                 and gk.revision = with_pd_grp.revision
                                                 and gk.id = with_pd_grp.product_id
                                                 and gk.entity_id = with_pd_grp.entity_id;

                commit;
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : END data load into TEMP_ICSR_PROD_G_K_R_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
            exception
                when others then
                    pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE INSERTING DATA INTO TEMP_ICSR_PROD_G_K_R_AGG_REP_LOAD TABLE '
                                                           || ' '
                                                           || sqlerrm
                                                           || ' '
                                                           || sqlcode
                                                           || ' '
                                                           || dbms_utility.format_error_backtrace, v_db_object, p_entity_id);

                    return;
            end;
        end if;

        if p_enable_evnt_prod_line_import = 1 then
            begin
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : START LOADING data into TEMP_ICSR_PROD_EVNT_G_K_9_I_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
                insert into halo.temp_icsr_prod_evnt_g_k_9_i_agg_rep_load (
                    master_id,
                    revision,
                    product_id,
                    event_id,
                    incident_drug_event_dechallenge,
                    incident_drug_event_rechallenge,
                    incident_drug_event_start_time_interval_d,
                    incident_drug_event_end_time_interval_d,
                    incident_drug_event_assessment_result_determined_d,
                    incident_drug_event_assessment_result_reported_d,
                    incident_drug_event_assessment_result_worsecase_d,
                    incident_drug_event_listedness_primary,
                    incident_drug_event_recur,
                    entity_id
                )
                    with with_gk9i as (
                        select
                            id,
                            main_rec.entity_id,
                            main_rec.master_id,
                            main_rec.revision,
                            product_id,
                            event_id,
                            g_k_9_i_2_r_1,
                            g_k_9_i_2_r_3,
                            g_k_9_i_2_r_listedness,
                            g_k_9_i_3_1a,
                            g_k_9_i_3_1b,
                            g_k_9_i_3_2a,
                            g_k_9_i_3_2b,
                            g_k_9_i_4,
                            ae_rechallenge,
                            ae_dechallenge
                        from
                                 gom_e2br3_g_k_9_i gk9i
                            join halo.dimension_refresh main_rec on main_rec.master_id = gk9i.master_id
                                                                    and main_rec.revision = gk9i.revision
                                                                    and main_rec.entity_id = gk9i.entity_id
                        where
                                main_rec.master_coreprocess = 1
                            and main_rec.entity_id = p_entity_id
                    )

                -- Pre-aggregate assessments split by sponsor/MAH and others to avoid duplication
                    , assessment_split as (
                        select
                            geki.entity_id,
                            geki.master_id,
                            geki.revision,
                            geki.product_id,
                            geki.event_id,
                            listagg(
                                case
                                    when upper(geki.g_k_9_i_2_r_1) in('SPONSOR', 'MAH') then
                                        geki.g_k_9_i_2_r_1
                                        || ': '
                                        || geki.g_k_9_i_2_r_3
                                end,
                                '; ' on overflow truncate '...' without count) within group(
                            order by
                                geki.id
                            ) as sponsor_mah_assessment,
                            listagg(
                                case
                                    when upper(geki.g_k_9_i_2_r_1) not in('SPONSOR', 'MAH') then
                                        geki.g_k_9_i_2_r_1
                                        || ': '
                                        || geki.g_k_9_i_2_r_3
                                end,
                                '; ' on overflow truncate '...' without count) within group(
                            order by
                                geki.id
                            ) as reported_assessment,
                        -- CASE
                        --     WHEN COUNT(CASE WHEN g_k_9_i_2_r_3 IN (SELECT lv_charval2 FROM halo.gom_lv WHERE lv_refid = 524 AND lv_charval1 = 1) THEN 1 ELSE NULL END) > 0
                        --     THEN 'Reasonable possibility'
                        --     ELSE 'No reasonable possibility'
                        -- END AS worsecase_assessment,  --AA This is not according to specs
                            decode(
                                max(
                                    case
                                        when lv.lv_charval2 is not null then
                                            2
                                        when geki.g_k_9_i_2_r_3 is not null then
                                            1
                                        else
                                            0
                                    end
                                ),
                                2,
                                'Reasonable possibility',
                                1,
                                'No reasonable possibility',
                                null
                            ) as worsecase_assessment,  -- AA This is now according to specs
                            listagg(distinct decode(geki.ae_dechallenge, 1, 'Positive', 2, 'Negative',
                                                    3, 'Not Applicable', 4, 'Unknown', null),
                                             '; ' on overflow truncate '...' without count) within group(
                            order by
                                geki.id
                            ) as dechallenge,
                            listagg(distinct decode(geki.ae_rechallenge, 1, 'Positive', 2, 'Negative',
                                                    3, 'Not Applicable', 4, 'Unknown', null),
                                             '; ' on overflow truncate '...' without count) within group(
                            order by
                                geki.id
                            ) as rechallenge
                        from
                            with_gk9i   geki
                            left join halo.gom_lv lv on lv.lv_refid = 524
                                                        and lv.lv_charval1 = 1
                                                        and upper(lv.lv_charval2) = upper(geki.g_k_9_i_2_r_3)  -- AA Added left join to gom_lv to get the list of 'Reasonable possibility' terms
                        group by
                            geki.entity_id,
                            geki.master_id,
                            geki.revision,
                            geki.product_id,
                            geki.event_id
                    )

                -- Precompute listedness primary (single row)
                    , assessment_listedness as (
                        select
                            x.entity_id,
                            x.master_id,
                            x.revision,
                            x.product_id,
                            x.event_id,
                        -- CASE x.g_k_9_i_2_r_listedness
                        --     WHEN '3' THEN 'Unknown'
                        --     WHEN '2' THEN 'Unlisted'
                        --     WHEN '1' THEN 'Listed'
                        --     ELSE NULL
                        -- END AS listedness_primary,  -- AA Commented out
                            case min(decode(x.g_k_9_i_2_r_listedness, '2', 1,  --Unlisted is the priority
                             '1', 2,   -- listed is second priority
                                            '3', 3,   -- Lowest priority            --AA Modified
                                             4))
                                when 1 then
                                    'Unlisted'
                                when 2 then
                                    'Listed'
                                when 3 then
                                    'Unknown'
                                else
                                    null
                            end                                                                              as listedness_primary,  -- AA Modified
                        -- x.g_k_9_i_3_1a || ' ' || x.g_k_9_i_3_1b AS start_time_interval, -- AA Commented out
                            listagg(distinct
                                case
                                    when(x.g_k_9_i_3_1a is null
                                         or x.g_k_9_i_3_1b is null) then
                                        'UNK'
                                    else
                                        x.g_k_9_i_3_1a
                                        || ' '
                                        || x.g_k_9_i_3_1b
                                end, '; ' on overflow truncate '...' without count)                                 as start_time_interval
                                , -- AA Added to handle multiple values
                        -- x.g_k_9_i_3_2a || ' ' || x.g_k_9_i_3_2b AS end_time_interval,
                            listagg(distinct
                                case
                                    when(x.g_k_9_i_3_2a is null
                                         or x.g_k_9_i_3_2b is null) then
                                        'UNK'
                                    else
                                        x.g_k_9_i_3_2a
                                        || ' '
                                        || x.g_k_9_i_3_2b
                                end, '; ' on overflow truncate '...' without count)                                 as end_time_interval
                                , -- AA Added to handle multiple values
                        -- NVL(glv.lv_charval1, '') drug_event_recur -- AA Commented out
                            listagg(distinct glv.lv_charval1, '; ' on overflow truncate '...' without count) as drug_event_recur --AA Modified
                        from 
                        -- (
                        --     SELECT
                        --         entity_id,
                        --         master_id,
                        --         revision,
                        --         product_id,
                        --         event_id,
                        --         g_k_9_i_2_r_listedness,
                        --         g_k_9_i_3_1a,
                        --         g_k_9_i_3_1b,
                        --         g_k_9_i_3_2a,
                        --         g_k_9_i_3_2b,
                        --         g_k_9_i_4,
                        --         ROW_NUMBER() OVER (PARTITION BY entity_id, master_id, revision, product_id, event_id ORDER BY id) AS rn
                        --     FROM with_gk9i
                        -- ) x   --AA Commented out
                            with_gk9i   x  -- AA Modified
                            left join halo.gom_lv glv on glv.lv_refid = 517
                                                         and glv.lv_numval1 = x.g_k_9_i_4
                        group by                                         --AA(Add Group by function)
                            x.entity_id,
                            x.master_id,
                            x.revision,
                            x.product_id,
                            x.event_id
                    -- WHERE x.rn = 1  
                    )

                -- , assessment_datasheet_d AS (
                --     SELECT
                --         gl.master_id, gl.revision, gl.product_id, gl.event_id
                --         LISTAGG(gl.datasheet_name
                --                 || ': '
                --                 || gec_iv.e_i_2_1b
                --                 || ' = '
                --                 || gl.assessment, '; ' ON OVERFLOW TRUNCATE '...' WITHOUT COUNT) 
                --                 WITHIN GROUP (ORDER BY gl.master_id) AS incident_drug_event_assessment_datasheet_d
                --     FROM
                --         halo.gom_event_listedness gl
                --     GROUP BY gl.master_id, gl.revision, gl.product_id, gl.event_id
                -- ) 

                    select
                        sp.master_id,
                        sp.revision,
                        sp.product_id,
                        sp.event_id,
                        sp.dechallenge,
                        sp.rechallenge,
                        li.start_time_interval,
                        li.end_time_interval,
                        sp.sponsor_mah_assessment,
                        sp.reported_assessment,
                        sp.worsecase_assessment,
                        li.listedness_primary,
                        li.drug_event_recur,
                        p_entity_id
                    from
                             assessment_split sp
                        join assessment_listedness li on sp.master_id = li.master_id
                                                         and sp.revision = li.revision
                                                         and sp.product_id = li.product_id
                                                         and sp.event_id = li.event_id;

                commit;
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : END data load into TEMP_ICSR_PROD_EVNT_G_K_9_I_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
            exception
                when others then
                    pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE INSERTING DATA INTO TEMP_ICSR_PROD_EVNT_G_K_9_I_AGG_REP_LOAD TABLE '
                                                           || ' '
                                                           || sqlerrm
                                                           || ' '
                                                           || sqlcode
                                                           || ' '
                                                           || dbms_utility.format_error_backtrace, v_db_object, p_entity_id);

                    return;
            end;

        end if;

        if p_enable_evnt_prod_line_import = 1
        or p_enable_case_per_line_import = 1
        or p_enable_revision_per_line_import = 1 then
            begin
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : START LOADING data into TEMP_ICSR_KEYWORD_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
                insert into halo.temp_icsr_keyword_agg_rep_load (
                    master_id,
                    keyword,
                    keyword_classification,
                    incident_patient_is_pregnant_flag,
                    susar_flag, -- AA need to add in the table
                    entity_id
                )
                    with keyword_data as (
                        select
                            mk.entity_id,
                            mk.master_id,
                            mk.keyword,
                            upper(mk.context) as context
                        from
                            halo.gom_process_master_x_keywords mk
                        where
                            upper(mk.context) in ( 'TAG', 'CLASSIFICATION', 'PREGNANT' )
                            and exists (
                                select
                                    1
                                from
                                    halo.dimension_refresh main_rec
                                where
                                        main_rec.master_coreprocess = 1
                                    and main_rec.master_id = mk.master_id
                                    and main_rec.entity_id = p_entity_id
                            )
                    ), pregnant_flags as (
                        select distinct
                            master_id,
                            entity_id,
                            first_value(keyword)
                            over(partition by master_id
                                 order by
                                     keyword
                            ) as prgnnt_flag
                        from
                            keyword_data
                        where
                            context = 'PREGNANT'
                    ), aggregated_keywords as (
                        select
                            kd.master_id,
                            entity_id,
                            listagg(
                                case
                                    when kd.context = 'TAG' then
                                        kd.keyword
                                end, '; ' on overflow truncate '...' without count) within group(
                            order by
                                kd.keyword
                            )   as tag_keywords,
                            listagg(
                                case
                                    when kd.context = 'CLASSIFICATION' then
                                        kd.keyword
                                end, '; ' on overflow truncate '...' without count) within group(
                            order by
                                kd.keyword
                            )   as classification_keywords,
                            case
                                when max(
                                    case
                                        when kd.context = 'TAG'
                                             and kd.keyword in('SUSAR', 'BLINDED SUSAR') then
                                            1
                                    end
                                ) = 1 then
                                    'SUSAR'
                                else
                                    'Non-SUSAR'
                            end as susar_flag -- AA Added
                        from
                            keyword_data kd
                        group by
                            kd.master_id,
                            entity_id
                    )
                    select
                        ak.master_id,
                        ak.tag_keywords,
                        ak.classification_keywords,
                        ak.susar_flag,
                        pf.prgnnt_flag,
                        ak.entity_id
                    from
                        aggregated_keywords ak
                        left join pregnant_flags      pf on ak.master_id = pf.master_id
                                                       and ak.entity_id = pf.entity_id;

                commit;
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : END data load into TEMP_ICSR_KEYWORD_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
            exception
                when others then
                    pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE INSERTING DATA INTO TEMP_ICSR_KEYWORD_AGG_REP_LOAD TABLE '
                                                           || ' '
                                                           || sqlerrm
                                                           || ' '
                                                           || sqlcode
                                                           || ' '
                                                           || dbms_utility.format_error_backtrace, v_db_object, p_entity_id);

                    return;
            end;
        end if;

        if p_enable_evnt_prod_line_import = 1
        or p_enable_case_per_line_import = 1
        or p_enable_revision_per_line_import = 1 then
            begin
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : START LOADING data into TEMP_ICSR_REC_LVL_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
                insert into halo.temp_icsr_rec_lvl_agg_rep_load (
                    master_id,
                    revision,
                    case_intake_id,
                    affiliate_incident_creation_date_d,
                    incident_patient_death_cause_reported_meddra_code_llt,
                    incident_patient_death_cause_determined_meddra_code_llt,
                    incident_patient_drug_history_reported_drug,
                    incident_patient_medical_history_meddra_code,
                    incident_case_identifier_d,
                    wf_task_instance_completed,
                    wf_task_instance_taskid,
                    wf_task_instance_completedtime,
                    wf_task_instance_dueby,
                    wf_task_instance_login_user_id,
                    wf_task_name,
                    wf_name,
                    incident_study_reg_number_d,
                    product_name_coded_conmed,
                    product_name_coded_interacting,
                    incident_listedness_d,
                    incident_causality_assessment,
                    susar_charval1, -- AA need to delete from the table
                    incident_patient_pregnancy_gestation_period_event_d,
                    incident_linked_report,
                    entity_id
                )
                    with cte_dim_ref as (
                        select
                            entity_id,
                            master_id,
                            revision
                        from
                            halo.dimension_refresh
                        where
                                master_coreprocess = 1
                            and entity_id = p_entity_id
                    ), agg_d as (
                        select
                            main_rec.entity_id,
                            ged.master_id,
                            ged.revision,
                            listagg(d_2_2_1a
                                    || ' '
                                    || lk.lv_charval2, '' on overflow truncate '...' without count) within group(
                            order by
                                ged.id
                            ) as incident_patient_pregnancy_gestation_period_event_d
                        from
                                 halo.gom_e2br3_d ged
                            join cte_dim_ref main_rec on main_rec.master_id = ged.master_id
                                                         and main_rec.revision = ged.revision
                                                         and main_rec.entity_id = ged.entity_id
                            join halo.gom_lv lk on to_char(lk.lv_charval1) = ged.d_2_2_1b
                                                   and lk.lv_refid = 516
                        group by
                            main_rec.entity_id,
                            ged.master_id,
                            ged.revision
                    ), agg_d_9_2_r as (
                        select
                            main_rec.entity_id,
                            gec92r.master_id,
                            gec92r.revision,
                            listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(
                            order by
                                gec92r.id
                            ) as llt_names_d_9_2_r
                        from
                                 halo.gom_e2br3_d_9_2_r gec92r
                            join cte_dim_ref                main_rec on main_rec.master_id = gec92r.master_id
                                                         and main_rec.revision = gec92r.revision
                                                         and main_rec.entity_id = gec92r.entity_id
                            join halo.meddra_low_level_term mllt on mllt.llt_code = gec92r.d_9_2_r_1b
                                                                    and mllt.meddra_version = gec92r.d_9_2_r_1a
                                                                    and mllt.language_code = 'EN'
                        group by
                            main_rec.entity_id,
                            gec92r.master_id,
                            gec92r.revision
                    ), agg_d_9_4_r as (
                        select
                            main_rec.entity_id,
                            gec94r.master_id,
                            gec94r.revision,
                            listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(
                            order by
                                gec94r.id
                            ) as llt_names_d_9_4_r
                        from
                                 halo.gom_e2br3_d_9_4_r gec94r
                            join cte_dim_ref                main_rec on main_rec.master_id = gec94r.master_id
                                                         and main_rec.revision = gec94r.revision
                                                         and main_rec.entity_id = gec94r.entity_id
                            join halo.meddra_low_level_term mllt on mllt.llt_code = gec94r.d_9_4_r_1b
                                                                    and mllt.meddra_version = gec94r.d_9_4_r_1a
                                                                    and mllt.language_code = 'EN'
                        group by
                            main_rec.entity_id,
                            gec94r.master_id,
                            gec94r.revision
                    ), agg_d_8_r as (
                        select
                            main_rec.entity_id,
                            ged81r.master_id,
                            ged81r.revision,
                            listagg(ged81r.d_8_r_1, '; ' on overflow truncate '...' without count) within group(
                            order by
                                ged81r.id
                            ) incident_patient_drug_history_reported_drug
                        from
                                 halo.gom_e2br3_d_8_r ged81r
                            join cte_dim_ref main_rec on main_rec.master_id = ged81r.master_id
                                                         and main_rec.revision = ged81r.revision
                                                         and main_rec.entity_id = ged81r.entity_id
                        group by
                            main_rec.entity_id,
                            ged81r.master_id,
                            ged81r.revision
                    ), agg_d_7_1_r as (
                        select
                            main_rec.entity_id,
                            ged71r_i.master_id,
                            ged71r_i.revision,
                            listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(
                            order by
                                ged71r_i.id
                            ) as incident_patient_medical_history_meddra_code
                        from
                                 halo.gom_e2br3_d_7_1_r ged71r_i
                            join cte_dim_ref                main_rec on main_rec.master_id = ged71r_i.master_id
                                                         and main_rec.revision = ged71r_i.revision
                                                         and main_rec.entity_id = ged71r_i.entity_id
                            join halo.meddra_low_level_term mllt on mllt.llt_code = ged71r_i.d_7_1_r_1b
                                                                    and mllt.meddra_version = ged71r_i.d_7_1_r_1a
                                                                    and mllt.language_code = 'EN'
                        group by
                            main_rec.entity_id,
                            ged71r_i.master_id,
                            ged71r_i.revision
                    ), agg_gpm_link_rec as (
                        select
                            gpm_link_rec.entity_id,
                            gpm_link_rec.linked_master_id as master_id,
                            gpm_link_rec.revision,
                            listagg(distinct gpm_link_rec.master_id, '; ' on overflow truncate '...' without count) within group(
                            order by
                                gpm_link_rec.linked_master_id
                            )                             case_intake_id,
                            listagg(distinct to_char(gme2c.c_1_2, 'DD-MON-YYYY HH24:MI:SS', 'NLS_DATE_LANGUAGE=ENGLISH'),
                                             '; ' on overflow truncate '...' without count) within group(
                            order by
                                gpm_link_rec.linked_master_id
                            )                             as affiliate_incident_creation_date_d
                        from
                            halo.gom_process_master_linked_records gpm_link_rec
                            left join halo.gom_e2br3_c                       gme2c on gpm_link_rec.master_id = gme2c.master_id
                                                                and gpm_link_rec.revision = gme2c.revision -- HLP-15378 
                        where
                            exists (
                                select
                                    gl.lv_numval1
                                from
                                    halo.gom_lv gl
                                where
                                        gl.lv_refid = 111
                                    and ( upper(lv_charval1) like '%FOLLOW-UP CASE%'
                                          or upper(lv_charval1) like '%DUPLICATE CASE%' )
                                    and gl.lv_numval1 = gpm_link_rec.link_type_id
                            )
                            and exists (
                                select
                                    gpm1.master_id
                                from
                                    halo.gom_process_master gpm1
                                where
                                        gpm1.master_coreprocess = 1
                                    and nvl(gpm1.master_deactivated, 0) = 0    --AA Added
                                    and gpm1.current_revision = 1  --AA Added
                                -- AND gpm1.master_id = gpm_link_rec.linked_master_id
                                    and gpm1.master_id = gpm_link_rec.master_id  --AA Corrected
                                    and gpm1.entity_id = p_entity_id
                            )
                        group by
                            gpm_link_rec.entity_id,
                            gpm_link_rec.linked_master_id,
                            gpm_link_rec.revision
                    ), agg_case_identifier as (
                        select
                            main_rec.entity_id,
                            main_rec.master_id,
                            main_rec.revision,
                            listagg(c_1_9_1_r_1
                                    || ': '
                                    || c_1_9_1_r_2, '; ' on overflow truncate '...' without count) within group(
                            order by
                                id
                            ) as incident_case_identifier_d
                        from
                                 halo.gom_e2br3_c_1_9_1_r
                            join cte_dim_ref main_rec on main_rec.master_id = gom_e2br3_c_1_9_1_r.master_id
                                                         and main_rec.revision = gom_e2br3_c_1_9_1_r.revision
                                                         and main_rec.entity_id = gom_e2br3_c_1_9_1_r.entity_id
                        where
                            c_1_9_1_r_2 is not null
                        group by
                            main_rec.entity_id,
                            main_rec.master_id,
                            main_rec.revision
                    ), agg_study_reg_number as (
                        select
                            main_rec.entity_id,
                            gec51r.master_id,
                            gec51r.revision,
                            listagg(c_5_1_r_2
                                    || ': '
                                    || c_5_1_r_1, '; ' on overflow truncate '...' without count) within group(
                            order by
                                gec51r.id
                            ) as incident_study_reg_number_d
                        from
                                 halo.gom_e2br3_c_5_1_r gec51r
                            join cte_dim_ref main_rec on main_rec.master_id = gec51r.master_id
                                                         and main_rec.revision = gec51r.revision
                                                         and main_rec.entity_id = gec51r.entity_id
                        where
                            gec51r.c_5_1_r_1 is not null
                            or gec51r.c_5_1_r_2 is not null
                        group by
                            main_rec.entity_id,
                            gec51r.master_id,
                            gec51r.revision
                    ), agg_product_name_coded as (
                        select
                            main_rec.entity_id,
                            gk.master_id,
                            gk.revision,
                            listagg(
                                case
                                    when gk.g_k_1 = 2 then
                                        mpi.product_name_variation_display
                                end, '; ' on overflow truncate '...' without count) as product_name_coded_conmed,
                            listagg(
                                case
                                    when gk.g_k_1 = 3 then
                                        mpi.product_name_variation_display
                                end, '; ' on overflow truncate '...' without count) as product_name_coded_interacting
                        from
                                 halo.gom_e2br3_g_k gk
                            join cte_dim_ref main_rec on main_rec.master_id = gk.master_id
                                                         and main_rec.revision = gk.revision
                                                         and main_rec.entity_id = gk.entity_id
                            left join (
                                select
                                    pi.product_name_variation_display,
                                    mrt.map_reported_term_id
                                from
                                         mpd_pi pi
                                    join map_reported_term mrt on pi.mpd_pi_id = mrt.mpd_pi_id
                            )           mpi on mpi.map_reported_term_id = gk.map_reported_term_id
                        where
                            gk.g_k_1 in ( 2, 3 )
                        group by
                            main_rec.entity_id,
                            gk.master_id,
                            gk.revision
                    )

                -- Pre-aggregate causality_assessment listedness & susar to avoid duplication
                    , event_cau_ass_susar_listedness as (
                        select
                            main_rec.entity_id,
                            gk9i.master_id,
                            gk9i.revision,
                            decode(
                                nvl(
                                    max(
                                        case
                                            when ggk.id is not null then
                                                    case
                                                        when gk9i.g_k_9_i_2_r_listedness = '3'
                                                             or gk9i.g_k_9_i_2_r_listedness is null then
                                                            0
                                                        when gk9i.g_k_9_i_2_r_listedness = '2' then
                                                            2
                                                        when gk9i.g_k_9_i_2_r_listedness = '1' then
                                                            1
                                                    end
                                        end
                                    ),
                                    0
                                ),
                                1,
                                'LISTED',
                                2,
                                'UNLISTED',
                                'UNKNOWN'
                            ) listedness_d,
                            nvl(
                                max(
                                    case
                                        when upper(gk9i.g_k_9_i_2_r_3) = 'REASONABLE POSSIBILITY' then
                                            1
                                        else
                                            0
                                    end
                                ),
                                0
                            ) causality_assessment,
                            nvl(
                                min(nvl(lv.lv_charval1, 1)),
                                1
                            ) susar_charval1  --AA Modified (need to comment out)
                        from
                                 gom_e2br3_g_k_9_i gk9i
                            join cte_dim_ref        main_rec on main_rec.master_id = gk9i.master_id
                                                         and main_rec.revision = gk9i.revision
                                                         and main_rec.entity_id = gk9i.entity_id
                            left join halo.gom_e2br3_g_k ggk on ggk.g_k_1 = 1
                                                                and ggk.master_id = gk9i.master_id
                                                                and ggk.revision = gk9i.revision
                                                                and ggk.id = gk9i.product_id
                                                                and rownum = 1
                                                                and gk9i.entity_id = ggk.entity_id
                            left join halo.gom_lv        lv on lv.lv_refid = 524
                                                        and upper(lv.lv_charval2) = upper(gk9i.g_k_9_i_2_r_3)
                        group by
                            main_rec.entity_id,
                            gk9i.master_id,
                            gk9i.revision
                    ), agg_c1_10r as (
                        select
                            main_rec.entity_id,
                            gec11.master_id,
                            gec11.revision,
                            listagg(gec11.c_1_10_r, '; ' on overflow truncate '...' without count) within group(
                            order by
                                id
                            ) as incident_linked_report
                        from
                                 halo.gom_e2br3_c_1_10_r gec11
                            join cte_dim_ref main_rec on main_rec.master_id = gec11.master_id
                                                         and main_rec.revision = gec11.revision
                                                         and main_rec.entity_id = gec11.entity_id
                        group by
                            main_rec.entity_id,
                            gec11.master_id,
                            gec11.revision
                    )
                    select
                        main_rec.master_id,
                        main_rec.revision,
                        case_intake_id,
                        affiliate_incident_creation_date_d,
                        d92r.llt_names_d_9_2_r as incident_patient_death_cause_reported_meddra_code_llt,
                        d94r.llt_names_d_9_4_r as incident_patient_death_cause_determined_meddra_code_llt,
                        d8r.incident_patient_drug_history_reported_drug,
                        d71r.incident_patient_medical_history_meddra_code,
                        case_iden.incident_case_identifier_d,
                        wf_task_instance_completed,
                        wf_task_instance_taskid,
                        wf_task_instance_completedtime,
                        wf_task_instance_dueby,
                        wf_task_instance_login_user_id,
                        wf_task_name,
                        wf_name,
                        st_reg_no.incident_study_reg_number_d,
                        apnc.product_name_coded_conmed,
                        apnc.product_name_coded_interacting,
                        ecsl.listedness_d,
                        ecsl.causality_assessment,
                        ecsl.susar_charval1,  --AA Modified (need to be comment out)
                        d.incident_patient_pregnancy_gestation_period_event_d,
                        c1_10r.incident_linked_report,
                        main_rec.entity_id
                    from
                        cte_dim_ref                    main_rec
                        left join agg_c1_10r                     c1_10r on c1_10r.master_id = main_rec.master_id
                                                       and c1_10r.revision = main_rec.revision
                                                       and c1_10r.entity_id = main_rec.entity_id
                        left join agg_d                          d on d.master_id = main_rec.master_id
                                             and d.revision = main_rec.revision
                                             and d.entity_id = main_rec.entity_id
                        left join agg_d_9_2_r                    d92r on d92r.master_id = main_rec.master_id
                                                      and d92r.revision = main_rec.revision
                                                      and d92r.entity_id = main_rec.entity_id
                        left join agg_d_9_4_r                    d94r on d94r.master_id = main_rec.master_id
                                                      and d94r.revision = main_rec.revision
                                                      and d94r.entity_id = main_rec.entity_id
                        left join agg_d_8_r                      d8r on d8r.master_id = main_rec.master_id
                                                   and d8r.revision = main_rec.revision
                                                   and d8r.entity_id = main_rec.entity_id
                        left join agg_d_7_1_r                    d71r on d71r.master_id = main_rec.master_id
                                                      and d71r.revision = main_rec.revision
                                                      and d71r.entity_id = main_rec.entity_id
                        left join agg_gpm_link_rec               link_rec on main_rec.master_id = link_rec.master_id
                                                               and main_rec.revision = link_rec.revision
                                                               and link_rec.entity_id = main_rec.entity_id
                        left join agg_case_identifier            case_iden on main_rec.master_id = case_iden.master_id
                                                                   and main_rec.revision = case_iden.revision
                                                                   and case_iden.entity_id = main_rec.entity_id
                        left join agg_study_reg_number           st_reg_no on main_rec.master_id = st_reg_no.master_id
                                                                    and main_rec.revision = st_reg_no.revision
                                                                    and st_reg_no.entity_id = main_rec.entity_id
                        left join (
                            select
                                wf_task_processrecordid,
                                process_record_revision,
                                wf_task_instance_completed,
                                wf_task_instance_taskid,
                                wf_task_instance_completedtime,
                                wf_task_instance_dueby,
                                wf_task_instance_login_user_id,
                                wf_task_name,
                                wf_name,
                                entity_id
                            from
                                (
                                    select
                                        row_number()
                                        over(partition by wf_task_processrecordid, process_record_revision
                                             order by
                                                 wf_task_instance_id desc nulls last
                                        ) rn,
                                        wf_task_processrecordid,
                                        process_record_revision,
                                        wf_task_instance_completed,
                                        wf_task_instance_taskid,
                                        wf_task_instance_completedtime,
                                        wf_task_instance_dueby,
                                        wf_task_instance_login_user_id,
                                        wf_task.wf_task_name,
                                        wf.wf_name,
                                        main_rec.entity_id
                                    from
                                             halo.gom_wf_task_instance gwti
                                        join halo.gom_wf_tasks wf_task on wf_task.wf_task_id = gwti.wf_task_instance_taskid
                                        join halo.gom_wf       wf on wf.wf_id = wf_task.wf_id
                                        join cte_dim_ref       main_rec on main_rec.master_id = gwti.wf_task_processrecordid
                                                                     and main_rec.revision = gwti.process_record_revision
                                                                     and gwti.entity_id = main_rec.entity_id
                                )
                            where
                                rn = 1
                        )                              task_ins on main_rec.master_id = task_ins.wf_task_processrecordid
                                      and main_rec.revision = task_ins.process_record_revision
                                      and task_ins.entity_id = main_rec.entity_id
                        left join agg_product_name_coded         apnc on main_rec.master_id = apnc.master_id
                                                                 and main_rec.revision = apnc.revision
                                                                 and apnc.entity_id = main_rec.entity_id
                        left join event_cau_ass_susar_listedness ecsl on main_rec.master_id = ecsl.master_id
                                                                         and main_rec.revision = ecsl.revision
                                                                         and ecsl.entity_id = main_rec.entity_id;

                commit;
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : END data load into TEMP_ICSR_REC_LVL_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
            exception
                when others then
                    pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE INSERTING DATA INTO TEMP_ICSR_REC_LVL_AGG_REP_LOAD TABLE '
                                                           || ' '
                                                           || sqlerrm
                                                           || ' '
                                                           || sqlcode
                                                           || ' '
                                                           || dbms_utility.format_error_backtrace, v_db_object, p_entity_id);

                    return;
            end;
        end if;

        if p_enable_case_per_line_import = 1
        or p_enable_activities_per_line_import = 1
        or p_enable_revision_per_line_import = 1 then
            begin
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : START LOADING data into TEMP_ICSR_CASE_EVNT_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
                insert into halo.temp_icsr_case_evnt_agg_rep_load (
                    master_id,
                    revision,
                    incident_event_meddra_soc_d,
                    total_outcome,
                    total_event,
                    incident_event_meddra_pt_d,
                    incident_event_country_occurred,
                    incident_event_intensity,
                    incident_event_as_reported_d,
                    fatal_lt_events_pt_d,
                    event_seriousness_pt_d1,
                    event_serious_pt_d1,
                    event_nonserious_pt_d1,
                    incident_event_meddra_llt_d,
                    fatal_lt_events_llt_d,
                    event_seriousness_d1,
                    events_serious_d1,
                    events_nonserious_d1,
                    incident_event_outcome_d,
                    incident_event_medical_confirmation_d,
                    incident_seriousness,
                    incident_seriousness_fatal_life_threatening_d,
                    incident_seriousness_d1,
                    max_e_i_5,
                    incident_event_start_date_d,
                    entity_id
                )
                    with cte_e2br3_e as (
                        select
                            main_rec.entity_id,
                            e.id event_id,
                            e.master_id,
                            e.revision,
                            seq_num,
                            sort_order,
                            e_i_9,
                            e_i_8,
                            e_i_7,
                            e_i_5,
                            e_i_4,
                            e_i_intensity,
                            e_i_1_2,
                            e_i_3_2a,
                            e_i_3_2b,
                            e_i_3_2c,
                            e_i_3_2d,
                            e_i_3_2e,
                            e_i_3_2f,
                            e_i_2_1b,
                            e_i_2_1a,
                            e_i_2_1b_soc_code,
                            e_i_2_1b_pt_code
                        from
                                 halo.gom_e2br3_e e
                            join halo.dimension_refresh main_rec on main_rec.master_id = e.master_id
                                                                    and main_rec.revision = e.revision
                                                                    and main_rec.entity_id = e.entity_id
                        where
                                main_rec.master_coreprocess = 1
                            and main_rec.entity_id = p_entity_id
                    ), cte_agg_e2br3_e as (
                        select
                            e2br3_e.entity_id,
                            e2br3_e.master_id,
                            e2br3_e.revision,
                            listagg(mst.soc_name, '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.sort_order
                            )                       as incident_event_meddra_soc_d,
                            sum(
                                case
                                    when e2br3_e.e_i_7 in(5, 4, 1) then
                                        1
                                    else
                                        0
                                end
                            )                       total_outcome,
                            count(e2br3_e.event_id) total_event,
                            listagg(mpt.pt_name, '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.sort_order
                            )                       as incident_event_meddra_pt_d,
                            listagg(distinct lv_ei9.lv_charval1, '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.seq_num
                            )                       as incident_event_country_occurred,
                            listagg(
                                case
                                    when e2br3_e.e_i_intensity is not null then
                                        e2br3_e.e_i_intensity
                                    else
                                        ''
                                end, '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.sort_order
                            )                       as incident_event_intensity,
                            listagg(e2br3_e.e_i_1_2, '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.sort_order
                            )                       as incident_event_as_reported_d,
                            listagg(
                                case
                                    when upper(e2br3_e.e_i_3_2a) = 'TRUE'
                                         or upper(e2br3_e.e_i_3_2b) = 'TRUE' then
                                        mpt.pt_name
                                    else
                                        ''
                                end,
                                '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.sort_order
                            )                       as fatal_lt_events_pt_d,
                            listagg(mpt.pt_name
                                    || ': '
                                    ||
                                    case
                                        when upper(e_i_3_2a) = 'TRUE'
                                             or upper(e_i_3_2b) = 'TRUE'
                                             or upper(e_i_3_2c) = 'TRUE'
                                             or upper(e_i_3_2d) = 'TRUE'
                                             or upper(e_i_3_2e) = 'TRUE'
                                             or upper(e_i_3_2f) = 'TRUE' then
                                            'YES'
                                        else
                                            'NO'
                                    end,
                                    '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.sort_order
                            )                       as event_seriousness_pt_d1,
                            listagg(
                                case
                                    when upper(e_i_3_2a) = 'TRUE'
                                         or upper(e_i_3_2b) = 'TRUE'
                                         or upper(e_i_3_2c) = 'TRUE'
                                         or upper(e_i_3_2d) = 'TRUE'
                                         or upper(e_i_3_2e) = 'TRUE'
                                         or upper(e_i_3_2f) = 'TRUE' then
                                        mpt.pt_name
                                end,
                                '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.sort_order
                            )                       as event_serious_pt_d1,
                            listagg(
                                case
                                    when(upper(e_i_3_2a) is null
                                         or upper(e_i_3_2a) = 'NI'
                                         or upper(e_i_3_2a) = 'FALSE')
                                        and(upper(e_i_3_2b) is null
                                            or upper(e_i_3_2b) = 'NI'
                                            or upper(e_i_3_2b) = 'FALSE')
                                        and(upper(e_i_3_2c) is null
                                            or upper(e_i_3_2c) = 'NI'
                                            or upper(e_i_3_2c) = 'FALSE')
                                        and(upper(e_i_3_2d) is null
                                            or upper(e_i_3_2d) = 'NI'
                                            or upper(e_i_3_2d) = 'FALSE')
                                        and(upper(e_i_3_2e) is null
                                            or upper(e_i_3_2e) = 'NI'
                                            or upper(e_i_3_2e) = 'FALSE')
                                        and(upper(e_i_3_2f) is null
                                            or upper(e_i_3_2f) = 'NI'
                                            or upper(e_i_3_2f) = 'FALSE') then
                                        mpt.pt_name
                                end,
                                '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.sort_order
                            )                       as event_nonserious_pt_d1,
                            listagg(mllt.llt_name, '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.sort_order
                            )                       as incident_event_meddra_llt_d,
                            listagg(
                                case
                                    when upper(e2br3_e.e_i_3_2a) = 'TRUE'
                                         or upper(e2br3_e.e_i_3_2b) = 'TRUE' then
                                        mllt.llt_name
                                    else
                                        ''
                                end,
                                '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.sort_order
                            )                       as fatal_lt_events_llt_d,
                            listagg(mllt.llt_name
                                    || ': '
                                    ||
                                    case
                                        when upper(e_i_3_2a) = 'TRUE'
                                             or upper(e_i_3_2b) = 'TRUE'
                                             or upper(e_i_3_2c) = 'TRUE'
                                             or upper(e_i_3_2d) = 'TRUE'
                                             or upper(e_i_3_2e) = 'TRUE'
                                             or upper(e_i_3_2f) = 'TRUE' then
                                            'YES'
                                        else
                                            'NO'
                                    end,
                                    '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.sort_order
                            )                       as event_seriousness_d1,
                            listagg(
                                case
                                    when upper(e_i_3_2a) = 'TRUE'
                                         or upper(e_i_3_2b) = 'TRUE'
                                         or upper(e_i_3_2c) = 'TRUE'
                                         or upper(e_i_3_2d) = 'TRUE'
                                         or upper(e_i_3_2e) = 'TRUE'
                                         or upper(e_i_3_2f) = 'TRUE' then
                                        mllt.llt_name
                                end,
                                '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.sort_order
                            )                       as events_serious_d1,
                            listagg(
                                case
                                    when(upper(e_i_3_2a) is null
                                         or upper(e_i_3_2a) = 'NI'
                                         or upper(e_i_3_2a) = 'FALSE')
                                        and(upper(e_i_3_2b) is null
                                            or upper(e_i_3_2b) = 'NI'
                                            or upper(e_i_3_2b) = 'FALSE')
                                        and(upper(e_i_3_2c) is null
                                            or upper(e_i_3_2c) = 'NI'
                                            or upper(e_i_3_2c) = 'FALSE')
                                        and(upper(e_i_3_2d) is null
                                            or upper(e_i_3_2d) = 'NI'
                                            or upper(e_i_3_2d) = 'FALSE')
                                        and(upper(e_i_3_2e) is null
                                            or upper(e_i_3_2e) = 'NI'
                                            or upper(e_i_3_2e) = 'FALSE')
                                        and(upper(e_i_3_2f) is null
                                            or upper(e_i_3_2f) = 'NI'
                                            or upper(e_i_3_2f) = 'FALSE') then
                                        mllt.llt_name
                                end,
                                '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.sort_order
                            )                       as events_nonserious_d1,
                            listagg(
                                case
                                    when mllt.llt_name is not null
                                         and lv_ei7.lv_charval1 is not null then
                                        mllt.llt_name
                                        || ': '
                                        || lv_ei7.lv_charval1
                                    else
                                        ''
                                end, '; ' on overflow truncate '...' without count) within group(
                            order by
                                e2br3_e.sort_order
                            )                       as incident_event_outcome_d,
                            max(
                                case
                                    when upper(e2br3_e.e_i_8) = 'TRUE' then
                                        1
                                    else
                                        0
                                end
                            )                       as incident_event_medical_confirmation_d,
                            max(
                                case
                                    when upper(e2br3_e.e_i_3_2a) = 'TRUE' then
                                        1
                                    when upper(e2br3_e.e_i_3_2b) = 'TRUE' then
                                        1
                                    when upper(e2br3_e.e_i_3_2c) = 'TRUE' then
                                        1
                                    when upper(e2br3_e.e_i_3_2d) = 'TRUE' then
                                        1
                                    when upper(e2br3_e.e_i_3_2e) = 'TRUE' then
                                        1
                                    when upper(e2br3_e.e_i_3_2f) = 'TRUE' then
                                        1
                                    else
                                        0
                                end
                            )                       as incident_seriousness,
                            max(
                                case
                                    when upper(e2br3_e.e_i_3_2a) = 'TRUE' then
                                        1
                                    when upper(e2br3_e.e_i_3_2b) = 'TRUE' then
                                        1
                                    else
                                        0
                                end
                            )                       as incident_seriousness_fatal_life_threatening_d,
                            max(
                                case
                                    when upper(e2br3_e.e_i_3_2a) = 'TRUE' then
                                        2
                                    when upper(e2br3_e.e_i_3_2b) = 'TRUE' then
                                        2
                                    when upper(e2br3_e.e_i_3_2c) = 'TRUE' then
                                        1
                                    when upper(e2br3_e.e_i_3_2d) = 'TRUE' then
                                        1
                                    when upper(e2br3_e.e_i_3_2e) = 'TRUE' then
                                        1
                                    when upper(e2br3_e.e_i_3_2f) = 'TRUE' then
                                        1
                                    else
                                        0
                                end
                            )                       as incident_seriousness_d1,
                            max(
                                case
                                    when regexp_like(e2br3_e.e_i_5,
                                                     '^[[:digit:]]+$')
                                         and upper(e2br3_e.e_i_5) not in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                         'NASK', 'NINF', 'PINF') then
                                            case
                                                when length(e2br3_e.e_i_5) = 8  then
                                                    to_char(to_date(e2br3_e.e_i_5, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                when length(e2br3_e.e_i_5) = 14 then
                                                    to_char(to_date(e2br3_e.e_i_5, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY HH24:MI:SS')
                                                when length(e2br3_e.e_i_5) = 6  then
                                                    to_char(to_date(e2br3_e.e_i_5
                                                                    || '01', 'YYYYMMDD'), 'MON-YYYY')
                                                when length(e2br3_e.e_i_5) = 4  then
                                                    to_char(to_date(e2br3_e.e_i_5
                                                                    || '0101', 'YYYYMMDD'), 'YYYY')
                                            end
                                    else
                                        null
                                end
                            ) keep(dense_rank last order by
                                case
                                    when regexp_like(e2br3_e.e_i_5,
                                                     '^[[:digit:]]+$')
                                         and upper(e2br3_e.e_i_5) not in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                         'NASK', 'NINF', 'PINF') then
                                            case
                                                when length(e2br3_e.e_i_5) = 8  then
                                                    to_date(e2br3_e.e_i_5, 'YYYYMMDD')
                                                when length(e2br3_e.e_i_5) = 14 then
                                                    to_date(substr(e2br3_e.e_i_5, 1, 8),
                                                            'YYYYMMDD')
                                                when length(e2br3_e.e_i_5) = 6  then
                                                    to_date(e2br3_e.e_i_5 || '01', 'YYYYMMDD')
                                                when length(e2br3_e.e_i_5) = 4  then
                                                    to_date(e2br3_e.e_i_5 || '0101', 'YYYYMMDD')
                                            end
                                    else
                                        null
                                end
                            )                       as max_e_i_5,
                            min(
                                case
                                    when regexp_like(e2br3_e.e_i_4,
                                                     '^[[:digit:]]+$')
                                         and upper(e2br3_e.e_i_4) not in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                         'NASK', 'NINF', 'PINF') then
                                            case
                                                when length(e2br3_e.e_i_4) = 8  then
                                                    to_char(to_date(e2br3_e.e_i_4, 'YYYYMMDD'), 'DD-MON-YYYY')
                                                when length(e2br3_e.e_i_4) = 14 then
                                                    to_char(to_date(e2br3_e.e_i_4, 'YYYYMMDDHH24MISS'), 'DD-MON-YYYY hh24:MI:SS')
                                                when length(e2br3_e.e_i_4) = 6  then
                                           -- to_char(TO_DATE(e2br3_e.e_i_4, 'YYYYMM'),'MON-YYYY')
                                                    to_char(to_date(e2br3_e.e_i_4
                                                                    || '01', 'YYYYMMDD'), 'MON-YYYY')
                                                when length(e2br3_e.e_i_4) = 4  then
                                            --to_char(TO_DATE(e2br3_e.e_i_4, 'YYYY'),'YYYY')
                                                    to_char(to_date(e2br3_e.e_i_4
                                                                    || '0101', 'YYYYMMDD'), 'YYYY')
                                            end
                                    else
                                        null
                                end
                            ) keep(dense_rank first order by
                                case
                                    when regexp_like(e2br3_e.e_i_4,
                                                     '^[[:digit:]]+$')
                                         and upper(e2br3_e.e_i_4) not in('NI', 'MSK', 'UNK', 'NA', 'ASKU',
                                                                         'NASK', 'NINF', 'PINF') then
                                            case
                                                when length(e2br3_e.e_i_4) = 8  then
                                                    to_date(e2br3_e.e_i_4, 'YYYYMMDD')
                                                when length(e2br3_e.e_i_4) = 14 then
                                                    to_date(substr(e2br3_e.e_i_4, 1, 8),
                                                            'YYYYMMDD')
                                                when length(e2br3_e.e_i_4) = 6  then
                                                    to_date(e2br3_e.e_i_4 || '01', 'YYYYMMDD')
                                                when length(e2br3_e.e_i_4) = 4  then
                                                    to_date(e2br3_e.e_i_4 || '0101', 'YYYYMMDD')
                                            end
                                    else
                                        null
                                end
                            )                       as incident_event_start_date_d
                        from
                            cte_e2br3_e                e2br3_e
                            left join halo.meddra_low_level_term mllt on e2br3_e.e_i_2_1b = mllt.llt_code
                                                                         and e2br3_e.e_i_2_1a = mllt.meddra_version
                                                                         and mllt.language_code = 'EN'
                            left join halo.meddra_soc_term       mst on mst.soc_code = e2br3_e.e_i_2_1b_soc_code
                                                                  and mst.meddra_version = e2br3_e.e_i_2_1a
                                                                  and mst.language_code = 'EN'
                            left join halo.meddra_pref_term      mpt on mpt.pt_code = e2br3_e.e_i_2_1b_pt_code
                                                                   and mpt.meddra_version = e2br3_e.e_i_2_1a
                                                                   and mpt.language_code = 'EN'
                            left join halo.gom_lv                lv_ei9 on lv_ei9.lv_charval2 = e2br3_e.e_i_9
                                                            and lv_ei9.lv_refid = 1
                            left join halo.gom_lv                lv_ei7 on lv_ei7.lv_numval1 = e2br3_e.e_i_7
                                                            and lv_ei7.lv_refid = 519
                        group by
                            e2br3_e.entity_id,
                            e2br3_e.master_id,
                            e2br3_e.revision
                    )
                    select
                        master_id,
                        revision,
                        incident_event_meddra_soc_d,
                        total_outcome,
                        total_event,
                        incident_event_meddra_pt_d,
                        incident_event_country_occurred,
                        incident_event_intensity,
                        incident_event_as_reported_d,
                        fatal_lt_events_pt_d,
                        event_seriousness_pt_d1,
                        event_serious_pt_d1,
                        event_nonserious_pt_d1,
                        incident_event_meddra_llt_d,
                        fatal_lt_events_llt_d,
                        event_seriousness_d1,
                        events_serious_d1,
                        events_nonserious_d1,
                        incident_event_outcome_d,
                        case
                            when nvl(incident_event_medical_confirmation_d, 0) = 1 then
                                'Yes'
                            else
                                'No'
                        end as incident_event_medical_confirmation_d,
                        case
                            when nvl(incident_seriousness, 0) = 1 then
                                'Yes'
                            else
                                'No'
                        end as incident_seriousness,
                        case
                            when nvl(incident_seriousness_fatal_life_threatening_d, 0) = 1 then
                                'Yes'
                            else
                                'No'
                        end as incident_seriousness_fatal_life_threatening_d,
                        decode(
                            nvl(incident_seriousness_d1, 0),
                            2,
                            'SERIOUS (F-LT)',
                            1,
                            'SERIOUS (NON-F-LT)',
                            'NON-SERIOUS'
                        )   as incident_seriousness_d1,
                        max_e_i_5,
                        incident_event_start_date_d,
                        entity_id
                    from
                        cte_agg_e2br3_e;

                commit;
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : END data load into TEMP_ICSR_CASE_EVNT_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
            exception
                when others then
                    pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE INSERTING DATA INTO TEMP_ICSR_CASE_EVNT_AGG_REP_LOAD TABLE '
                                                           || ' '
                                                           || sqlerrm
                                                           || ' '
                                                           || sqlcode
                                                           || ' '
                                                           || dbms_utility.format_error_backtrace, v_db_object, p_entity_id);

                    return;
            end;
        end if;

        if p_enable_case_per_line_import = 1
        or p_enable_revision_per_line_import = 1 then
            begin
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : START LOADING data into TEMP_ICSR_CASE_PROD_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
                insert into halo.temp_icsr_case_prod_agg_rep_load (
                    master_id,
                    revision,
                    incident_drug_dose_cumulative_d,
                    incident_drug_reported_name_other_suspect_d,
                    incident_drug_coded_title_other_suspect_d,
                    incident_drug_coded_title_conmeds_d,
                    incident_drug_coded_title_interacting_d,
                    incident_drug_coded_title_notadmin_d,
                    entity_id
                )
                    with cte_dim_ref as (
                        select
                            entity_id,
                            master_id,
                            revision
                        from
                            halo.dimension_refresh
                        where
                                master_coreprocess = 1
                            and entity_id = p_entity_id
                    ), with_iddc as (
                        select
                            main_rec.entity_id,
                            main_rec.master_id,
                            main_rec.revision,
                            listagg(distinct
                                case
                                    when ge23gk_i.g_k_5b is not null then
                                        ge23gk_i.g_k_5a
                                        || ' '
                                        || ge23gk_i.g_k_5b
                                    else
                                        ''
                                end, '' on overflow truncate '...' without count) as incident_drug_dose_cumulative_d
                        from
                                 cte_dim_ref main_rec
                            join halo.gom_e2br3_g_k ge23gk_i on main_rec.master_id = ge23gk_i.master_id
                                                                and main_rec.revision = ge23gk_i.revision
                                                                and main_rec.entity_id = ge23gk_i.entity_id
                        where
                                ge23gk_i.sort_order = 1
                            and ge23gk_i.g_k_1 = 1
                        group by
                            main_rec.entity_id,
                            main_rec.master_id,
                            main_rec.revision
                    ), with_idros as (
                        select
                            main_rec.entity_id,
                            main_rec.master_id,
                            main_rec.revision,
                            listagg(gegk_i.g_k_2_2, '; ' on overflow truncate '...' without count) within group(
                            order by
                                gegk_i.seq_num
                            ) as incident_drug_reported_name_other_suspect_d
                        from
                                 cte_dim_ref main_rec
                            join halo.gom_e2br3_g_k gegk_i on main_rec.master_id = gegk_i.master_id
                                                              and main_rec.revision = gegk_i.revision
                                                              and main_rec.entity_id = gegk_i.entity_id
                        where
                                gegk_i.sort_order != 1
                            and gegk_i.g_k_1 = 1
                        group by
                            main_rec.entity_id,
                            main_rec.master_id,
                            main_rec.revision
                    ), data_gk_mpdpi as (
                        select
                            main_rec.entity_id,
                            main_rec.master_id,
                            main_rec.revision,
                            listagg(
                                case
                                    when gegk_i.g_k_1 = 1
                                         and gegk_i.sort_order != 1 then
                                        pi.product_name_variation_display
                                end, '; ' on overflow truncate '...' without count) as incident_drug_coded_title_other_suspect_d,
                            listagg(
                                case
                                    when gegk_i.g_k_1 = 2 then
                                        pi.product_name_variation_display
                                end, '; ' on overflow truncate '...' without count) as incident_drug_coded_title_conmeds_d,
                            listagg(
                                case
                                    when gegk_i.g_k_1 = 3 then
                                        pi.product_name_variation_display
                                end, '; ' on overflow truncate '...' without count) as incident_drug_coded_title_interacting_d,
                            listagg(
                                case
                                    when gegk_i.g_k_1 = 4
                                         and gegk_i.sort_order != 1 then
                                        pi.product_name_variation_display
                                end, '; ' on overflow truncate '...' without count) as incident_drug_coded_title_notadmin_d
                        from
                                 cte_dim_ref main_rec
                            join halo.gom_e2br3_g_k     gegk_i on main_rec.master_id = gegk_i.master_id
                                                              and main_rec.revision = gegk_i.revision
                                                              and main_rec.entity_id = gegk_i.entity_id
                            left join halo.map_reported_term m on m.map_reported_term_id = gegk_i.map_reported_term_id
                            left join halo.mpd_pi            pi on m.mpd_pi_id = pi.mpd_pi_id
                        group by
                            main_rec.entity_id,
                            main_rec.master_id,
                            main_rec.revision
                    )
                    select
                        main_rec.master_id,
                        main_rec.revision,
                        wdc.incident_drug_dose_cumulative_d,
                        wid.incident_drug_reported_name_other_suspect_d,
                        dgmp.incident_drug_coded_title_other_suspect_d,
                        dgmp.incident_drug_coded_title_conmeds_d,
                        dgmp.incident_drug_coded_title_interacting_d,
                        dgmp.incident_drug_coded_title_notadmin_d,
                        main_rec.entity_id
                    from
                        cte_dim_ref   main_rec
                        left join with_iddc     wdc on main_rec.master_id = wdc.master_id
                                                   and main_rec.revision = wdc.revision
                                                   and main_rec.entity_id = wdc.entity_id
                        left join with_idros    wid on main_rec.master_id = wid.master_id
                                                    and main_rec.revision = wid.revision
                                                    and main_rec.entity_id = wid.entity_id
                        left join data_gk_mpdpi dgmp on main_rec.master_id = dgmp.master_id
                                                        and main_rec.revision = dgmp.revision
                                                        and main_rec.entity_id = dgmp.entity_id;

                commit;
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : END data load into TEMP_ICSR_CASE_PROD_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
            exception
                when others then
                    pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE INSERTING DATA INTO TEMP_ICSR_CASE_PROD_AGG_REP_LOAD TABLE '
                                                           || ' '
                                                           || sqlerrm
                                                           || ' '
                                                           || sqlcode
                                                           || ' '
                                                           || dbms_utility.format_error_backtrace, v_db_object, p_entity_id);

                    return;
            end;
        end if;

        ----- WHODD data load -------------
        if p_enable_evnt_prod_line_import = 1
        or p_enable_case_per_line_import = 1 then
            begin
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : START LOADING data into halo.TEMP_ICSR_WHODD_DATA_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
                insert into halo.temp_icsr_whodd_data_agg_rep_load (
                    master_id,
                    revision,
                    entity_id,
                    id,
                    whodrug_code,
                    whodrug_name,
                    whodrug_type,
                    whodrug_name_os,
                    whodrug_name_cmd,
                    whodrug_name_int,
                    whodrug_name_nad
                )
                    with cte_whodd as (
                        select
                            gk1.master_id,
                            gk1.revision,
                            gk1.entity_id,
                            gk1.id,
                            gk1.g_k_1,
                            gk1.sort_order,
--                        gk.whodrug_id 
                            gk.whodd_drug_code as whodrug_code,
                            wcf.drug_name      as whodrug_name,
                            wpt.prd_text       as whodrug_type
                        from
                                 halo.dimension_refresh dr
                            join halo.gom_e2br3_g_k     gk1 on dr.master_id = gk1.master_id
                                                           and dr.revision = gk1.revision
                                                           and dr.entity_id = gk1.entity_id
                            join halo.map_reported_term gk on gk1.map_reported_term_id = gk.map_reported_term_id
                            join halo.whodd_c_full      wcf on ( gk.whodd_drug_code = wcf.drug_record_num
                                                            and wcf.drug_code_l2 is null )
                                                          or ( gk.whodd_drug_code = wcf.drug_code_l2
                                                               and wcf.drug_code_l3 is null )
                                                          or ( gk.whodd_drug_code = wcf.drug_code_l3
                                                               and wcf.drug_code_l4 is null )
                                                          or ( gk.whodd_drug_code = wcf.drug_code_l4
                                                               and wcf.drug_code_l5 is null )
                                                          or ( gk.whodd_drug_code = wcf.drug_code_l5 )
                            join halo.whodd_c_version   wcv on wcv.whodd_c_version_id = wcf.whodd_c_version_id
                                                             and wcv.short_version = gk.whodd_version
                            left join halo.whodd_c_prod_type wpt on wpt.prd_type_id = wcf.product_type
                                                                    and wpt.whodd_c_version_id = wcf.whodd_c_version_id
                                                                    and wpt.language_code = 'EN'
                        where
                                wcv.language_code = 'EN'
                            and dr.master_coreprocess = 1
                            and dr.entity_id = p_entity_id
                    ), temp_whodrug_name_os as (
                        select
                            master_id,
                            revision,
                            entity_id,
                            listagg(whodrug_name
                                    || '('
                                    || whodrug_code
                                    || ')', ';') as whodrug_name_os
                        from
                            cte_whodd
                        where
                                g_k_1 = 1
                            and sort_order <> 1
                        group by
                            master_id,
                            revision,
                            entity_id
                    ), temp_whodrug_name_cmd as (
                        select
                            master_id,
                            revision,
                            entity_id,
                            listagg(whodrug_name
                                    || '('
                                    || whodrug_code
                                    || ')', ';') as whodrug_name_cmd
                        from
                            cte_whodd
                        where
                            g_k_1 = 2
                        group by
                            master_id,
                            revision,
                            entity_id
                    ), temp_whodrug_name_int as (
                        select
                            master_id,
                            revision,
                            entity_id,
                            listagg(whodrug_name
                                    || '('
                                    || whodrug_code
                                    || ')', ';') as whodrug_name_int
                        from
                            cte_whodd
                        where
                            g_k_1 = 3
                        group by
                            master_id,
                            revision,
                            entity_id
                    ), temp_whodrug_name_nad as (
                        select
                            master_id,
                            revision,
                            entity_id,
                            listagg(whodrug_name
                                    || '('
                                    || whodrug_code
                                    || ')', ';') as whodrug_name_nad
                        from
                            cte_whodd
                        where
                            g_k_1 = 4
                        group by
                            master_id,
                            revision,
                            entity_id
                    )
                    select
                        wt.master_id,
                        wt.revision,
                        wt.entity_id,
                        wt.id,
                        wt.whodrug_code,
                        wt.whodrug_name,
                        wt.whodrug_type,
                        twno.whodrug_name_os,
                        twnc.whodrug_name_cmd,
                        twni.whodrug_name_int,
                        twnn.whodrug_name_nad
                    from
                        cte_whodd             wt
                        left join temp_whodrug_name_os  twno on twno.master_id = wt.master_id
                                                               and twno.revision = wt.revision
                                                               and twno.entity_id = wt.entity_id
                        left join temp_whodrug_name_cmd twnc on twnc.master_id = wt.master_id
                                                                and twnc.revision = wt.revision
                                                                and twnc.entity_id = wt.entity_id
                        left join temp_whodrug_name_int twni on twni.master_id = wt.master_id
                                                                and twni.revision = wt.revision
                                                                and twni.entity_id = wt.entity_id
                        left join temp_whodrug_name_nad twnn on twnn.master_id = wt.master_id
                                                                and twnn.revision = wt.revision
                                                                and twnn.entity_id = wt.entity_id;

                commit;
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : END data load into halo.TEMP_ICSR_WHODD_DATA_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
            exception
                when others then
                    pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE INSERTING DATA INTO halo.TEMP_ICSR_WHODD_DATA_AGG_REP_LOAD TABLE '
                                                           || ' '
                                                           || sqlerrm
                                                           || ' '
                                                           || sqlcode
                                                           || ' '
                                                           || dbms_utility.format_error_backtrace, v_db_object, p_entity_id);

                    return;
            end;
        end if;
        -------------------------

        ---- ATC data load ----------
        if p_enable_evnt_prod_line_import = 1
        or p_enable_case_per_line_import = 1 then
            begin
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : START LOADING data into halo.TEMP_ICSR_ATC_DATA_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
                insert into halo.temp_icsr_atc_data_agg_rep_load (
                    drug_code_l5,
                    whodd_c_version_id,
                    entity_id,
                    whodrug_version,
                    atc_code,
                    atc_text,
                    map_reported_term_id
                )
                    with cte_atc as (
                        select
                            gk.master_id,
                            gk.revision,
                            gk.entity_id,
--                                gk.whodrug_id,
--                                gk.whodrug_version,
                            m.whodd_drug_code whodrug_id,
                            m.whodd_version   whodrug_version,
                            wc.whodd_c_version_id,
                            gk.map_reported_term_id
                        from
                                 gom_e2br3_g_k gk
                            join halo.map_reported_term m on gk.map_reported_term_id = m.map_reported_term_id
                            join whodd_c_version        wc on m.whodd_version = wc.short_version
--                                wc ON gk.whodrug_version = wc.short_version
                                                       and wc.language_code = 'EN'
--                                JOIN halo.dimension_refresh dr ON dr.master_id = gk.master_id
--                                                                  AND dr.revision = gk.revision
--                                                                  AND dr.entity_id = gk.entity_id
                    ), cte_data as (
                        select
                            mp.drug_code_l5,
                            mp.whodd_c_version_id,
                            gk.entity_id,
                            gk.whodrug_version,
                            a.atc_code,
                            a.atc_text,
                            whodd_c_atc_id,
                            gk.map_reported_term_id
                        from
                            cte_atc               gk
                            left join halo.whodd_c_med_prod mp on gk.whodrug_id = mp.drug_code_l5
                                                                  and gk.whodd_c_version_id = mp.whodd_c_version_id
                                                                  and mp.language_code = 'EN'
                            left join halo.whodd_c_thg_grp  g on mp.med_prod_id = g.med_prod_id
                                                                and mp.whodd_c_version_id = g.whodd_c_version_id
                                                                and g.language_code = 'EN'
                            left join halo.whodd_c_atc      a on g.atc_code = a.atc_code
                                                            and g.whodd_c_version_id = a.whodd_c_version_id
                                                            and a.language_code = 'EN'
                        union
                        select
                            mp.drug_code_l4,
                            mp.whodd_c_version_id,
                            gk.entity_id,
                            gk.whodrug_version,
                            a.atc_code,
                            a.atc_text,
                            whodd_c_atc_id,
                            gk.map_reported_term_id
                        from
                            cte_atc               gk
                            left join halo.whodd_c_med_prod mp on gk.whodrug_id = mp.drug_code_l4
                                                                  and gk.whodd_c_version_id = mp.whodd_c_version_id
                                                                  and mp.language_code = 'EN'
                            left join halo.whodd_c_thg_grp  g on mp.med_prod_id = g.med_prod_id
                                                                and mp.whodd_c_version_id = g.whodd_c_version_id
                            left join halo.whodd_c_atc      a on g.atc_code = a.atc_code
                                                            and g.whodd_c_version_id = a.whodd_c_version_id
                                                            and a.language_code = 'EN'
                        union
                        select
                            mp.drug_code_l3,
                            mp.whodd_c_version_id,
                            gk.entity_id,
                            gk.whodrug_version,
                            a.atc_code,
                            a.atc_text,
                            whodd_c_atc_id,
                            gk.map_reported_term_id
                        from
                            cte_atc               gk
                            left join halo.whodd_c_med_prod mp on gk.whodrug_id = mp.drug_code_l3
                                                                  and gk.whodd_c_version_id = mp.whodd_c_version_id
                                                                  and mp.language_code = 'EN'
                            left join halo.whodd_c_thg_grp  g on mp.med_prod_id = g.med_prod_id
                                                                and mp.whodd_c_version_id = g.whodd_c_version_id
                            left join halo.whodd_c_atc      a on g.atc_code = a.atc_code
                                                            and g.whodd_c_version_id = a.whodd_c_version_id
                                                            and a.language_code = 'EN'
                    )
                    select
                        drug_code_l5,
                        whodd_c_version_id,
                        entity_id,
                        whodrug_version,
                        listagg(atc_code, '; ' on overflow truncate) within group(
                        order by
                            whodd_c_atc_id asc
                        ) as atc_code,
                        listagg(atc_text, '; ' on overflow truncate) within group(
                        order by
                            whodd_c_atc_id asc
                        ) as atc_text,
                        map_reported_term_id
                    from
                        cte_data
                    group by
                        drug_code_l5,
                        whodd_c_version_id,
                        entity_id,
                        whodrug_version,
                        map_reported_term_id;

                commit;
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : END data load into halo.TEMP_ICSR_ATC_DATA_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
            exception
                when others then
                    pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE INSERTING DATA INTO halo.TEMP_ICSR_ATC_DATA_AGG_REP_LOAD TABLE '
                                                           || ' '
                                                           || sqlerrm
                                                           || ' '
                                                           || sqlcode
                                                           || ' '
                                                           || dbms_utility.format_error_backtrace, v_db_object, p_entity_id);

                    return;
            end;
        end if;
        ---------------------

        ---- revision data load ----------
        if p_enable_revision_per_line_import = 1 then
            begin
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : START LOADING data into halo.TEMP_ICSR_SUBMISSION_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
                insert into halo.temp_icsr_submission_agg_rep_load (
                    master_id,
                    revision,
                    entity_id,
                    submission_workflow,
                    submission_workflow_state,
                    incident_master_id,
                    incident_revision,
                    incident_assigned_user,
                    incident_sender_unique_report_id,
                    incident_sender_wwucid,
                    incident_causality_assessment,
                    incident_workflow_id,
                    incident_workflow,
                    icsr_wf_task_instance_taskid,
                    icsr_wf_task_name
                )
                    with cte_main_rec as (
                        select
                            dr.master_id,
                            dr.revision,
                            dr.entity_id,
                            subm.master_parent_id,
                            subm.master_wf_id
                        from
                                 halo.dimension_refresh dr
                            join halo.gom_process_master subm on subm.master_id = dr.master_id
                                                                 and dr.revision = subm.revision
                                                                 and dr.entity_id = subm.entity_id
                        where
                                dr.master_coreprocess = 3
                            and dr.entity_id = p_entity_id
                    ), cte_submission as (
                        select
                            subm.master_id,
                            subm.revision,
                            subm.entity_id,
                            subm.master_parent_id,
                            wf.wf_name            as submission_workflow,
                            task_ins.wf_task_name as submission_workflow_state
                        from
                                 cte_main_rec subm
                            join halo.gom_wf wf on wf.wf_id = subm.master_wf_id
                            left join (
                                select
                                    wf_task_processrecordid,
                                    process_record_revision,
                                    wf_task_instance_taskid,
                                    wf_task_instance_login_user_id,
                                    wf_task_name,
                                    entity_id
                                from
                                    (
                                        select
                                            row_number()
                                            over(partition by wf_task_processrecordid, process_record_revision
                                                 order by
                                                     wf_task_instance_id desc nulls last
                                            ) rn,
                                            wf_task_processrecordid,
                                            process_record_revision,
                                            wf_task_instance_taskid,
                                            wf_task_instance_login_user_id,
                                            wf_task.wf_task_name,
                                            main_rec.entity_id
                                        from
                                                 halo.gom_wf_task_instance gwti
                                            join halo.gom_wf_tasks wf_task on wf_task.wf_task_id = gwti.wf_task_instance_taskid
                                            join cte_main_rec      main_rec on main_rec.master_id = gwti.wf_task_processrecordid
                                                                          and main_rec.revision = gwti.process_record_revision
                                                                          and gwti.entity_id = main_rec.entity_id
                                    )
                                where
                                    rn = 1
                            )           task_ins on subm.master_id = task_ins.wf_task_processrecordid
                                          and subm.revision = task_ins.process_record_revision
                                          and subm.entity_id = task_ins.entity_id
                    ), cte_subm_icsr as (
                        select
                            icsr.entity_id,
                            icsr.master_id           as incident_master_id,
                            icsr.revision            as incident_revision,
                            icsr.master_user_id      as incident_assigned_user,
                            gec.c_1_1                as incident_sender_unique_report_id,
                            gec.c_1_8_1              as incident_sender_wwucid,
                            gec.causality_assessment as incident_causality_assessment,
                            icsr_wf.wf_id            as incident_workflow_id,
                            icsr_wf.wf_name          as incident_workflow
                        from
                                 halo.gom_process_master icsr
                            join halo.gom_e2br3_c gec on gec.master_id = icsr.master_id
                                                         and gec.revision = icsr.revision
                                                         and gec.entity_id = icsr.entity_id
                            join halo.gom_wf      icsr_wf on icsr_wf.wf_id = icsr.master_wf_id
                        where
                                icsr.current_revision = 1
                            and icsr.master_wf_id = 901
                            and icsr.master_coreprocess = 1
                            and exists (
                                select
                                    1
                                from
                                    cte_main_rec subm
                                where
                                        icsr.master_id = subm.master_parent_id
                                    and icsr.entity_id = subm.entity_id
                            )
                    ), cte_icsr_inst as (
                        select
                            wf_task_processrecordid as incident_master_id,
                            process_record_revision as incident_revision,
                            wf_task_instance_taskid as icsr_wf_task_instance_taskid,
                            wf_task_name            as icsr_wf_task_name,
                            entity_id
                        from
                            (
                                select
                                    row_number()
                                    over(partition by wf_task_processrecordid, process_record_revision
                                         order by
                                             wf_task_instance_id desc nulls last
                                    ) rn,
                                    wf_task_processrecordid,
                                    process_record_revision,
                                    wf_task_instance_taskid,
                                    wf_task_instance_login_user_id,
                                    wf_task.wf_task_name,
                                    main_rec.entity_id
                                from
                                         halo.gom_wf_task_instance gwti
                                    join halo.gom_wf_tasks wf_task on wf_task.wf_task_id = gwti.wf_task_instance_taskid
                                    join cte_subm_icsr     main_rec on main_rec.incident_master_id = gwti.wf_task_processrecordid
                                                                   and main_rec.incident_revision = gwti.process_record_revision
                                                                   and main_rec.entity_id = gwti.entity_id
                            )
                        where
                            rn = 1
                    )
                    select
                        subm.master_id,
                        subm.revision,
                        subm.entity_id,
                        subm.submission_workflow,
                        subm.submission_workflow_state,
                        icsr.incident_master_id,
                        icsr.incident_revision,
                        icsr.incident_assigned_user,
                        icsr.incident_sender_unique_report_id,
                        icsr.incident_sender_wwucid,
                        icsr.incident_causality_assessment,
                        icsr.incident_workflow_id,
                        icsr.incident_workflow,
                        icsr_inst.icsr_wf_task_instance_taskid,
                        icsr_inst.icsr_wf_task_name
                    from
                        cte_submission subm
                        left join cte_subm_icsr  icsr on icsr.incident_master_id = subm.master_parent_id
                                                        and icsr.entity_id = subm.entity_id
                        left join cte_icsr_inst  icsr_inst on icsr.incident_master_id = icsr_inst.incident_master_id
                                                             and icsr.incident_revision = icsr_inst.incident_revision
                                                             and subm.entity_id = icsr_inst.entity_id;

                commit;
                pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : END data load into halo.TEMP_ICSR_SUBMISSION_AGG_REP_LOAD table for ' || v_db_object
                , v_db_object, p_entity_id);
            exception
                when others then
                    pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE INSERTING DATA INTO halo.TEMP_ICSR_SUBMISSION_AGG_REP_LOAD TABLE '
                                                           || ' '
                                                           || sqlerrm
                                                           || ' '
                                                           || sqlcode
                                                           || ' '
                                                           || dbms_utility.format_error_backtrace, v_db_object, p_entity_id);

                    return;
            end;
        end if;
        ---------------------
    exception
        when others then
            rollback;
            pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE LOADING TEMP tables '
                                                   || sqlerrm
                                                   || sqlcode
                                                   || ' '
                                                   || dbms_utility.format_error_backtrace, v_db_object, p_entity_id);

    end;

    procedure proc_aggr_delta_refresh is

        v_db_object                         varchar2(4000) := 'PKG_DIM_DELTA_REFRESH.PROC_AGGR_DELTA_REFRESH';
        v_last_run                          timestamp;
--         v_last_run    VARCHAR2(100);
        v_sql                               varchar2(4000);
--        v_current_run TIMESTAMP(6);
        v_current_run                       varchar2(100);
        v_flag                              number;
        v_fetch_size                        number := 0;
        v_dim_refresh_icsr_count            number := 0;
        v_dim_refresh_subm_count            number := 0;
        v_enable_evnt_prod_line_import      number := 0;
        v_enable_case_per_line_import       number := 0;
        v_enable_activities_per_line_import number := 0;
        v_enable_revision_per_line_import   number := 0;
        v_enable_submission_per_line_import number := 0;
    begin
        gom_set_session_tz;
        v_flag := 0;

        --SYSDATE NEED TO BE CAPTURED IN A VARIABLE AND V_LAST_RUN SHALL BE UPDATED BEFORE THE END OF CODE
        begin
            select
                to_char(systimestamp, 'DD-MM-YY HH24:MI:SS')
--                systimestamp
            into v_current_run
            from
                dual;

        exception
            when others then
                pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE FETCHING CURRENT DATE '
                                                       || ' '
                                                       || sqlerrm
                                                       || ' '
                                                       || sqlcode
                                                       || ' '
                                                       || dbms_utility.format_error_backtrace, v_db_object, 1);

                return;
        end;

        ---Fetching last refresh date/time
        begin
            select
--                TO_TIMESTAMP(value)
                to_timestamp(value, 'DD-MM-YY HH24:MI:SS')
            into v_last_run
            from
                halo.dimension_configuration
            where
                    -- parameter = 'ICSR_REV_PL_LAST_RUN'
                    parameter = 'DIM_DELTA_REFRESH_LAST_RUN'
                and entity_id = 1;

        exception
            when no_data_found then
                insert into halo.dimension_configuration (
                    parameter,
                    value,
                    entity_id
                ) values ( 'DIM_DELTA_REFRESH_LAST_RUN',
                           to_char((current_timestamp - interval '20' year), 'DD-MM-YY HH24:MI:SS'),
                           1 ) returning current_timestamp - interval '20' year into v_last_run;

            when others then
                pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE FETCHING last refresh date/time FROM dimension_configuration TABLE '
                                                       || ' '
                                                       || sqlerrm
                                                       || ' '
                                                       || sqlcode
                                                       || ' '
                                                       || dbms_utility.format_error_backtrace, v_db_object, 1);

                return;
        end;

        begin
            select
                to_number(value)
            into v_fetch_size
            from
                halo.dimension_configuration
            where
                    upper(parameter) = 'ICSR_DATA_FETCH_LMT'
                and entity_id = 1;

        exception
            when others then
                pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE FETCHING FETCH SIZE FROM dimension_configuration TABLE '
                                                       || ' '
                                                       || sqlerrm
                                                       || ' '
                                                       || sqlcode
                                                       || ' '
                                                       || dbms_utility.format_error_backtrace, v_db_object, 1);

                return;
        end;

        pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : START DELTA ' || v_db_object, v_db_object, 1);
        begin
            gom_set_session_tz;
            for entity in (
                select
                    entity_id
                from
                    halo.gom_halo_all_entity_ids
            ) loop
                halo_ctx.set_context(
                    p_name  => 'halo_entity_id',
                    p_value => entity.entity_id
                );
                v_flag := 0;

                ---delete data for fresh load
                begin
                    v_sql := 'DELETE from halo.dimension_refresh where entity_id =' || entity.entity_id;
                    execute immediate ( v_sql );
                    begin
                        proc_truncate_agg_rep_temp_tables(entity.entity_id);
                    end;
                    commit;
                exception
                    when others then
                        v_flag := 1;
                        pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE deleting data from dimension_refresh'
                                                               || ' '
                                                               || sqlerrm
                                                               || ' '
                                                               || sqlcode
                                                               || ' '
                                                               || dbms_utility.format_error_backtrace, v_db_object, entity.entity_id)
                                                               ;

                        rollback;
                        return;
                end;

                begin
                    select
                        to_number(value)
                    into v_enable_case_per_line_import
                    from
                        halo.dimension_configuration
                    where
                        parameter = 'ENABLE_CASE_PER_LINE_IMPORT';

                    select
                        to_number(value)
                    into v_enable_revision_per_line_import
                    from
                        halo.dimension_configuration
                    where
                        parameter = 'ENABLE_REVISION_PER_LINE_IMPORT';

                    select
                        to_number(value)
                    into v_enable_evnt_prod_line_import
                    from
                        halo.dimension_configuration
                    where
                        parameter = 'ENABLE_EVNT_PROD_LINE_IMPORT';

                    select
                        to_number(value)
                    into v_enable_activities_per_line_import
                    from
                        halo.dimension_configuration
                    where
                        parameter = 'ENABLE_ACTIVITIES_PER_LINE_IMPORT';

                    select
                        to_number(value)
                    into v_enable_submission_per_line_import
                    from
                        halo.dimension_configuration
                    where
                        parameter = 'ENABLE_SUBMISSION_PER_LINE_IMPORT';

                    if (
                        v_enable_case_per_line_import = 0
                        and v_enable_revision_per_line_import = 0
                        and v_enable_evnt_prod_line_import = 0
                        and v_enable_activities_per_line_import = 0
                        and v_enable_submission_per_line_import = 0
                    ) then
                        pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : Please enable minimum one dimension to load the data ' || v_db_object
                        , v_db_object, entity.entity_id);
                        v_flag := 1;
                        return;
                    end if;

                exception
                    when others then
                        v_flag := 1;
                        pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE FETCHING ENABLE import config FROM dimension_configuration TABLE '
                                                               || ' '
                                                               || sqlerrm
                                                               || ' '
                                                               || sqlcode
                                                               || ' '
                                                               || dbms_utility.format_error_backtrace, v_db_object, entity.entity_id)
                                                               ;

                        return;
                end;

                if v_flag = 0 then
                    ---loop for entity list 
                    begin
                        insert into halo.dimension_refresh
                            select
                                master_id,
                                revision,
                                entity_id,
                                master_coreprocess
                            from
                                halo.gom_process_master gpm
                            where
                                master_coreprocess in ( 1, 3 )
                                and gpm.entity_id = entity.entity_id
                                and ( gpm.last_modified_date >= v_last_run
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_g_k_9_i gk9i
                                    where
                                            gk9i.last_modified_date >= v_last_run
                                        and gk9i.master_id = gpm.master_id
                                        and gk9i.revision = gpm.revision
                                        and gk9i.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_d_9_2_r d92r
                                    where
                                            d92r.last_modified_date >= v_last_run
                                        and d92r.master_id = gpm.master_id
                                        and d92r.revision = gpm.revision
                                        and d92r.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_d_9_4_r d94r
                                    where
                                            d94r.last_modified_date >= v_last_run
                                        and d94r.master_id = gpm.master_id
                                        and d94r.revision = gpm.revision
                                        and d94r.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_d_7_1_r d71r
                                    where
                                            d71r.last_modified_date >= v_last_run
                                        and d71r.master_id = gpm.master_id
                                        and d71r.revision = gpm.revision
                                        and d71r.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_d_8_r d8r
                                    where
                                            d8r.last_modified_date >= v_last_run
                                        and d8r.master_id = gpm.master_id
                                        and d8r.revision = gpm.revision
                                        and d8r.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_g_k_2_3_r gk23r
                                    where
                                            gk23r.last_modified_date >= v_last_run
                                        and gk23r.master_id = gpm.master_id
                                        and gk23r.revision = gpm.revision
                                        and gk23r.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_g_k_4_r gk4r
                                    where
                                            gk4r.last_modified_date >= v_last_run
                                        and gk4r.master_id = gpm.master_id
                                        and gk4r.revision = gpm.revision
                                        and gk4r.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_g_k_10_r gk10r
                                    where
                                            gk10r.last_modified_date >= v_last_run
                                        and gk10r.master_id = gpm.master_id
                                        and gk10r.revision = gpm.revision
                                        and gk10r.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_g_k_7_r gk7r
                                    where
                                            gk7r.last_modified_date >= v_last_run
                                        and gk7r.master_id = gpm.master_id
                                        and gk7r.revision = gpm.revision
                                        and gk7r.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_e e2br3e
                                    where
                                            e2br3e.last_modified_date >= v_last_run
                                        and e2br3e.master_id = gpm.master_id
                                        and e2br3e.revision = gpm.revision
                                        and e2br3e.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_c_1_9_1_r c191r
                                    where
                                            c191r.last_modified_date >= v_last_run
                                        and c191r.master_id = gpm.master_id
                                        and c191r.revision = gpm.revision
                                        and c191r.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_c_1_10_r c110r
                                    where
                                            c110r.last_modified_date >= v_last_run
                                        and c110r.master_id = gpm.master_id
                                        and c110r.revision = gpm.revision
                                        and c110r.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_c gec
                                    where
                                            gec.last_modified_date >= v_last_run
                                        and gec.master_id = gpm.master_id
                                        and gec.revision = gpm.revision
                                        and gec.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_g_k gkg
                                    where
                                            gkg.last_modified_date >= v_last_run
                                        and gkg.master_id = gpm.master_id
                                        and gkg.revision = gpm.revision
                                        and gkg.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_h geh
                                    where
                                            geh.last_modified_date >= v_last_run
                                        and geh.master_id = gpm.master_id
                                        and geh.revision = gpm.revision
                                        and geh.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_c_2_r gc2r
                                    where
                                            gc2r.last_modified_date >= v_last_run
                                        and gc2r.master_id = gpm.master_id
                                        and gc2r.revision = gpm.revision
                                        and gc2r.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_d g23d
                                    where
                                            g23d.last_modified_date >= v_last_run
                                        and g23d.master_id = gpm.master_id
                                        and g23d.revision = gpm.revision
                                        and g23d.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_process_master_linked_records gmlr
                                    where
                                            gmlr.last_modified_date >= v_last_run
                                        and gmlr.master_id = gpm.master_id
                                        and gmlr.revision = gpm.revision
                                        and gmlr.entity_id = gpm.entity_id
                                )
                                      or exists (
                                        -----------------evnt_prod-------------
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_c_5_1_r c51r
                                    where
                                            c51r.last_modified_date >= v_last_run
                                        and c51r.master_id = gpm.master_id
                                        and c51r.revision = gpm.revision
                                        and c51r.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_event_listedness gel
                                    where
                                            gel.last_modified_date >= v_last_run
                                        and gel.master_id = gpm.master_id
                                        and gel.revision = gpm.revision
                                        and gel.entity_id = gpm.entity_id
                                )
                                      or exists (
                                        --------------case---------------------
                                    select
                                        1
                                    from
                                        halo.gom_e2br3_g_k_9_i gk9i
                                    where
                                            gk9i.last_modified_date >= v_last_run
                                        and gk9i.master_id = gpm.master_id
                                        and gk9i.revision = gpm.revision
                                        and gk9i.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_event_adjudication gea
                                    where
                                            gea.last_modified_date >= v_last_run
                                        and gea.master_id = gpm.master_id
                                        and gea.revision = gpm.revision
                                        and gea.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_master_action gma
                                    where
                                            gma.last_modified_date >= v_last_run
                                        and gma.master_id = gpm.master_id
                                            -- AND gea.revision = gpm.revision
                                        and gma.entity_id = gpm.entity_id
                                )
                                      or exists (
                                    select
                                        1
                                    from
                                        halo.gom_process_child gpc
                                    where
                                            gpc.last_modified_date >= v_last_run
                                        and gpc.child_id = gpm.master_id
                                        and gpc.child_revision = gpm.revision
                                        and gpc.entity_id = gpm.entity_id
                                ) );

                        commit;
                        pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : Completed DELTA for dimension refresh. ' || v_db_object
                        , v_db_object, entity.entity_id);
                        begin
                            select
                                count(1)
                            into v_dim_refresh_icsr_count
                            from
                                halo.dimension_refresh
                            where
                                    master_coreprocess = 1
                                and entity_id = entity.entity_id;

                            select
                                count(1)
                            into v_dim_refresh_subm_count
                            from
                                halo.dimension_refresh
                            where
                                    master_coreprocess = 3
                                and entity_id = entity.entity_id;

                        end;

                        begin
                            if v_dim_refresh_icsr_count > 0 then
                                proc_load_agg_rep_temp_tables(entity.entity_id, v_enable_evnt_prod_line_import, v_enable_case_per_line_import
                                , v_enable_revision_per_line_import, v_enable_activities_per_line_import);
                                if v_enable_case_per_line_import = 1 then
                                    pkg_mart_case_per_line_import.proc_incr_load(
                                        p_entity_id  => entity.entity_id,
                                        p_fetch_size => v_fetch_size
                                    );
                                    --PKG_MART_CASE_PER_LINE_IMPORT_UTKARSH.PROC_INCR_LOAD(p_entity_id => entity.entity_id, p_fetch_size => v_fetch_size);
                                end if;

                                if v_enable_revision_per_line_import = 1 then
                                    pkg_mart_revision_per_line_import.proc_incr_load(
                                        p_entity_id  => entity.entity_id,
                                        p_fetch_size => v_fetch_size
                                    );
                                    --PKG_MART_REVISION_PER_LINE_IMPORT_AMIT.PROC_INCR_LOAD(p_entity_id => entity.entity_id, p_fetch_size => v_fetch_size);
                                end if;

                                if v_enable_evnt_prod_line_import = 1 then
                                    pkg_mart_evnt_prod_line_import.proc_incr_load(
                                        p_entity_id  => entity.entity_id,
                                        p_fetch_size => v_fetch_size
                                    );
                                    --PKG_MART_EVNT_PROD_LINE_IMPORT_UTKARSH.PROC_INCR_LOAD(p_entity_id => entity.entity_id, p_fetch_size => v_fetch_size);
                                end if;

                                if v_enable_activities_per_line_import = 1 then
                                    pkg_mart_activities_per_line_import.proc_incr_load(
                                        p_entity_id  => entity.entity_id,
                                        p_fetch_size => v_fetch_size
                                    );
                                end if;

                            end if;

                            if v_dim_refresh_subm_count > 0 then
                                if v_enable_submission_per_line_import = 1 then
                                    pkg_mart_submission_per_line_import.proc_incr_load(
                                        p_entity_id  => entity.entity_id,
                                        p_fetch_size => v_fetch_size
                                    );
                                end if;

                            end if;

                            commit;
                            pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : Completed DELTA for all dimensions. ' || v_db_object
                            , v_db_object, entity.entity_id);
                        exception
                            when others then
                                pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE UPDATING DIMENSIONS '
                                                                       || ' '
                                                                       || sqlerrm
                                                                       || ' '
                                                                       || sqlcode
                                                                       || ' '
                                                                       || dbms_utility.format_error_backtrace, v_db_object, entity.entity_id
                                                                       );

                                rollback;
                                return;
                        end;

                        -- truncate temp tables again
                        begin
                            proc_truncate_agg_rep_temp_tables(entity.entity_id);
                        end;
                        commit;
                    exception
                        when others then
                            pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE inserting into dimension_refresh TABLE '
                                                                   || ' '
                                                                   || sqlerrm
                                                                   || ' '
                                                                   || sqlcode
                                                                   || ' '
                                                                   || dbms_utility.format_error_backtrace, v_db_object, entity.entity_id
                                                                   );

                            rollback;
                            return;
                    end;
                end if;

            end loop;

        end;

        begin
            update halo.dimension_configuration
            set
                value = v_current_run
--                TO_DATE(v_current_run, 'DD-MM-YYYY HH24:MI:SS')
--                v_current_run
            where
                    -- parameter = 'ICSR_REV_PL_LAST_RUN' -- need to change name, should be common for all dimension
                    parameter = 'DIM_DELTA_REFRESH_LAST_RUN'
                and entity_id = 1;

            commit;
        exception
            when others then
                rollback;
                pkg_dim_agg_rep_log.proc_dim_error_log('ERROR WHILE UPDATING CURRENT DATE IN TABLE dimension_configuration '
                                                       || ' '
                                                       || sqlerrm
                                                       || ' '
                                                       || sqlcode
                                                       || ' '
                                                       || dbms_utility.format_error_backtrace, v_db_object, 1);

        end;

    exception
        when others then
            rollback;
            pkg_dim_agg_rep_log.proc_dim_error_log('ERROR in PROC_AGGR_DELTA_REFRESH '
                                                   || ' '
                                                   || sqlerrm
                                                   || ' '
                                                   || sqlcode
                                                   || ' '
                                                   || dbms_utility.format_error_backtrace, v_db_object, 1);

            pkg_dim_agg_rep_log.proc_dim_activity_log('ACTIVITY STATUS : ERROR in DELTA ' || v_db_object, v_db_object, 1);
            return;
    end;

end pkg_dim_delta_refresh;
/

