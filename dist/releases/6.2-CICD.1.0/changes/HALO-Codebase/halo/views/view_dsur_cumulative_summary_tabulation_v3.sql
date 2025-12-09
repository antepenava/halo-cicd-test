-- liquibase formatted sql
-- changeset HALO:1764329048903 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_dsur_cumulative_summary_tabulation_v3.sql
-- sqlcl_snapshot src/database/halo/views/view_dsur_cumulative_summary_tabulation_v3.sql:null:23450127bd7bc58ad53c94becfb4d077e8df0805:create

create or replace force editionable view halo.view_dsur_cumulative_summary_tabulation_v3 (
    json
) as
    select
            json_object(
                'SOC' value soc,
                'PT' value pt,
                'IMP' value imp,
                'BLINDED' value blinded,
                'PLACEBO' value placebo,
                        'COMPARATOR' value comparator,
                'RN' value rn
            )
        json
    from
        (
            select
                case
                    when grouping(iepl.incident_event_meddra_soc_d) = 0 then
                        nvl(iepl.incident_event_meddra_soc_d, 'NOT CODED')
                    when grouping(iepl.incident_event_meddra_soc_d) = 1 then
                        'GRAND TOTAL'
                end                                        as soc,
                case
                    when grouping(iepl.incident_event_meddra_soc_d) = 0 then
                        nvl(iepl.incident_event_meddra_pt_d, 'NOT CODED')
                    when grouping(iepl.incident_event_meddra_soc_d) = 1 then
                        'NOT APPLICABLE'
                end                                        as pt,
                row_number()
                over(partition by iepl.incident_event_meddra_soc_d
                     order by
                         iepl.incident_event_meddra_soc_d
                )                                          as rn,
                grouping(iepl.incident_event_meddra_soc_d) as sort_order,
                count(distinct
                    case
                        when(
                            select
                                upper(gl.lv_charval1)
                            from
                                gom_lv gl
                            where
                                    gl.lv_refid = 102579
                                and gl.lv_numval1 = gxp.product_type
                                and upper(iepl.incident_drug_blinding_status) != 'YES'
                        ) = 'INVESTIGATIONAL MEDICINAL PRODUCT' then
                            incident_master_id
                    end
                )                                          as imp,
                count(distinct
                    case
                        when upper(incident_drug_blinding_status) = 'YES'
                --Added as per HLP:11723
                             or(
                            select
                                count(1)
                            from
                                gom_e2br3_g_k egk
                            where
                                    egk.master_id = iepl.incident_master_id
                                and egk.revision = iepl.record_revision
                                and egk.g_k_2_5 = 'true'
                                and egk.id = iepl.incident_product_id
                        ) > 0
                ----
                         then
                            incident_master_id
                    end
                )                                          as blinded,
                count(distinct
                    case
                        when(
                            select
                                upper(gl.lv_charval1)
                            from
                                gom_lv gl
                            where
                                    gl.lv_refid = 102579
                                and gl.lv_numval1 = gxp.product_type
                                and upper(iepl.incident_drug_blinding_status) != 'YES'
                        ) = 'PLACEBO' then
                            incident_master_id
                    end
                )                                          as placebo,
                count(distinct
                    case
                        when(
                            select
                                upper(gl.lv_charval1)
                            from
                                gom_lv gl
                            where
                                    gl.lv_refid = 102579
                                and gl.lv_numval1 = gxp.product_type
                                and upper(iepl.incident_drug_blinding_status) != 'YES'
                        ) = 'COMPARATOR' then
                            incident_master_id
                    end
                )                                          as comparator
            from
                     icsr_event_product_line iepl
                inner join halo.func_report_list_criteria_aggr(to_number(v('P119_MASTER_ID')),
                                                               1,
                                                               1)          arm on arm.master_id = iepl.incident_master_id
                                                                         and arm.revision = iepl.record_revision
                                                                         and arm.product_id = iepl.incident_product_id
                                                                         and arm.event_id = iepl.incident_event_id
                left join gom_e2br3_c gec on iepl.incident_master_id = gec.master_id
                                             and iepl.record_revision = gec.revision
                                             and iepl.entity_id = gec.entity_id
                left join (
                    select
                        gxp.gxp_master_id,
                        gxp.product_type,
                        gxp.study_arm,
                        (
                            select
                                gpm1.master_title
                            from
                                gom_process_master gpm1
                            where
                                    gpm1.master_id = gxp.gxp_product_id
--                AND gpm1.entity_id = gxp.entity_id
                                and gpm1.current_revision = 1
                        )             as product_name,
                        gxp.entity_id as gxp_entity_id
                    from
                             gom_process_master_x_product gxp
                        inner join gom_process_master gpm on gpm.master_id = gxp.gxp_master_id
                                                             and gpm.master_coreprocess = 11
                                                             and gpm.master_wf_id = 401
                                                             and gpm.revision = gxp.gxp_revision
                                                             and gpm.current_revision = 1
                )           gxp on gxp.gxp_master_id = gec.study_id
                         and gxp.study_arm = gec.study_arm
                         and upper(gxp.product_name) = upper(iepl.incident_drug_reported_name)
--        AND gxp.gxp_entity_id = gec.entity_id
            where
                    upper(iepl.record_revision_deactivated) = 'NO'
                and upper(incident_report_type) = 'REPORT FROM STUDY'
            group by
                grouping sets ( ( iepl.incident_event_meddra_soc_d,
                                  iepl.incident_event_meddra_pt_d ), ( ) )
        )
    order by
        sort_order,
        case
            when soc = 'NOT CODED' then
                    1
            else
                0
        end,
        soc,
        pt;

