-- liquibase formatted sql
-- changeset HALODB:1764282279124 stripComments:false  logicalFilePath:HALO-Codebase\halodb\package_bodies\config_load.sql
-- sqlcl_snapshot src/database/halodb/package_bodies/config_load.sql:null:6f4a8ea201c1a8e0eecffc2c9f165bd5ddfdac8a:create

create or replace package body halodb.config_load is
/******************************************************************************
   NAME:       CONFIG_LOAD
   PURPOSE:    Manage import of config from load tables to the respective live table based on config flags and constants set in this package
   AUTHOR:     Vedran Katusic

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2023/10/19  VK     1. Created this package
******************************************************************************/

/*************************************************** UTILITY CODE ***************************************************/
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
/********************************************************************************************************************/

--Loads GOM_LV_METADATA data from the laod table. If a refid is set to block distribution in refid 15 that metadata is not transferred
    procedure do_gom_lv_metadata is
        v_count number;
    begin
        log_info(
            p_procname => 'DO_GOM_LV_METADATA',
            p_logtext  => 'Starting to load into GOM_LV_METADATA'
        );
        delete from gom_lv_metadata
        where
            entity_id = 1;

        v_count := sql%rowcount;
        log_info(
            p_procname => 'DO_GOM_LV_METADATA',
            p_logtext  => 'Deleted '
                         || v_count
                         || ' rows from GOM_LV_METADATA'
        );

        v_count := null;
        insert into gom_lv_metadata main (
            refid,
            textcol1,
            showcol1,
            textcol2,
            showcol2,
            textcol3,
            showcol3,
            textcol4,
            showcol4,
            textcol5,
            showcol5,
            textcol6,
            showcol6,
            textcol7,
            showcol7,
            textcol8,
            showcol8,
            textcol9,
            showcol9,
            textcol10,
            showcol10,
            textcol11,
            showcol11,
            textcol12,
            showcol12,
            textcol13,
            showcol13,
            limit_to_process,
            limit_to_group,
            textcol14,
            showcol14,
            textcol15,
            showcol15,
            lovcol1,
            lovcol2,
            lovcol3,
            lovcol4,
            lovcol5,
            lovcol6,
            lovcol7,
            lovcol8,
            lovcol9,
            lovcol10,
            lovcol11,
            lovcol12,
            lovcol13,
            lovcol14,
            lovcol15,
            textcol16,
            showcol16,
            lovcol16,
            last_modified_date,
            entity_id,
            textcol17,
            textcol18,
            textcol19,
            textcol20,
            textcol21,
            lovcol17,
            lovcol18,
            lovcol19,
            lovcol20,
            lovcol21,
            showcol17,
            showcol18,
            showcol19,
            showcol20,
            showcol21,
            gom_lv_metadata_id
        )
            select
                refid,
                textcol1,
                showcol1,
                textcol2,
                showcol2,
                textcol3,
                showcol3,
                textcol4,
                showcol4,
                textcol5,
                showcol5,
                textcol6,
                showcol6,
                textcol7,
                showcol7,
                textcol8,
                showcol8,
                textcol9,
                showcol9,
                textcol10,
                showcol10,
                textcol11,
                showcol11,
                textcol12,
                showcol12,
                textcol13,
                showcol13,
                limit_to_process,
                limit_to_group,
                textcol14,
                showcol14,
                textcol15,
                showcol15,
                lovcol1,
                lovcol2,
                lovcol3,
                lovcol4,
                lovcol5,
                lovcol6,
                lovcol7,
                lovcol8,
                lovcol9,
                lovcol10,
                lovcol11,
                lovcol12,
                lovcol13,
                lovcol14,
                lovcol15,
                textcol16,
                showcol16,
                lovcol16,
                last_modified_date,
                entity_id,
                textcol17,
                textcol18,
                textcol19,
                textcol20,
                textcol21,
                lovcol17,
                lovcol18,
                lovcol19,
                lovcol20,
                lovcol21,
                showcol17,
                showcol18,
                showcol19,
                showcol20,
                showcol21,
                gom_lv_metadata_id
            from
                gom_lv_metadata_load
            where
                    entity_id = 1
                and refid not in (
                    select
                        lv_numval1
                    from
                        gom_lv_load
                    where
                            lv_refid = 15
                        and block_distribution = 1
                );

        commit;
    exception
        when no_data_found then
            log_error(
                p_procname => 'DO_GOM_LV_METADATA',
                p_logtext  => 'No data found in GOM_LV_METADATA_LOAD'
            );
        when others then
            log_error(
                p_procname => 'DO_GOM_LV_METADATA',
                p_logtext  => dbms_utility.format_error_backtrace()
            );
            raise;
            v_count := sql%rowcount;
            log_info(
                p_procname => 'DO_GOM_LV_METADATA',
                p_logtext  => 'Inserted '
                             || v_count
                             || ' rows into GOM_LV_METADATA'
            );

            v_count := null;
    end do_gom_lv_metadata;

