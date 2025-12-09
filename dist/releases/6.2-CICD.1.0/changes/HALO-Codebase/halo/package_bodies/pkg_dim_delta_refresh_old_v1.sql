-- liquibase formatted sql
-- changeset HALO:1764246388718 stripComments:false  logicalFilePath:HALO-Codebase\halo\package_bodies\pkg_dim_delta_refresh_old_v1.sql
-- sqlcl_snapshot src/database/halo/package_bodies/pkg_dim_delta_refresh_old_v1.sql:null:4529e66b740c328b3507da1ed6b551cc2f438710:create

create or replace package body halo.pkg_dim_delta_refresh_old_v1 as

    procedure proc_aggr_delta_refresh is
/******************************************************************************
   NAME:       PROC_AGGR_DELTA_REFRESH
   PURPOSE:    ETL Procedure for data refresh in Dimension table
   AUTHOR:     Utkarsh

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/07/16  UKS     1. Created this Procedure
******************************************************************************/
        v_db_object   varchar2(4000) := 'PKG_DIM_DELTA_REFRESH_OLD_V1.PROC_AGGR_DELTA_REFRESH';
        v_last_run    timestamp(6);
        v_sql         varchar2(4000);
        v_current_run timestamp(6);
        v_flag        number;
    begin
        gom_set_session_tz;
        v_flag := 0;
--SYSDATE NEED TO BE CAPTURED IN A VARIABLE AND V_LAST_RUN SHALL BE UPDATED BEFORE THE END OF CODE
        begin
            select
                systimestamp
            into v_current_run
            from
                dual;

        exception
            when others then
                pkg_dim_delta_refresh_old_v1.proc_delta_error_log('ERROR WHILE FETCHING CURRENT DATE '
                                                                  || ' '
                                                                  || sqlerrm
                                                                  || ' '
                                                                  || sqlcode
                                                                  || ' '
                                                                  || dbms_utility.format_error_backtrace, v_db_object, 1);

                return;
        end;

        pkg_dim_delta_refresh_old_v1.proc_delta_activity_log('ACTIVITY STATUS : START DELTA ' || v_db_object, 1);

---Fetching last refresh date/time
        begin
            select
                to_timestamp(value)
            into v_last_run
            from
                halo.dimension_configuration
            where
--                        parameter = 'ICSR_REV_PL_LAST_RUN'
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
                pkg_dim_delta_refresh_old_v1.proc_delta_error_log('ERROR WHILE FETCHING last refresh date/time FROM dimension_configuration TABLE '
                                                                  || ' '
                                                                  || sqlerrm
                                                                  || ' '
                                                                  || sqlcode
                                                                  || ' '
                                                                  || dbms_utility.format_error_backtrace, v_db_object, 1);

                return;
        end;

 ---loop for entity list
        begin
            for data in (
                select
                    entity_id
                from
                    halo.gom_halo_all_entity_ids
            ) loop
                halo_ctx.set_context(
                    p_name  => 'halo_entity_id',
                    p_value => data.entity_id
                );
                begin
                    v_sql := 'DELETE from halo.dimension_refresh where entity_id =' || data.entity_id;
                    execute immediate ( v_sql );
                exception
                    when others then
                        v_flag := 1;
                        pkg_dim_delta_refresh_old_v1.proc_delta_error_log('ERROR WHILE truncating table  dimension_refresh'
                                                                          || ' '
                                                                          || sqlerrm
                                                                          || ' '
                                                                          || sqlcode
                                                                          || ' '
                                                                          || dbms_utility.format_error_backtrace, v_db_object, 1);

                        rollback;
                        return;
                end;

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
                        and gpm.entity_id = data.entity_id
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
--                                                    AND gea.revision = gpm.revision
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

            end loop;

            commit;
            pkg_dim_delta_refresh_old_v1.proc_delta_activity_log('ACTIVITY STATUS : Completed DELTA ' || v_db_object, 1);
        exception
            when others then
                pkg_dim_delta_refresh_old_v1.proc_delta_error_log('ERROR WHILE inserting into dimension_refresh TABLE '
                                                                  || ' '
                                                                  || sqlerrm
                                                                  || ' '
                                                                  || sqlcode
                                                                  || ' '
                                                                  || dbms_utility.format_error_backtrace, v_db_object, 1);

                rollback;
                return;
        end;

        begin
            pkg_mart_revision_per_line_import_old_v1.proc_incr_load();
            pkg_mart_evnt_prod_line_import_old_v1.proc_incr_load();
            pkg_mart_case_per_line_import_old_v1.proc_incr_load();
            pkg_mart_submission_per_line_import_old_v1.proc_incr_load();
            pkg_mart_activities_per_line_import_old_v1.proc_incr_load();
        exception
            when others then
                pkg_dim_delta_refresh_old_v1.proc_delta_error_log('ERROR WHILE UPDATING DIMENSIONS '
                                                                  || ' '
                                                                  || sqlerrm
                                                                  || ' '
                                                                  || sqlcode
                                                                  || ' '
                                                                  || dbms_utility.format_error_backtrace, v_db_object, 1);

                rollback;
                return;
        end;

        begin
            update halo.dimension_configuration
            set
                value = v_current_run
            where
