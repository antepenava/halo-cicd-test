-- liquibase formatted sql
-- changeset HALO:1764329069462 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_pbrer_summary_tabulation_v3.sql
-- sqlcl_snapshot src/database/halo/views/view_pbrer_summary_tabulation_v3.sql:null:ce9eea666f61c2c31040db4bea260938ce23dbf3:create

create or replace force editionable view halo.view_pbrer_summary_tabulation_v3 (
    json
) as
    select
            json_object(
                'SOC' value soc,
                'PT' value pt,
                'SPSERINT' value spserint,
                'SPSERCUM' value spsercum,
                'SPNSERINT' value spnserint,
                        'SPNSERCUM' value spnsercum,
                'SPALL' value spall,
                'STSERINT' value stserint,
                'STSERCUM' value stsercum,
                'RN' value rn
            )
        as json
    from
        (
            select
                case
                    when grouping(soc) = 0 then
                        nvl(soc, 'NOT CODED')
                    when grouping(soc) = 1 then
                        'GRAND TOTAL'
                end           as soc,
                case
                    when grouping(soc) = 0 then
                        nvl(pt, 'NOT CODED')
                    when grouping(soc) = 1 then
                        'NOT APPLICABLE'
                end           as pt,
                row_number()
                over(partition by soc
                     order by
                         soc
                )             as rn,
                grouping(soc) as sort_order,
                count(distinct
                    case
                        when seriousness = 'Y'
                             and(first_receipt_date between gc.child_date_1 and gc.child_date_2) then
                            incident_master_id
                            || ''
                            || incident_event_id
                        else
                            null
                    end
                )             as spserint,
                count(distinct
                    case
                        when seriousness = 'Y'
                             and(first_receipt_date between gc.child_date_3 and gc.child_date_2) then
                            incident_master_id
                            || ''
                            || incident_event_id
                        else
                            null
                    end
                )             as spsercum,
                count(distinct
                    case
                        when seriousness = 'N'
                             and(first_receipt_date between gc.child_date_1 and gc.child_date_2) then
                            incident_master_id
                            || ''
                            || incident_event_id
                        else
                            null
                    end
                )             as spnserint,
                count(distinct
                    case
                        when seriousness = 'N'
                             and(first_receipt_date between gc.child_date_3 and gc.child_date_2) then
                            incident_master_id
                            || ''
                            || incident_event_id
                        else
                            null
                    end
                )             as spnsercum,
                count(distinct
                    case
                        when(first_receipt_date between gc.child_date_3 and gc.child_date_2)
                            and(seriousness = 'N'
                                or seriousness = 'Y') then
                            incident_master_id
                            || ''
                            || incident_event_id
                        else
                            null
                    end
                )             as spall,
                count(distinct
                    case
                        when seriousness = 'Y'
                             and(first_receipt_date between gc.child_date_1 and gc.child_date_2)
                             and study_type not in('Clinical trials', 'Individual Patient Use', 'Individual patient use (e.g. ''compassionate use'' or ''named patient basis'')'
                             ) then
                            incident_master_id
                            || ''
                            || incident_event_id
                        else
                            null
                    end
                )             as stserint,
                count(distinct
                    case
                        when seriousness = 'Y'
                             and(first_receipt_date between gc.child_date_3 and gc.child_date_2)
                             and study_type not in('Clinical trials', 'Individual Patient Use', 'Individual patient use (e.g. ''compassionate use'' or ''named patient basis'')'
                             ) then
                            incident_master_id
                            || ''
                            || incident_event_id
                        else
                            null
                    end
                )             as stsercum
            from
                     (
                    select
                        iepl.incident_master_id,
                        iepl.incident_event_meddra_soc_d                      as soc,
                        iepl.incident_event_meddra_pt_d                       as pt,
                        iepl.incident_event_seriousness_d                     as seriousness,
                        iepl.incident_study_type                              as study_type,
                        iepl.incident_event_id,
                        to_date(iepl.incident_first_receipt_date, 'DD-MM-YY') as first_receipt_date
                    from
                             icsr_event_product_line iepl
                        inner join halo.func_report_list_criteria_aggr(to_number(v('P119_MASTER_ID')),
                                                                       1,
                                                                       1) arm on arm.master_id = iepl.incident_master_id
                                                                                 and arm.revision = iepl.record_revision
                                                                                 and arm.product_id = iepl.incident_product_id
                                                                                 and arm.event_id = iepl.incident_event_id
                    where
                            upper(iepl.record_revision_deactivated) = 'NO'
                        and length(iepl.incident_first_receipt_date) = 11
                )
                inner join gom_process_child gc on gc.child_current_revision = 1
                                                   and gc.page_id = 143
                                                   and gc.child_id = to_number(v('P119_MASTER_ID'))
            group by
                grouping sets ( ( soc,
                                  pt ), ( ) )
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