--Loads GOM_LV data from the laod table except for refid 45. If a refid is set to block distribution in refid 15 that metadata is not transferred

    procedure do_gom_lv_other is
        v_count number;
    begin
        log_info(
            p_procname => 'DO_GOM_LV_OTHER',
            p_logtext  => 'Starting to load into GOM_LV'
        );
        delete from gom_lv
        where
                entity_id = 1
            and lv_refid != 45;

        v_count := sql%rowcount;
        log_info(
            p_procname => 'DO_GOM_LV_OTHER',
            p_logtext  => 'Deleted '
                         || v_count
                         || ' rows from GOM_LV'
        );

        v_count := null;
        insert into gom_lv main (
            main.lv_id,
            main.lv_lastchanged,
            main.lv_refname,
            main.lv_refid,
            main.lv_numval1,
            main.lv_numval2,
            main.lv_charval1,
            main.lv_charval2,
            main.lv_dateval1,
            main.lv_dateval2,
            main.lv_sortorder,
            main.lv_createtime,
            main.lv_charval3,
            main.lv_limit_to_process,
            main.lv_limit_to_group,
            main.lv_factorylocked,
            main.lv_numval3,
            main.lv_charval4,
            main.lv_charval5,
            main.lv_charval6,
            main.lv_charval7,
            main.lv_is_factory,
            main.lv_requirement,
            main.lv_numval4,
            main.nullified_date,
            main.entity_id,
            main.entity_specific,
            main.enviroment_specific,
            main.block_distribution,
            main.lv_language_code,
            main.lv_charval8,
            main.lv_charval9,
            main.lv_numval5,
            main.lv_numval6
        )
            (
                select
                    halo.gom_lv_seq.nextval,
                    load.lv_lastchanged,
                    load.lv_refname,
                    load.lv_refid,
                    load.lv_numval1,
                    load.lv_numval2,
                    load.lv_charval1,
                    load.lv_charval2,
                    load.lv_dateval1,
                    load.lv_dateval2,
                    load.lv_sortorder,
                    load.lv_createtime,
                    load.lv_charval3,
                    load.lv_limit_to_process,
                    load.lv_limit_to_group,
                    load.lv_factorylocked,
                    load.lv_numval3,
                    load.lv_charval4,
                    load.lv_charval5,
                    load.lv_charval6,
                    load.lv_charval7,
                    load.lv_is_factory,
                    load.lv_requirement,
                    load.lv_numval4,
                    load.nullified_date,
                    1,
                    load.entity_specific,
                    load.enviroment_specific,
                    load.block_distribution,
                    load.lv_language_code,
                    load.lv_charval8,
                    load.lv_charval9,
                    load.lv_numval5,
                    load.lv_numval6
                from
                    gom_lv_load load
                where
                        lv_refid != 45
                    and nvl(block_distribution, 0) = 0
                    and entity_id = 1
                    and lv_refid not in (
                        select
                            lv_numval1
                        from
                            gom_lv_load
                        where
                                lv_refid = 15
                            and block_distribution = 1
                    )
            );

        commit;
    exception
        when no_data_found then
            log_error(
                p_procname => 'DO_GOM_LV_OTHER',
                p_logtext  => 'No data found in GOM_LV_LOAD'
            );
        when others then
            log_error(
                p_procname => 'DO_GOM_LV_OTHER',
                p_logtext  => dbms_utility.format_error_backtrace()
            );
            v_count := sql%rowcount;
            log_info(
                p_procname => 'DO_GOM_LV_OTHER',
                p_logtext  => 'Inserted '
                             || v_count
                             || ' rows into GOM_LV'
            );

            v_count := null;
            raise;
    end do_gom_lv_other;

