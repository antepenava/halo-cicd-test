-- liquibase formatted sql
-- changeset HALO:1764329011920 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_dsur_cumulative_v3.sql
-- sqlcl_snapshot src/database/halo/views/gom_dsur_cumulative_v3.sql:null:221a36499cf0eecffc3ef91b313522b2d24f5590:create

create or replace force editionable view halo.gom_dsur_cumulative_v3 (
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
                        'RN' value decode(rn, 1, 1, null)
            )
        json
    from
        (
            select
                decode(
                    grouping(iepl.incident_event_meddra_soc_d),
                    0,
                    to_char(iepl.incident_event_meddra_soc_d),
                    'GRAND TOTAL'
                )                                          as soc,
                decode(
                    grouping(iepl.incident_event_meddra_pt_d),
                    0,
                    to_char(iepl.incident_event_meddra_pt_d),
                    'SUBTOTAL'
                )                                          as pt,
                row_number()
                over(partition by iepl.incident_event_meddra_soc_d
                     order by
                         iepl.incident_event_meddra_soc_d
                )                                          as rn,
                grouping(iepl.incident_event_meddra_soc_d) as sort_order,
                grouping(iepl.incident_event_meddra_pt_d)  as pt_sort_order,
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
                        when upper(incident_drug_blinding_status) = 'YES' then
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
                                and gpm1.entity_id = gxp.entity_id
                                and gpm1.current_revision = 1
                        )             as product_name,
                        gxp.entity_id as gxp_entity_id
                    from
                        gom_process_master_x_product gxp
                        left join gom_process_master           gpm on gpm.master_id = gxp.gxp_master_id
                                                            and gpm.revision = gxp.gxp_revision
                                                            and gpm.current_revision = 1
                )           gxp on gxp.gxp_master_id = gec.study_id
                         and gxp.study_arm = gec.study_arm
                         and upper(gxp.product_name) = upper(iepl.incident_drug_reported_name)
                         and gxp.gxp_entity_id = gec.entity_id
            group by
                rollup(incident_event_meddra_soc_d,
                       incident_event_meddra_pt_d)
        )
    order by
        sort_order,
        soc,
        pt_sort_order,
        pt;