--                        parameter = 'ICSR_REV_PL_LAST_RUN' -- need to change name, should be common for all dimension
                    parameter = 'DIM_DELTA_REFRESH_LAST_RUN'
                and entity_id = 1;

            commit;
        exception
            when others then
                rollback;
                pkg_dim_delta_refresh_old_v1.proc_delta_error_log('ERROR WHILE UPDATING CURRENT DATE IN TABLE dimension_configuration '
                                                                  || ' '
                                                                  || sqlerrm
                                                                  || ' '
                                                                  || sqlcode
                                                                  || ' '
                                                                  || dbms_utility.format_error_backtrace, v_db_object, 1);

        end;

--        END IF;
    exception
        when others then
            rollback;
            pkg_dim_delta_refresh_old_v1.proc_delta_error_log('ERROR in PROC_AGGR_DELTA_REFRESH '
                                                              || ' '
                                                              || sqlerrm
                                                              || ' '
                                                              || sqlcode
                                                              || ' '
                                                              || dbms_utility.format_error_backtrace, v_db_object, 1);

            pkg_dim_delta_refresh_old_v1.proc_delta_activity_log('ACTIVITY STATUS : ERROR in DELTA ' || v_db_object, 1);
            return;
    end;

    procedure proc_delta_activity_log (
        acty_desc varchar2,
        entity_id number
    ) is
	    /******************************************************************************
   NAME:       PROC_DELTA_ACTIVITY_LOG
   PURPOSE:    Created for logging start/stop time for delta refresh
   AUTHOR:     Utkarsh

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/07/16  UKS     1. Created this Procedure
******************************************************************************/
        v_db_object varchar2(4000) := 'PKG_DIM_DELTA_REFRESH_OLD_V1.proc_delta_activity_log';
    begin
        insert into halo.dimension_execution_log (
            activity_id,
            activity_description,
            activity_time,
            activity_entity_id
        ) values ( seq_mart_actvy_log.nextval,
                   acty_desc,
                   current_timestamp,
                   entity_id );

        commit;
    exception
        when others then
            rollback;
            proc_delta_error_log('ERROR WHILE LOGGING DATA IN ACTVY_LOG '
                                 || sqlerrm
                                 || sqlcode
                                 || ' '
                                 || dbms_utility.format_error_backtrace, v_db_object, null);

    end;

    procedure proc_delta_error_log (
        er_desc   varchar2,
        er_obj    varchar2,
        entity_id number
    ) is
	      /******************************************************************************
   NAME:       PROC_DELTA_ERROR_LOG
   PURPOSE:    Created for logging error during data load
   AUTHOR:     Utkarsh

   Ver        Date        Author     Description
   ---------  ----------  ---------  ------------------------------------
   1.0        2024/07/16  UKS     1. Created this Procedure
******************************************************************************/
        pragma autonomous_transaction;
    begin
        insert into halo.dimension_stage_error_log (
            error_id,
            error_description,
            error_time,
            error_object,
            error_entity_id
        ) values ( seq_mart_err_log.nextval,
                   er_desc,
                   current_timestamp,
                   er_obj,
                   entity_id );

        commit;
    exception
        when others then
            raise;
    end;

end pkg_dim_delta_refresh_old_v1;
/