--Merges system config GOM_LV data from the laod table.
--If a refid is set to block distribution in refid 15 that metadata is not transferred if enviroment specific data will be preserved from the current enviroment.
    procedure do_gom_lv_system is
        v_temp  varchar2(400);
        v_count number;
    begin
        log_info(
            p_procname => 'DO_GOM_LV_SYSTEM',
            p_logtext  => 'Starting to load into GOM_LV'
        );

    --Preserve entety specific values for system config records that 

        for rec in (
            select
                lv_charval1,
                lv_charval3
            from
                gom_lv_load
            where
                    lv_refid = 45
                and nvl(enviroment_specific, 0) = 1
                and nvl(block_distribution, 0) = 0
                and entity_id = 1
                and nullified_date is null
        ) loop
            begin
                select
                    lv_charval2
                into v_temp
                from
                    gom_lv
                where
                        lv_refid = 45
                    and lv_charval1 = rec.lv_charval1
                    and lv_charval3 = rec.lv_charval3
                    and entity_id = 1;

            exception
                when no_data_found then
                    v_temp := null;
            end;
        --Load table will be edited so that all ENVIROMENT_SPECIFIC values are either taken if present in the enviroment or left blank
            update gom_lv_load
            set
                lv_charval2 = v_temp
            where
                    lv_refid = 45
                and lv_charval1 = rec.lv_charval1
                and lv_charval3 = rec.lv_charval3;

        end loop;

        log_info(
            p_procname => 'DO_GOM_LV_SYSTEM',
            p_logtext  => 'LOAD table refreshed with ENVIROMENT_SPECIFIC data'
        );
        merge into gom_lv main
        using gom_lv_load load on ( load.lv_charval1 = main.lv_charval1
                                    and load.lv_charval3 = main.lv_charval3
                                    and main.entity_id = 1 )
        when matched then update
        set main.lv_lastchanged = current_timestamp,
            main.lv_charval2 = load.lv_charval2,
            main.lv_charval4 = load.lv_charval4,
            main.lv_is_factory = load.lv_is_factory,
            main.nullified_date = load.nullified_date,
            main.entity_specific = load.entity_specific,
            main.enviroment_specific = load.enviroment_specific,
            main.block_distribution = load.block_distribution
        where
                load.lv_charval1 = main.lv_charval1
            and load.lv_charval3 = main.lv_charval3
            and main.entity_id = load.entity_id
            and load.entity_id = 1
            and load.lv_refid = 45
            and nvl(load.block_distribution, 0) = 0
        when not matched then
        insert (
            main.lv_id,
            main.lv_lastchanged,
            main.lv_refname,
            main.lv_refid,
            main.lv_numval1,
            main.lv_numval2,
            main.lv_charval1,
            main.lv_charval2,
            main.lv_dateval1,
            main.lv_dateval2,
            main.lv_sortorder,
            main.lv_createtime,
            main.lv_charval3,
            main.lv_limit_to_process,
            main.lv_limit_to_group,
            main.lv_factorylocked,
            main.lv_numval3,
            main.lv_charval4,
            main.lv_charval5,
            main.lv_charval6,
            main.lv_charval7,
            main.lv_is_factory,
            main.lv_requirement,
            main.lv_numval4,
            main.nullified_date,
            main.entity_id,
            main.entity_specific,
            main.enviroment_specific,
            main.block_distribution,
            main.lv_language_code,
            main.lv_charval8,
            main.lv_charval9,
            main.lv_numval5,
            main.lv_numval6 )
        values
            ( halo.gom_lv_seq.nextval,
              load.lv_lastchanged,
              load.lv_refname,
              load.lv_refid,
              load.lv_numval1,
              load.lv_numval2,
              load.lv_charval1,
              load.lv_charval2,
              load.lv_dateval1,
              load.lv_dateval2,
              load.lv_sortorder,
              load.lv_createtime,
              load.lv_charval3,
              load.lv_limit_to_process,
              load.lv_limit_to_group,
              load.lv_factorylocked,
              load.lv_numval3,
              load.lv_charval4,
              load.lv_charval5,
              load.lv_charval6,
              load.lv_charval7,
              load.lv_is_factory,
              load.lv_requirement,
              load.lv_numval4,
              load.nullified_date,
              1,
              load.entity_specific,
              load.enviroment_specific,
              load.block_distribution,
              load.lv_language_code,
              load.lv_charval8,
              load.lv_charval9,
              load.lv_numval5,
              load.lv_numval6 )
        where
                load.lv_refid = 45
            and nvl(load.block_distribution, 0) = 0
            and load.entity_id = 1;

        v_count := sql%rowcount;
        log_info(
            p_procname => 'DO_GOM_LV_SYSTEM',
            p_logtext  => 'Merged '
                         || v_count
                         || ' rows into GOM_LV'
        );

        v_count := null;
        delete from gom_lv
        where
                lv_refid = 45
            and lv_id in (
                with o as (
                    select
                        lv_id, lv_charval1, lv_charval2, lv_charval3
                    from
                        gom_lv
                    where
                            lv_refid = 45
                        and nullified_date is null
                        and entity_id = 1
                ), n as (
                    select
                        lv_charval1,
                        lv_charval2, lv_charval3, enviroment_specific
                    from
                        gom_lv_load
                    where
                            lv_refid = 45
                        and nvl(block_distribution, 0) = 0
                        and nullified_date is null
                        and entity_id = 1
                )
                select
                    lv_id
                from
                    o
                    full outer join n on o.lv_charval1 = n.lv_charval1
                                         and o.lv_charval3 = n.lv_charval3
                where
                        nvl(o.lv_charval2, 0) <> nvl(n.lv_charval2, 0)
                    and n.lv_charval1 is null
                    and n.lv_charval3 is null
                    and nvl(n.enviroment_specific, 0) = 0
            );

        v_count := sql%rowcount;
        log_info(
            p_procname => 'DO_GOM_LV_SYSTEM',
            p_logtext  => 'Deleted '
                         || v_count
                         || ' rows from GOM_LV'
        );

        v_count := null;

       --ADD NEW ENTITY SPECIFIC CONFIG TO OTHER TENANTS
        merge into gom_lv tgt
        using (
            select
                lv.lv_lastchanged,
                lv.lv_refname,
                lv.lv_refid,
                lv.lv_numval1,
                lv.lv_numval2,
                lv.lv_charval1,
                lv.lv_charval2,
                lv.lv_dateval1,
                lv.lv_dateval2,
                lv.lv_sortorder,
                lv.lv_createtime,
                lv.lv_charval3,
                lv.lv_limit_to_process,
                lv.lv_limit_to_group,
                lv.lv_factorylocked,
                lv.lv_numval3,
                lv.lv_charval4,
                lv.lv_charval5,
                lv.lv_charval6,
                lv.lv_charval7,
                lv.lv_is_factory,
                lv.lv_requirement,
                lv.lv_numval4,
                lv.nullified_date,
                e.entity_id,
                lv.entity_specific,
                lv.enviroment_specific,
                lv.block_distribution,
                lv.lv_language_code,
                lv.lv_charval8,
                lv.lv_charval9,
                lv.lv_numval5,
                lv.lv_numval6
            from
                     gom_lv lv
                join gom_halo_entities e on 1 = 1
            where
                    lv_refid = 45
                and lv.entity_id = 1
                and entity_specific = 1
        ) src on ( src.lv_charval1 = tgt.lv_charval1
                   and src.lv_charval3 = tgt.lv_charval3
                   and tgt.entity_id = src.entity_id )
        when not matched then
        insert (
            tgt.lv_id,
            tgt.lv_lastchanged,
            tgt.lv_refname,
            tgt.lv_refid,
            tgt.lv_numval1,
            tgt.lv_numval2,
            tgt.lv_charval1,
            tgt.lv_charval2,
            tgt.lv_dateval1,
            tgt.lv_dateval2,
            tgt.lv_sortorder,
            tgt.lv_createtime,
            tgt.lv_charval3,
            tgt.lv_limit_to_process,
            tgt.lv_limit_to_group,
            tgt.lv_factorylocked,
            tgt.lv_numval3,
            tgt.lv_charval4,
            tgt.lv_charval5,
            tgt.lv_charval6,
            tgt.lv_charval7,
            tgt.lv_is_factory,
            tgt.lv_requirement,
            tgt.lv_numval4,
            tgt.nullified_date,
            tgt.entity_id,
            tgt.entity_specific,
            tgt.enviroment_specific,
            tgt.block_distribution,
            tgt.lv_language_code,
            tgt.lv_charval8,
            tgt.lv_charval9,
            tgt.lv_numval5,
            tgt.lv_numval6 )
        values
            ( halo.gom_lv_seq.nextval,
              src.lv_lastchanged,
              src.lv_refname,
              src.lv_refid,
              src.lv_numval1,
              src.lv_numval2,
              src.lv_charval1,
              src.lv_charval2,
              src.lv_dateval1,
              src.lv_dateval2,
              src.lv_sortorder,
              src.lv_createtime,
              src.lv_charval3,
              src.lv_limit_to_process,
              src.lv_limit_to_group,
              src.lv_factorylocked,
              src.lv_numval3,
              src.lv_charval4,
              src.lv_charval5,
              src.lv_charval6,
              src.lv_charval7,
              src.lv_is_factory,
              src.lv_requirement,
              src.lv_numval4,
              src.nullified_date,
              src.entity_id,
              src.entity_specific,
              src.enviroment_specific,
              src.block_distribution,
              src.lv_language_code,
              src.lv_charval8,
              src.lv_charval9,
              src.lv_numval5,
              src.lv_numval6 ); 

        --Delete duplicates if entity specific config was downgraded
        delete from gom_lv
        where
                entity_id > 1
            and ( lv_charval1, lv_charval3 ) in (
                select
                    lv_charval1, lv_charval3
                from
                    gom_lv
                where
                        nvl(entity_specific, 0) = 0
                    and lv_refid = 45
                    and entity_id = 1
            );

        commit;
    exception
        when others then
            raise;
            log_error(
                p_procname => 'DO_GOM_LV_SYSTEM',
                p_logtext  => dbms_utility.format_error_backtrace()
            );
    end do_gom_lv_system;

