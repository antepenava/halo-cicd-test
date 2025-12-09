-- liquibase formatted sql
-- changeset HALO:1764329013313 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_pader.sql
-- sqlcl_snapshot src/database/halo/views/gom_pader.sql:null:c009db6b7b614e18d2d35fe565c80e30fa794fe1:create

create or replace force editionable view halo.gom_pader (
    json
) as
    select
            json_object(
                'CASENUMBER' value icsr_c_1_1,
                'PT' value p116_event,
                'INITIAL' value init,
                'FU' value fu,
                'PROBLEM' value "DevCode"
            )
        json
    from
        (
            with in_count as (
                select
                    icsr_c_1_1,
                    listagg(to_char(p116_submission_date, 'DD-MON-YYYY'),
                            chr(10)) within group(
                    order by
                        p116_submission_date
                    ) as init
                from
                    view_page_116_submissions_all_rev
                where
                        revision = 1
                    and p116_submission_date is not null
                    and icsr_c_1_1 is not null
                group by
                    icsr_c_1_1
            ), fu_count as (
                select
                    icsr_c_1_1,
                    listagg(to_char(p116_submission_date, 'DD-MON-YYYY'),
                            chr(10)) within group(
                    order by
                        p116_submission_date
                    ) as fu
                from
                    view_page_116_submissions_all_rev
                where
                        revision > 1
                    and p116_submission_date is not null
                    and icsr_c_1_1 is not null
                group by
                    icsr_c_1_1
            ), dev_code as (
                select
                    s.icsr_c_1_1,
                    listagg(cod.lv_charval6
                            || '('
                            || cod.lv_charval4
                            || ')',
                            chr(10)) within group(
                    order by
                        lv_charval6
                    ) as "DevCode"
                from
                    gom_lv cod,
                    (
                        select distinct
                            icsr_c_1_1,
                            p116_device_problem_code
                        from
                            view_page_116_submissions_all_rev
                        where
                            icsr_c_1_1 is not null
                    )      s
                where
                        cod.lv_refid = 605
                    and cod.lv_charval7 = '01'
                    and cod.lv_numval1 = s.p116_device_problem_code
                group by
                    icsr_c_1_1
            ), events as (
                select
                    sub.icsr_c_1_1,
                    listagg(pt.pt_name,
                            chr(10)) within group(
                    order by
                        pt_name
                    ) as "pt_name"
                from
                    meddra_low_level_term llt,
                    meddra_pref_term      pt,
                    (
                        select distinct
                            icsr_c_1_1,
                            p116_event
                        from
                            view_page_116_submissions_all_rev
                        where
                            icsr_c_1_1 is not null
                    )                     sub
                where
                        llt.pt_code = pt.pt_code
                    and llt.llt_code = sub.p116_event
                group by
                    icsr_c_1_1
            )
            select distinct
                s.icsr_c_1_1   as icsr_c_1_1,      
    --s.P116_EVENT as "P116_EVENT",    
                e."pt_name"    p116_event,
                nvl(i.init, 0) as init,
                nvl(f.fu, 0)   as fu,
                d."DevCode"    as "DevCode"
            from
                view_page_116_submissions_all_rev s
                left join in_count                          i on s.icsr_c_1_1 = i.icsr_c_1_1
                left join fu_count                          f on s.icsr_c_1_1 = f.icsr_c_1_1
                left join dev_code                          d on s.icsr_c_1_1 = d.icsr_c_1_1
                left join events                            e on s.icsr_c_1_1 = e.icsr_c_1_1
                left join gom_process_child                 dsur_conf on dsur_conf.child_current_revision = 1
                                                         and dsur_conf.page_id = 143
                                                         and dsur_conf.child_id = v('P119_MASTER_ID')    
            
/* Aggregate reporting filters*/    
/* Product selection */
            where
                ( gom_check_multi_val_lov(dsur_conf.child_char4000_1, s.master_product_id) = 1
                  or dsur_conf.child_char4000_1 is null )    
        
/* Date selection */
                and ( to_date(s.p116_submission_date, 'YYYYMMDD') >= dsur_conf.child_date_1
                      or dsur_conf.child_date_1 is null )
                and ( to_date(s.p116_submission_date, 'YYYYMMDD') <= dsur_conf.child_date_2
                      or dsur_conf.child_date_2 is null )    
/* End filter section */
                and s.icsr_c_1_1 is not null
                and s.p116_submission_date is not null
        );

