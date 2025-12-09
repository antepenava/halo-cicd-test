-- liquibase formatted sql
-- changeset HALO:1764329073981 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_sae_listing_v1.sql
-- sqlcl_snapshot src/database/halo/views/view_sae_listing_v1.sql:null:82a135116ea322187bd5018eb0921e9d64cfef0d:create

create or replace force editionable view halo.view_sae_listing_v1 (
    json
) as
    with event_product as (
        select distinct
            main.incident_master_id,
            main.record_revision,
            main.incident_sender_unique_report_id,
            main.incident_drug_role,
            main.incident_drug_coded_name_mpid,
            main.incident_drug_coded_name,
            main.incident_drug_reported_name,
            main.incident_study_number,
            main.incident_patient_investigation_id,
            main.incident_event_meddra_soc_d,
            main.incident_event_meddra_pt_d,
            main.incident_event_as_reported,
            main.incident_event_start_date,
            main.incident_event_stop_date,
            main.incident_drug_dosage_admin_start_end_date_distinct_d,
            main.incident_drug_administration_duration_d,
            main.incident_drug_event_assessment_result_worsecase_d,
            main.incident_event_outcome,
            main.incident_drug_action_taken,
            main.susar_d,
            main.incident_drug_event_listedness_primary,
            main.entity_id,
            main.incident_event_id,
            main.record_revision_deactivated,
            main.incident_product_sort_order,
            main.incident_event_sort_order,
            main2.incident_drug_coded_name_mpid                        as incident_drug_coded_name_mpid_ps,
            main2.incident_drug_coded_name                             as incident_drug_coded_name_ps,
            main2.incident_drug_reported_name                          as incident_drug_reported_name_ps,
            main2.incident_drug_dosage_admin_start_end_date_distinct_d as incident_drug_dosage_admin_start_end_date_distinct_d_ps,
            main2.incident_drug_administration_duration_d              as incident_drug_administration_duration_d_ps,
            main2.incident_drug_event_assessment_result_worsecase_d    as incident_drug_event_assessment_result_worsecase_d_ps,
            main2.incident_drug_action_taken                           as incident_drug_action_taken_ps,
            main2.incident_drug_event_listedness_primary               as incident_drug_event_listedness_primary_ps
        from
                 icsr_event_product_line main
            inner join halo.func_report_list_criteria_aggr(to_number(v('P119_MASTER_ID')),
                                                           1,
                                                           1)                      fun on fun.master_id = main.incident_master_id
                                                                     and fun.revision = main.record_revision
                                                                     and fun.product_id = main.incident_product_id
                                                                     and fun.event_id = main.incident_event_id
            left join icsr_event_product_line main2                        -- HLP-15461
             on main.incident_master_id = main2.incident_master_id
                                                       and main.record_revision = main2.record_revision
                                                       and main2.incident_product_sort_order = 1
        where
    -- MAIN.INCIDENT_PRODUCT_SORT_ORDER=1       --HLP-15461
                upper(main.incident_drug_role) = 'SUSPECT'
            and upper(main.record_revision_deactivated) = 'NO'
    )
    select
            json_object(
                'COL4' value nvl(col4, 'UNK'),
                        'COL1' value nvl(col1, 'UNK'),
                        'COL3' value nvl(col3, 'UNK'),
                        'COL5' value nvl(col5, 'UNK'),
                        'COL6' value nvl(col6, 'UNK'),
                        'COL7' value nvl(col7, 'UNK'),
                        'COL8' value nvl(col8, 'UNK'),
                        'COL9' value nvl(col9, 'UNK'),
                        'COL10' value nvl(col10, 'UNK'),
                        'COL11' value nvl(col11, 'UNK'),
                        'COL12' value nvl(col12, 'UNK'),
                        'COL13' value nvl(col13, 'UNK'),
                        'COL14' value nvl(col14, 'UNK'),
                        'COL15' value nvl(col15, 'UNK'),
                        'COL17' value nvl(
                    ltrim((
                        case
                            when temp_2a = 1 then
                                'Results in Death'
                        end
                        ||
                        case
                            when temp_2b = 1 then
                                '; Life Threatening'
                        end
                        ||
                        case
                            when temp_2c = 1 then
                                '; Caused / Prolonged Hospitalisation'
                        end
                        ||
                        case
                            when temp_2d = 1 then
                                '; Disabling / Incapacitating'
                        end
                        ||
                        case
                            when temp_2e = 1 then
                                '; Congenital Anomaly / Birth Defect'
                        end
                        ||
                        case
                            when temp_2f = 1 then
                                '; Other Medically Important Condition'
                        end
                    ), ';'),
                    'UNK'
                ),
                        'COL18' value decode(col18, 1, '*', ' '),
                        'COL19' value nvl(col19, 'UNK')
            )
        json
    from
        (
            select
                incident_master_id,
                listagg(distinct incident_sender_unique_report_id, '; ' on overflow truncate '...' without count)  as col4,
                listagg(distinct
                    case
                        when incident_drug_coded_name_mpid_ps is not null then
                            incident_drug_coded_name_mpid_ps         -- HLP-15461
                        when incident_drug_coded_name_ps is not null then
                            incident_drug_coded_name_ps                      -- HLP-15461
                        when incident_drug_reported_name_ps is not null then
                            incident_drug_reported_name_ps                -- HLP-15461
                    end, '; ' on overflow truncate '...' without count)                                                   as col1, --HLP-15461
                listagg(distinct incident_study_number, '; ' on overflow truncate '...' without count)             as col3,
                listagg(distinct incident_patient_investigation_id, '; ' on overflow truncate '...' without count) as col5,
                listagg(distinct incident_event_meddra_soc_d, '; ' on overflow truncate '...' without count) within group(
                order by
                    incident_event_sort_order
                )                                                                                                  as col6,
                listagg(distinct incident_event_meddra_pt_d, '; ' on overflow truncate '...' without count) within group(
                order by
                    incident_event_sort_order
                )                                                                                                  as col7,
                listagg(distinct incident_event_as_reported, '; ' on overflow truncate '...' without count) within group(
                order by
                    incident_event_sort_order
                )                                                                                                  as col8,
                min(incident_event_start_date)                                                                     as col9,
                max(incident_event_stop_date)                                                                      as col10,
                listagg(distinct incident_drug_dosage_admin_start_end_date_distinct_d_ps, '; ' on overflow truncate '...' without count
                ) within group(
                order by
                    incident_event_sort_order
                )                                                                                                  as col11, --HLP-15461
                listagg(distinct incident_drug_administration_duration_d_ps, '; ' on overflow truncate '...' without count) within group
                (
                order by
                    incident_event_sort_order
                )                                                                                                  as col12, --HLP-15461
                listagg(distinct incident_drug_event_assessment_result_worsecase_d_ps, '; ' on overflow truncate '...' without count)
                within group(
                order by
                    incident_event_sort_order
                )                                                                                                  as col13, --HLP-15461
                listagg(distinct incident_event_outcome, '; ' on overflow truncate '...' without count) within group(
                order by
                    incident_event_sort_order
                )                                                                                                  as col14,
                listagg(distinct incident_drug_action_taken_ps, '; ' on overflow truncate '...' without count) within group(
                order by
                    incident_event_sort_order
                )                                                                                                  as col15,--HLP-15461
                max(
                    case
                        when upper(gee.e_i_3_2a) = 'TRUE' then
                            1
                        else
                            0
                    end
                )                                                                                                  as temp_2a,
                max(
                    case
                        when upper(gee.e_i_3_2b) = 'TRUE' then
                            1
                        else
                            0
                    end
                )                                                                                                  as temp_2b,
                max(
                    case
                        when upper(gee.e_i_3_2c) = 'TRUE' then
                            1
                        else
                            0
                    end
                )                                                                                                  as temp_2c,
                max(
                    case
                        when upper(gee.e_i_3_2d) = 'TRUE' then
                            1
                        else
                            0
                    end
                )                                                                                                  as temp_2d,
                max(
                    case
                        when upper(gee.e_i_3_2e) = 'TRUE' then
                            1
                        else
                            0
                    end
                )                                                                                                  as temp_2e,
                max(
                    case
                        when upper(gee.e_i_3_2f) = 'TRUE' then
                            1
                        else
                            0
                    end
                )                                                                                                  as temp_2f,
                max(distinct
                    case
                        when upper(susar_d) = 'SUSAR' then
                            1
                        else
                            0
                    end
                )                                                                                                  as col18,
                listagg(distinct incident_drug_event_listedness_primary_ps, '; ' on overflow truncate '...' without count) within group
                (
                order by
                    incident_event_sort_order
                )                                                                                                  as col19  --HLP-15461
            from
                     event_product iepl
                inner join gom_e2br3_e gee on iepl.incident_master_id = gee.master_id
                                              and iepl.incident_event_id = gee.id
                                              and iepl.record_revision = gee.revision
                                              and iepl.entity_id = gee.entity_id
            group by
                incident_master_id
        );