--Loads GOM_WF data from the laod table.
    procedure do_gom_wf is
        v_count number;
    begin
        log_info(
            p_procname => 'DO_GOM_WF',
            p_logtext  => 'Starting to load into GOM_WF'
        );
        delete from gom_wf
        where
            entity_id = 1;

        v_count := sql%rowcount;
        log_info(
            p_procname => 'DO_GOM_WF',
            p_logtext  => 'Deleted '
                         || v_count
                         || ' rows from GOM_WF'
        );

        v_count := null;
        insert into gom_wf (
            wf_id,
            wf_name,
            wf_owner_id,
            wf_createtime,
            wf_lastchanged,
            wf_recordprefix,
            wf_coreprocess,
            wf_process_workflow_allocation,
            wf_kpi_low,
            wf_kpi_high,
            wf_sortorder,
            wf_lock_proc_rec_on_complete,
            wf_enabled,
            wf_link_study,
            wf_link_product,
            wf_link_orgentity,
            wf_link_territory,
            wf_link_type,
            wf_link_reportingdestination,
            wf_link_dueby,
            wf_link_customercomplaint,
            wf_link_medinfo,
            wf_childform,
            wf_link_assignedto,
            wf_record_details,
            wf_basic_information,
            wf_workflow_actions,
            wf_child_records,
            wf_access_filters,
            wf_title_label,
            wf_print,
            wf_notifications,
            wf_org_persons,
            wf_org_agreement_info,
            wf_org_reporting_obligations,
            wf_org_territories,
            wf_org_products,
            wf_org_roles,
            wf_org_organization,
            wf_org_benchmarking,
            wf_show_print_help,
            wf_show_custom_url_help,
            wf_icon,
            wf_default_parent_wf,
            wf_default_parent_wf_label,
            wf_default_child_wf,
            wf_default_child_wf_label,
            wf_default_details_form,
            wf_description,
            wf_task_create_role,
            wf_upload_to_working_on_init,
            wf_cs_threshold_high,
            wf_cs_threshold_low,
            wf_task_create_options,
            wf_type,
            wf_correspondence_in,
            wf_correspondence_email,
            wf_title_overwrite_tag,
            wf_description_switch,
            wf_notes_switch,
            wf_summary_switch,
            wf_summary_id,
            wf_priority_sql,
            wf_worklist_id,
            last_modified_date,
            entity_id,
            nullified_date,
            gom_wf_id,
            wf_show_last_default,
            wf_show_open_default,
            wf_show_completed_default
        )
            select
                wf_id,
                wf_name,
                wf_owner_id,
                wf_createtime,
                wf_lastchanged,
                wf_recordprefix,
                wf_coreprocess,
                wf_process_workflow_allocation,
                wf_kpi_low,
                wf_kpi_high,
                wf_sortorder,
                wf_lock_proc_rec_on_complete,
                wf_enabled,
                wf_link_study,
                wf_link_product,
                wf_link_orgentity,
                wf_link_territory,
                wf_link_type,
                wf_link_reportingdestination,
                wf_link_dueby,
                wf_link_customercomplaint,
                wf_link_medinfo,
                wf_childform,
                wf_link_assignedto,
                wf_record_details,
                wf_basic_information,
                wf_workflow_actions,
                wf_child_records,
                wf_access_filters,
                wf_title_label,
                wf_print,
                wf_notifications,
                wf_org_persons,
                wf_org_agreement_info,
                wf_org_reporting_obligations,
                wf_org_territories,
                wf_org_products,
                wf_org_roles,
                wf_org_organization,
                wf_org_benchmarking,
                wf_show_print_help,
                wf_show_custom_url_help,
                wf_icon,
                wf_default_parent_wf,
                wf_default_parent_wf_label,
                wf_default_child_wf,
                wf_default_child_wf_label,
                wf_default_details_form,
                wf_description,
                wf_task_create_role,
                wf_upload_to_working_on_init,
                wf_cs_threshold_high,
                wf_cs_threshold_low,
                wf_task_create_options,
                wf_type,
                wf_correspondence_in,
                wf_correspondence_email,
                wf_title_overwrite_tag,
                wf_description_switch,
                wf_notes_switch,
                wf_summary_switch,
                wf_summary_id,
                wf_priority_sql,
                wf_worklist_id,
                last_modified_date,
                entity_id,
                nullified_date,
                gom_wf_id,
                wf_show_last_default,
                wf_show_open_default,
                wf_show_completed_default
            from
                gom_wf_load
            where
                entity_id = 1;

        commit;
    exception
        when no_data_found then
            log_error(
                p_procname => 'DO_GOM_WF',
                p_logtext  => 'No data found in GOM_WF_LOAD'
            );
        when others then
            log_error(
                p_procname => 'DO_GOM_WF',
                p_logtext  => dbms_utility.format_error_backtrace()
            );
            v_count := sql%rowcount;
            log_info(
                p_procname => 'DO_GOM_WF',
                p_logtext  => 'Inserted '
                             || v_count
                             || ' rows into GOM_WF'
            );

            v_count := null;
            raise;
    end do_gom_wf;

