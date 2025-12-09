-- liquibase formatted sql
-- changeset HALO:1764329020559 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_pbrer_cum_sumtab.sql
-- sqlcl_snapshot src/database/halo/views/gom_pbrer_cum_sumtab.sql:null:c9dfe7de8788c480a1eef9db30756eba89fd3b88:create

create or replace force editionable view halo.gom_pbrer_cum_sumtab (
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
                        'RN' value decode(rn, 1, 1, null)
            )
        json
    from
        (
            select
                decode(
                    grouping(soc),
                    0,
                    to_char(soc),
                    'GRAND TOTAL'
                )              soc,
                decode(
                    grouping(pt),
                    0,
                    to_char(pt),
                    decode(
                        grouping(soc),
                        0,
                        'SUBTOTAL',
                        chr(10)
                    )
                )              pt,
                sum(spserint)  as spserint,
                sum(spsercum)  as spsercum,
                sum(spnserint) as spnserint,
                sum(spnsercum) as spnsercum,
                sum(spall)     as spall,
                sum(stserint)  as stserint,
                sum(stsercum)  as stsercum,
                row_number()
                over(partition by soc
                     order by
                         soc
                )              rn
--   from GOM_PBRER_CUM_SUMTAB_MAIN 
            from
                ( (
                    select
                        incident_event_meddra_soc_d as soc,
--INCIDENT_EVENT_MEDDRA_PT_D as PT,
                        'abc'                       as pt,
                        count(
                            case
                                when incident_event_seriousness_d = 'Y'
                                     and regexp_like(incident_first_receipt_date,
                                                     '^\d{8}$')
                                     and to_date(incident_first_receipt_date, 'YYYYMMDD') >= dsur_conf.child_date_1
                                     and to_date(incident_first_receipt_date, 'YYYYMMDD') >= dsur_conf.child_date_2 then
                                    1
                            end
                        )                           as spserint,
                        1                           as spsercum,
                        1                           as spnserint,
                        1                           as spnsercum,
                        1                           as spall,
                        1                           as stserint,
                        1                           as stsercum
                    from
                             (
                            select distinct
                                incident_master_id,
                                incident_first_receipt_date,
                                incident_event_meddra_soc_d,
                                incident_event_meddra_pt_d,
                                incident_event_seriousness_d,
                                incident_study_type
                            from
                                icsr_event_product_line
                            where
                                incident_event_meddra_soc_d is not null
                                and incident_event_meddra_pt_d is not null
                        )
                        inner join halo.gom_process_child dsur_conf on dsur_conf.child_current_revision = 1
                                                                       and dsur_conf.page_id = 143 
           -- AND dsur_conf.child_id = 34177986
                    group by
                        rollup(incident_event_meddra_soc_d,
                               incident_event_meddra_pt_d)
                ) )
            group by
                rollup(soc,
                       pt)
        );

