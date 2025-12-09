-- liquibase formatted sql
-- changeset HALO:1764329020789 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_pbrer_cum_sumtab_main.sql
-- sqlcl_snapshot src/database/halo/views/gom_pbrer_cum_sumtab_main.sql:null:6c81c14dfa2583ff82a2ac45ffaadc67112c7e7f:create

create or replace force editionable view halo.gom_pbrer_cum_sumtab_main (
    master_id,
    soc,
    pt,
    spserint,
    spsercum,
    spnserint,
    spnsercum,
    spall,
    stserint,
    stsercum
) as
    select distinct
        master_id,
        e_i_2_1b_event_soc as soc,
        e_i_2_1b_event_pt  as pt,
        case
            when ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') >= dsur_conf.child_date_1
                   or dsur_conf.child_date_1 is null )
                 and ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') <= dsur_conf.child_date_2
                       or dsur_conf.child_date_2 is null )
                 and ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') >= dsur_conf.child_date_3
                       or dsur_conf.child_date_3 is null )
                 and case_ser_calculated = 'Serious'
                 and ( c_1_3_source <> 'Report from study'
                       or c_5_4_study_type is null ) then
                1
            else
                0
        end                spserint,
        case
            when ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') <= dsur_conf.child_date_2
                   or dsur_conf.child_date_2 is null )
                 and ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') >= dsur_conf.child_date_3
                       or dsur_conf.child_date_3 is null )
                 and case_ser_calculated = 'Serious'
                 and ( c_1_3_source <> 'Report from study'
                       or c_5_4_study_type is null ) then
                1
            else
                0
        end                spsercum,
        case
            when ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') >= dsur_conf.child_date_1
                   or dsur_conf.child_date_1 is null )
                 and ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') <= dsur_conf.child_date_2
                       or dsur_conf.child_date_2 is null )
                 and ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') >= dsur_conf.child_date_3
                       or dsur_conf.child_date_3 is null )
                 and nvl(case_ser_calculated, 'Non-serious') = 'Non-serious'
                 and ( c_1_3_source <> 'Report from study'
                       or c_5_4_study_type is null ) then
                1
            else
                0
        end                spnserint,
        case
            when ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') <= dsur_conf.child_date_2
                   or dsur_conf.child_date_2 is null )
                 and ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') >= dsur_conf.child_date_3
                       or dsur_conf.child_date_3 is null )
                 and nvl(case_ser_calculated, 'Non-serious') = 'Non-serious'
                 and ( c_1_3_source <> 'Report from study'
                       or c_5_4_study_type is null ) then
                1
            else
                0
        end                spnsercum,
        case
            when ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') <= dsur_conf.child_date_2
                   or dsur_conf.child_date_2 is null )
                 and ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') >= dsur_conf.child_date_3
                       or dsur_conf.child_date_3 is null )
                 and ( c_1_3_source <> 'Report from study'
                       or c_5_4_study_type is null ) then
                1
            else
                0
        end                spall,
        case
            when ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') >= dsur_conf.child_date_1
                   or dsur_conf.child_date_1 is null )
                 and ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') <= dsur_conf.child_date_2
                       or dsur_conf.child_date_2 is null )
                 and ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') >= dsur_conf.child_date_3
                       or dsur_conf.child_date_3 is null )
                 and case_ser_calculated = 'Serious'
                 and c_5_4_study_type <> 'Clinical trials' then
                1
            else
                0
        end                stserint,
        case
            when ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') <= dsur_conf.child_date_2
                   or dsur_conf.child_date_2 is null )
                 and ( to_date(c_1_4_case_receipt_date, 'YYYYMMDD') >= dsur_conf.child_date_3
                       or dsur_conf.child_date_3 is null )
                 and case_ser_calculated = 'Serious'
                 and c_5_4_study_type <> 'Clinical trials' then
                1
            else
                0
        end                stsercum
    from
        view_pbrer_base
--VIEW_PAGE_1002_DSUR_LINE_LISTING 
/* Get configuration from current record */
        left join gom_process_child dsur_conf on dsur_conf.child_current_revision = 1
                                                 and dsur_conf.page_id = 143
                                                 and dsur_conf.child_id = v('P119_MASTER_ID')
    where
        ( c_1_3_source <> 'Report from study'
          or c_5_4_study_type is null )
        or c_5_4_study_type <> 'Clinical trials'
        and case_ser_calculated = 'Serious';