--Loads GOM_WF_TASKS data from the laod table.
    procedure do_gom_wf_tasks is
        v_count number;
    begin
        log_info(
            p_procname => 'DO_GOM_WF_TASKS',
            p_logtext  => 'Starting to load into GOM_WF_TASKS'
        );
        delete from gom_wf_tasks
        where
            entity_id = 1;

        v_count := sql%rowcount;
        log_info(
            p_procname => 'DO_GOM_WF_TASKS',
            p_logtext  => 'Deleted '
                         || v_count
                         || ' rows from GOM_WF_TASKS'
        );

        v_count := null;
        insert into gom_wf_tasks (
            wf_task_id,
            wf_id,
            wf_task_name,
            wf_task_description,
            wf_task_assignment_1,
            wf_task_escalation,
            wf_task_allow_attachments,
            wf_task_allow_sendback,
            wf_task_allow_routetocomplete,
            wf_task_daysallocated,
            wf_task_escalatedays,
            wf_task_type,
            wf_task_sortorder,
            wf_task_bot_function,
            wf_task_lock_proc_rec,
            wf_task_allowdateoverride,
            wf_task_kpi_high,
            wf_task_kpi_low,
            wf_task_escalation_workflow,
            wf_task_hide_on_individ_assign,
            wf_task_completion_notif,
            wf_task_notifydays,
            wf_notify_create_user,
            wf_task_creation_notification,
            wf_task_disabled,
            wf_task_show_notes,
            wf_task_incl_late_invest,
            wf_execute_field_validations,
            wf_task_condition,
            wf_task_autoassign,
            wf_task_assign_override,
            wf_task_assign_userid,
            wf_task_assign_userlevel,
            wf_task_bot_function_add,
            last_modified_date,
            entity_id,
            nullified_date,
            block_distribution,
            wf_task_createtime,
            wf_task_lastchanged,
            gom_wf_tasks_id
        )
            select
                wf_task_id,
                wf_id,
                wf_task_name,
                wf_task_description,
                wf_task_assignment_1,
                wf_task_escalation,
                wf_task_allow_attachments,
                wf_task_allow_sendback,
                wf_task_allow_routetocomplete,
                wf_task_daysallocated,
                wf_task_escalatedays,
                wf_task_type,
                wf_task_sortorder,
                wf_task_bot_function,
                wf_task_lock_proc_rec,
                wf_task_allowdateoverride,
                wf_task_kpi_high,
                wf_task_kpi_low,
                wf_task_escalation_workflow,
                wf_task_hide_on_individ_assign,
                wf_task_completion_notif,
                wf_task_notifydays,
                wf_notify_create_user,
                wf_task_creation_notification,
                wf_task_disabled,
                wf_task_show_notes,
                wf_task_incl_late_invest,
                wf_execute_field_validations,
                wf_task_condition,
                wf_task_autoassign,
                wf_task_assign_override,
                wf_task_assign_userid,
                wf_task_assign_userlevel,
                wf_task_bot_function_add,
                last_modified_date,
                entity_id,
                nullified_date,
                block_distribution,
                wf_task_createtime,
                wf_task_lastchanged,
                gom_wf_tasks_id
            from
                gom_wf_tasks_load
            where
                entity_id = 1;

        commit;
    exception
        when no_data_found then
            log_error(
                p_procname => 'DO_GOM_WF_TASKS',
                p_logtext  => 'No data found in GOM_WF_TASKS_LOAD'
            );
        when others then
            log_error(
                p_procname => 'DO_GOM_WF_TASKS',
                p_logtext  => dbms_utility.format_error_backtrace()
            );
            v_count := sql%rowcount;
            log_info(
                p_procname => 'DO_GOM_WF_TASKS',
                p_logtext  => 'Inserted '
                             || v_count
                             || ' rows into GOM_WF_TASKS'
            );

            v_count := null;
            raise;
    end do_gom_wf_tasks;

--Loads GOM_WF_TASK_ACTIONS data from the laod table.
    procedure do_gom_wf_task_actions is
        v_count number;
    begin
        log_info(
            p_procname => 'DO_GOM_WF_TASK_ACTIONS',
            p_logtext  => 'Starting to load into GOM_WF_TASK_ACTIONS'
        );
        delete from gom_wf_task_actions
        where
            entity_id = 1;

        v_count := sql%rowcount;
        log_info(
            p_procname => 'DO_GOM_WF_TASK_ACTIONS',
            p_logtext  => 'Deleted '
                         || v_count
                         || ' rows from GOM_WF_TASK_ACTIONS'
        );

        v_count := null;
        insert into gom_wf_task_actions (
            id,
            wf_task_action_id,
            wf_task_id,
            wf_task_action_sortorder,
            wf_task_action_type,
            wf_task_action_repeat,
            last_modified_date,
            entity_id,
            nullified_date,
            block_distribution,
            wf_id
        )
            select
                id,
                wf_task_action_id,
                wf_task_id,
                wf_task_action_sortorder,
                wf_task_action_type,
                wf_task_action_repeat,
                last_modified_date,
                entity_id,
                nullified_date,
                block_distribution,
                wf_id
            from
                gom_wf_task_actions_load
            where
                entity_id = 1;

        commit;
    exception
        when no_data_found then
            log_error(
                p_procname => 'DO_GOM_WF_TASK_ACTIONS',
                p_logtext  => 'No data found in GOM_WF_TASK_ACTIONS_LOAD'
            );
        when others then
            log_error(
                p_procname => 'DO_GOM_WF_TASK_ACTIONS',
                p_logtext  => dbms_utility.format_error_backtrace()
            );
            v_count := sql%rowcount;
            log_info(
                p_procname => 'DO_GOM_WF_TASK_ACTIONS',
                p_logtext  => 'Inserted '
                             || v_count
                             || ' rows into GOM_WF_TASK_ACTIONS'
            );

            v_count := null;
            raise;
    end do_gom_wf_task_actions;

--Loads GOM_WF_TASK_NOTIFICATIONS data from the laod table.
    procedure do_gom_wf_task_notifications is
        v_count number;
    begin
        log_info(
            p_procname => 'DO_GOM_WF_TASK_NOTIFICATIONS',
            p_logtext  => 'Starting to load into GOM_WF_TASK_NOTIFICATIONS'
        );
        delete from gom_wf_task_notifications
        where
            entity_id = 1;

        v_count := sql%rowcount;
        log_info(
            p_procname => 'DO_GOM_WF_TASK_NOTIFICATIONS',
            p_logtext  => 'Deleted '
                         || v_count
                         || ' rows from GOM_WF_TASK_NOTIFICATIONS'
        );

        v_count := null;
        insert into gom_wf_task_notifications (
            id,
            wf_id,
            wf_task_id,
            usergroup_id,
            notify_creator,
            notify_assignee,
            where_clause,
            in_app_notification,
            notify_assign_group,
            type,
            notification_message,
            mail_subject,
            rerouted,
            routeback,
            last_modified_date,
            entity_id,
            notify_master_org_only,
            ignore_task_role_access,
            block_distribution
        )
            select
                id,
                wf_id,
                wf_task_id,
                usergroup_id,
                notify_creator,
                notify_assignee,
                where_clause,
                in_app_notification,
                notify_assign_group,
                type,
                notification_message,
                mail_subject,
                rerouted,
                routeback,
                last_modified_date,
                entity_id,
                notify_master_org_only,
                ignore_task_role_access,
                block_distribution
            from
                gom_wf_task_notifications_load
            where
                entity_id = 1;

        commit;
    exception
        when no_data_found then
            log_error(
                p_procname => 'DO_GOM_WF_TASK_NOTIFICATIONS',
                p_logtext  => 'No data found in GOM_WF_TASK_NOTIFICATIONS_LOAD'
            );
        when others then
            log_error(
                p_procname => 'DO_GOM_WF_TASK_NOTIFICATIONS',
                p_logtext  => dbms_utility.format_error_backtrace()
            );
            v_count := sql%rowcount;
            log_info(
                p_procname => 'DO_GOM_WF_TASK_NOTIFICATIONS',
                p_logtext  => 'Inserted '
                             || v_count
                             || ' rows into GOM_WF_TASK_NOTIFICATIONS'
            );

            v_count := null;
            raise;
    end do_gom_wf_task_notifications;

--Loads GOM_TEMPLATES data from the laod table.
    procedure do_gom_templates is
        v_count number;
    begin
        log_info(
            p_procname => 'DO_GOM_TEMPLATES',
            p_logtext  => 'Starting to load into GOM_TEMPLATES'
        );
        delete from gom_templates
        where
            entity_id = 1;

        v_count := sql%rowcount;
        log_info(
            p_procname => 'DO_GOM_TEMPLATES',
            p_logtext  => 'Deleted '
                         || v_count
                         || ' rows from GOM_TEMPLATES'
        );

        v_count := null;
        insert into gom_templates (
            id,
            filename,
            process_id,
            workflow_id,
            template_name,
            modified,
            modified_by,
            template,
            type_id,
            last_modified_date,
            entity_id,
            nullified_date
        )
            select
                id,
                filename,
                process_id,
                workflow_id,
                template_name,
                modified,
                modified_by,
                template,
                type_id,
                last_modified_date,
                entity_id,
                nullified_date
            from
                gom_templates_load
            where
                entity_id = 1;

        commit;
    exception
        when no_data_found then
            log_error(
                p_procname => 'DO_GOM_TEMPLATES',
                p_logtext  => 'No data found in GOM_TEMPLATES_LOAD'
            );
        when others then
            log_error(
                p_procname => 'DO_GOM_TEMPLATES',
                p_logtext  => dbms_utility.format_error_backtrace()
            );
            v_count := sql%rowcount;
            log_info(
                p_procname => 'DO_GOM_TEMPLATES',
                p_logtext  => 'Inserted '
                             || v_count
                             || ' rows into GOM_TEMPLATES'
            );

            v_count := null;
            raise;
    end do_gom_templates;

--Loads GOM_TEMPLATE_PARAMETERS data from the laod table.
    procedure do_gom_template_parameters is
        v_count number;
    begin
        log_info(
            p_procname => 'DO_GOM_TEMPLATE_PARAMETERS',
            p_logtext  => 'Starting to load into GOM_TEMPLATE_PARAMETERS'
        );
        delete from gom_template_parameters
        where
            entity_id = 1;

        v_count := sql%rowcount;
        log_info(
            p_procname => 'DO_GOM_TEMPLATE_PARAMETERS',
            p_logtext  => 'Deleted '
                         || v_count
                         || ' rows from GOM_TEMPLATE_PARAMETERS'
        );

        v_count := null;
        insert into gom_template_parameters (
            id,
            template_id,
            template_placeholder,
            placeholder_type,
            placeholder_data,
            placeholder_ir_region_id,
            placeholder_ir_page_id,
            placeholder_ir_saved_report,
            placeholder_ir_parameters,
            last_modified_date,
            entity_id,
            placeholder_requirements
        )
            select
                id,
                template_id,
                template_placeholder,
                placeholder_type,
                placeholder_data,
                placeholder_ir_region_id,
                placeholder_ir_page_id,
                placeholder_ir_saved_report,
                placeholder_ir_parameters,
                last_modified_date,
                entity_id,
                placeholder_requirements
            from
                gom_template_parameters_load
            where
                entity_id = 1;

        commit;
    exception
        when no_data_found then
            log_error(
                p_procname => 'DO_GOM_TEMPLATE_PARAMETERS',
                p_logtext  => 'No data found in GOM_TEMPLATE_PARAMETERS_LOAD'
            );
        when others then
            log_error(
                p_procname => 'DO_GOM_TEMPLATE_PARAMETERS',
                p_logtext  => dbms_utility.format_error_backtrace()
            );
            v_count := sql%rowcount;
            log_info(
                p_procname => 'DO_GOM_TEMPLATE_PARAMETERS',
                p_logtext  => 'Inserted '
                             || v_count
                             || ' rows into GOM_TEMPLATE_PARAMETERS'
            );

            v_count := null;
            raise;
    end do_gom_template_parameters;

--Loads GOM_USERGROUPS data from the laod table.
    procedure do_gom_usergroups is
        v_count number;
    begin
        log_info(
            p_procname => 'DO_GOM_USERGROUPS',
            p_logtext  => 'Starting to load into GOM_USERGROUPS'
        );
        delete from gom_usergroups
        where
            entity_id = 1;

        v_count := sql%rowcount;
        log_info(
            p_procname => 'DO_GOM_USERGROUPS',
            p_logtext  => 'Deleted '
                         || v_count
                         || ' rows from GOM_USERGROUPS'
        );

        v_count := null;
        insert into gom_usergroups (
            usergroup_id,
            usergroup_name,
            usergroup_createtime,
            usergroup_lastchanged,
            usergroup_processid,
            usergroup_limit_to_group,
            usergroup_factory,
            sync_with_sso,
            sync_with_sso_group_name,
            usergroup_description,
            last_modified_date,
            entity_id,
            nullified_date
        )
            select
                usergroup_id,
                usergroup_name,
                usergroup_createtime,
                usergroup_lastchanged,
                usergroup_processid,
                usergroup_limit_to_group,
                usergroup_factory,
                sync_with_sso,
                sync_with_sso_group_name,
                usergroup_description,
                last_modified_date,
                entity_id,
                nullified_date
            from
                gom_usergroups_load
            where
                entity_id = 1;

        commit;
    exception
        when no_data_found then
            log_error(
                p_procname => 'DO_GOM_USERGROUPS',
                p_logtext  => 'No data found in GOM_USERGROUPS'
            );
        when others then
            log_error(
                p_procname => 'DO_GOM_USERGROUPS',
                p_logtext  => dbms_utility.format_error_backtrace()
            );
            v_count := sql%rowcount;
            log_info(
                p_procname => 'DO_GOM_USERGROUPS',
                p_logtext  => 'Inserted '
                             || v_count
                             || ' rows into GOM_USERGROUPS'
            );

            v_count := null;
            raise;
    end do_gom_usergroups;

--Copy Entity specific config to specific entity IDs
    procedure do_system_config_single_tenants (
        p_entity_id in number
    ) is
        v_count number;
    begin
        log_info(
            p_procname => 'DO_SYSTEM_CONFIG_SINGLE_TENANTS',
            p_logtext  => 'Starting to copy entity specific values to ' || to_char(p_entity_id)
        );

        merge into gom_lv tgt
        using (
            select
                lv_id,
                lv_lastchanged,
                lv_refname,
                lv_refid,
                lv_numval1,
                lv_numval2,
                lv_charval1,
                lv_charval2,
                lv_dateval1,
                lv_dateval2,
                lv_sortorder,
                lv_createtime,
                lv_charval3,
                lv_limit_to_process,
                lv_limit_to_group,
                lv_factorylocked,
                lv_numval3,
                lv_charval4,
                lv_charval5,
                lv_charval6,
                lv_charval7,
                lv_is_factory,
                lv_requirement,
                lv_numval4,
                last_modified_date,
                nullified_date,
                entity_id,
                entity_specific,
                enviroment_specific,
                block_distribution,
                lv_language_code,
                lv_charval8,
                lv_charval9,
                lv_numval5,
                lv_numval6
            from
                gom_lv
            where
                    entity_id = 1
                and lv_refid = 45
                and entity_specific = 1
                and nullified_date is null
        ) src on ( tgt.lv_charval1 = src.lv_charval1
                   and tgt.lv_charval3 = src.lv_charval3
                   and tgt.entity_id = p_entity_id )
        when not matched then
        insert (
            tgt.lv_id,
            tgt.lv_lastchanged,
            tgt.lv_refname,
            tgt.lv_refid,
            tgt.lv_numval1,
            tgt.lv_numval2,
            tgt.lv_charval1,
            tgt.lv_charval2,
            tgt.lv_dateval1,
            tgt.lv_dateval2,
            tgt.lv_sortorder,
            tgt.lv_createtime,
            tgt.lv_charval3,
            tgt.lv_limit_to_process,
            tgt.lv_limit_to_group,
            tgt.lv_factorylocked,
            tgt.lv_numval3,
            tgt.lv_charval4,
            tgt.lv_charval5,
            tgt.lv_charval6,
            tgt.lv_charval7,
            tgt.lv_is_factory,
            tgt.lv_requirement,
            tgt.lv_numval4,
            tgt.nullified_date,
            tgt.entity_id,
            tgt.entity_specific,
            tgt.enviroment_specific,
            tgt.block_distribution,
            tgt.lv_language_code,
            tgt.lv_charval8,
            tgt.lv_charval9,
            tgt.lv_numval5,
            tgt.lv_numval6 )
        values
            ( halo.gom_lv_seq.nextval,
              src.lv_lastchanged,
              src.lv_refname,
              src.lv_refid,
              src.lv_numval1,
              src.lv_numval2,
              src.lv_charval1,
              null, --copy the blank value
              src.lv_dateval1,
              src.lv_dateval2,
              src.lv_sortorder,
              src.lv_createtime,
              src.lv_charval3,
              src.lv_limit_to_process,
              src.lv_limit_to_group,
              src.lv_factorylocked,
              src.lv_numval3,
              src.lv_charval4,
              src.lv_charval5,
              src.lv_charval6,
              src.lv_charval7,
              src.lv_is_factory,
              src.lv_requirement,
              src.lv_numval4,
              src.nullified_date,
              p_entity_id,
              src.entity_specific,
              src.enviroment_specific,
              src.block_distribution,
              src.lv_language_code,
              src.lv_charval8,
              src.lv_charval9,
              src.lv_numval5,
              src.lv_numval6 );

        commit;
    exception
        when no_data_found then
            log_info(
                p_procname => 'DO_SYSTEM_CONFIG_SINGLE_TENANTS',
                p_logtext  => 'No entity specific data found that needs copying'
            );
        when others then
            log_error(
                p_procname => 'DO_SYSTEM_CONFIG_SINGLE_TENANTS',
                p_logtext  => dbms_utility.format_error_backtrace()
            );
            v_count := sql%rowcount;
            log_info(
                p_procname => 'DO_SYSTEM_CONFIG_SINGLE_TENANTS',
                p_logtext  => 'Merged '
                             || v_count
                             || ' system config entries into entity '
                             || to_char(p_entity_id)
            );

            raise;
    end do_system_config_single_tenants;

    procedure do_all_tenants is
    begin
        for tenant in (
            select
                entity_id
            from
                gom_halo_entities
        ) loop
            do_system_config_single_tenants(p_entity_id => tenant.entity_id);
            do_codelists_single(p_entity_id => tenant.entity_id);
        end loop;
    end do_all_tenants;

--Copies non system config that's entity specific to other tenants.
/*CURRENT LIMITATIONS: evaluates only at a codelist level (refid 15) and only copies the whole refid if there is no entry for that refid in the target entity*/
    procedure do_codelists_single (
        p_entity_id in number
    ) is
    begin
        declare
            v_count number;
            refid   number;
            cursor todo is
            select
                lv_numval1
            from
                gom_lv main
            where
                    lv_refid = 15
                and entity_specific = 1
                and entity_id = 1
                and nullified_date is null
                and not exists (
                    select
                        1
                    from
                        gom_lv
                    where
                            lv_refid = main.lv_numval1
                        and entity_id = p_entity_id
                );

        begin
            open todo;
            loop
                fetch todo into refid;
                exit when todo%notfound;
                log_info(
                    p_procname => 'DO_CODELISTS_SINGLE',
                    p_logtext  => 'Loading LV refid '
                                 || to_char(refid)
                                 || ' into entity '
                                 || to_char(p_entity_id)
                );

                begin
                    insert into gom_lv tgt (
                        tgt.lv_id,
                        tgt.lv_lastchanged,
                        tgt.lv_refname,
                        tgt.lv_refid,
                        tgt.lv_numval1,
                        tgt.lv_numval2,
                        tgt.lv_charval1,
                        tgt.lv_charval2,
                        tgt.lv_dateval1,
                        tgt.lv_dateval2,
                        tgt.lv_sortorder,
                        tgt.lv_createtime,
                        tgt.lv_charval3,
                        tgt.lv_limit_to_process,
                        tgt.lv_limit_to_group,
                        tgt.lv_factorylocked,
                        tgt.lv_numval3,
                        tgt.lv_charval4,
                        tgt.lv_charval5,
                        tgt.lv_charval6,
                        tgt.lv_charval7,
                        tgt.lv_is_factory,
                        tgt.lv_requirement,
                        tgt.lv_numval4,
                        tgt.nullified_date,
                        tgt.entity_id,
                        tgt.entity_specific,
                        tgt.enviroment_specific,
                        tgt.block_distribution,
                        tgt.lv_language_code,
                        tgt.lv_charval8,
                        tgt.lv_charval9,
                        tgt.lv_numval5,
                        tgt.lv_numval6
                    )
                        (
                            select
                                halo.gom_lv_seq.nextval,
                                src.lv_lastchanged,
                                src.lv_refname,
                                src.lv_refid,
                                src.lv_numval1,
                                src.lv_numval2,
                                src.lv_charval1,
                                src.lv_charval2,
                                src.lv_dateval1,
                                src.lv_dateval2,
                                src.lv_sortorder,
                                src.lv_createtime,
                                src.lv_charval3,
                                src.lv_limit_to_process,
                                src.lv_limit_to_group,
                                src.lv_factorylocked,
                                src.lv_numval3,
                                src.lv_charval4,
                                src.lv_charval5,
                                src.lv_charval6,
                                src.lv_charval7,
                                src.lv_is_factory,
                                src.lv_requirement,
                                src.lv_numval4,
                                src.nullified_date,
                                p_entity_id,
                                src.entity_specific,
                                src.enviroment_specific,
                                src.block_distribution,
                                src.lv_language_code,
                                src.lv_charval8,
                                src.lv_charval9,
                                src.lv_numval5,
                                src.lv_numval6
                            from
                                gom_lv src
                            where
                                    lv_refid = refid
                                and entity_id = 1
                                and nullified_date is null
                        );

                exception
                    when no_data_found then
                        log_error(
                            p_procname => 'DO_CODELISTS_SINGLE',
                            p_logtext  => 'No data found for refid ' || to_char(refid)
                        );
                    when others then
                        log_error(
                            p_procname => 'DO_CODELISTS_SINGLE',
                            p_logtext  => dbms_utility.format_error_backtrace()
                        );
                        v_count := sql%rowcount;
                        log_info(
                            p_procname => 'DO_CODELISTS_SINGLE',
                            p_logtext  => 'Inserted '
                                         || v_count
                                         || ' rows into GOM_LV for refid '
                                         || to_char(refid)
                        );

                        v_count := null;
                        raise;
                end;

            end loop;

            commit;
        end;
    end do_codelists_single;

    procedure do_all is
    begin
        if k_do_gom_lv then
            do_gom_lv_metadata;
            do_gom_lv_other;
            if k_do_gom_lv_sysconfig then
                do_gom_lv_system;
            end if;
        end if;
        if k_do_usergroups then
            halo_db_util.disable_tbl_constraints(
                p_table        => 'GOM_USERGROUPS',
                p_cascade      => true,
                p_raise_errors => true
            );

            do_gom_usergroups;
            halo_db_util.enable_tbl_constraints(
                p_table        => 'GOM_USERGROUPS',
                p_raise_errors => true
            );
        end if;

        if k_do_wf then
            halo_db_util.disable_tbl_constraints(
                p_table        => 'GOM_WF',
                p_cascade      => true,
                p_raise_errors => true
            );

            halo_db_util.disable_tbl_constraints(
                p_table        => 'GOM_WF_TASKS',
                p_cascade      => true,
                p_raise_errors => true
            );

            halo_db_util.disable_tbl_constraints(
                p_table        => 'GOM_WF_TASK_ACTIONS',
                p_cascade      => true,
                p_raise_errors => true
            );

            halo_db_util.disable_tbl_constraints(
                p_table        => 'GOM_WF_TASK_NOTIFICATIONS',
                p_cascade      => true,
                p_raise_errors => true
            );

            do_gom_wf;
            do_gom_wf_tasks;
            do_gom_wf_task_actions;
            do_gom_wf_task_notifications;
            halo_db_util.enable_tbl_constraints(
                p_table        => 'GOM_WF',
                p_raise_errors => true
            );
            halo_db_util.enable_tbl_constraints(
                p_table        => 'GOM_WF_TASKS',
                p_raise_errors => true
            );
            halo_db_util.enable_tbl_constraints(
                p_table        => 'GOM_WF_TASK_ACTIONS',
                p_raise_errors => true
            );
            halo_db_util.enable_tbl_constraints(
                p_table        => 'GOM_WF_TASK_NOTIFICATIONS',
                p_raise_errors => true
            );
        end if;

        if k_do_template then
            do_gom_templates;
            do_gom_template_parameters;
        end if;
        if k_do_tenants then
            do_all_tenants;
        end if;
        reset_sequnces;
    end do_all;

    procedure truncate_all is
    begin
--burn all the load tables to the ground
        execute immediate 'truncate table gom_lv_load';
        execute immediate 'truncate table gom_lv_metadata_load';
        execute immediate 'truncate table GOM_WF_LOAD';
        execute immediate 'truncate table GOM_WF_TASKS_LOAD';
        execute immediate 'truncate table GOM_WF_TASK_ACTIONS_LOAD';
        execute immediate 'truncate table GOM_WF_TASK_NOTIFICATIONS_LOAD';
        execute immediate 'truncate table GOM_TEMPLATES_LOAD';
        execute immediate 'truncate table GOM_TEMPLATE_PARAMETERS_LOAD';
        execute immediate 'truncate table GOM_USERGROUPS_LOAD';
    end truncate_all;

    procedure reset_sequnces is
    begin
        declare
            v_data_default_clob    clob;
            v_data_default_varchar varchar2(4000);
            v_seq_name             varchar2(200);
            v_seq_owner            varchar2(200);
        begin
            for rec in (
                select
                    owner,
                    table_name,
                    column_name,
                    data_default
                from
                    all_tab_columns
                where
                    data_default is not null
                    and owner = 'HALODB'
            ) loop
                begin
                    v_data_default_clob := to_clob(rec.data_default);
                    v_data_default_varchar := dbms_lob.substr(v_data_default_clob, 4000, 1);
                    if lower(v_data_default_varchar) like '%nextval%' then
                        v_seq_name := substr(v_data_default_varchar,
                                             instr(v_data_default_varchar, '.', 1, 1) + 1,
                                             instr(v_data_default_varchar, '.', 1, 2) - instr(v_data_default_varchar, '.', 1, 1) - 1)
                                             ;

                        v_seq_owner := substr(v_data_default_varchar,
                                              1,
                                              instr(v_data_default_varchar, '.', 1, 1) - 1);

                        halo_db_util.align_sequence_val(
                            p_table_owner    => rec.owner,
                            p_table_name     => rec.table_name,
                            p_column_name    => rec.column_name,
                            p_sequence_owner => v_seq_owner,
                            p_sequence_name  => v_seq_name
                        );

                    end if;

                exception
                    when others then
                        continue;
                end;
            end loop;

        end;
    end reset_sequnces;

end config_load;
/

