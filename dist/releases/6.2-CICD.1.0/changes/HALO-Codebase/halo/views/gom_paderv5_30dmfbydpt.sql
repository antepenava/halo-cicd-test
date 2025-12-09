-- liquibase formatted sql
-- changeset HALO:1764329015885 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_paderv5_30dmfbydpt.sql
-- sqlcl_snapshot src/database/halo/views/gom_paderv5_30dmfbydpt.sql:null:b00570000bc4d94d17ca4239d8be10bf37f9abc3:create

create or replace force editionable view halo.gom_paderv5_30dmfbydpt (
    json
) as
    select
            json_object(
                'DC' value dc,
                        'PT' value pt,
                        'DD' value dd,
                        'DF' value df,
                        'SD' value sd,
                        'SF' value sf,
                        'NSD' value nsd,
                        'NSF' value nsf,
                        'TOT' value tot,
                        'SORTING_LEVEL' value decode(dc,
                                                     'GRAND TOTAL',
                                                     1,
                                                     decode(sorting_level,
                                                            1,
                                                            1,
                                                            decode(pt, 'SUBTOTAL', 1, null)))
            )
        json
    from
        (
            select
                decode(
                    grouping(dc),
                    0,
                    to_char(dc),
                    'GRAND TOTAL'
                )                  as dc,
                decode(
                    grouping(pt),
                    0,
                    to_char(pt),
                    decode(
                        grouping(dc),
                        0,
                        'SUBTOTAL',
                        chr(10)
                    )
                )                  as pt,
                sum(dd)            as dd,
                sum(df)            as df,
                sum(sd)            as sd,
                sum(sf)            as sf,
                sum(nsd)           as nsd,
                sum(nsf)           as nsf,
                sum(tot)           as tot,
                sum(sorting_level) as sorting_level
            from
                (
                    (
                        select
                            nvl(b_4_k_20_fda_19_1b, b_4_k_20_fda_19_1a || ' (not coded)') as dc,
                            chr(10)                                                       as pt,
                            count(distinct
                                case
                                    when gpb.dom_foreign = 'Domestic'
                                         and gpb.pt is null then
                                        gpb.icsr_id
                                end
                            )                                                             dd,
                            count(distinct
                                case
                                    when gpb.dom_foreign = 'Foreign'
                                         and gpb.pt is null then
                                        gpb.icsr_id
                                end
                            )                                                             df,
                            0                                                             as sd,
                            0                                                             as sf,
                            0                                                             as nsd,
                            0                                                             as nsf,
                            count(distinct
                                case
                                    when gpb.pt is null then
                                        gpb.icsr_id
                                end
                            )                                                             tot,
                            1                                                             as sorting_level
                        from
                                 gom_paderv5_base_view gpb
                            join view_gom_e2bfda_b_4_k_20_fda_19_r comp on gpb.icsr_id = comp.master_id
                                                                           and gom_current_prec_revision(gpb.icsr_id) = comp.revision
                        where
                            ( nvl(p116_exp_criteria, 'NO') = '30-days'
                              or gpb.is_mf = 'No'
                              and p116_device_problem_code is not null
                              and mf_checked is not null )
                            and gpb.most_susp = 'Yes'
                            and b_4_k_20_fda_19_1a = 'Device Problem'
                            and comp.product_id in (
                                select
                                    id
                                from
                                    view_gom_e2br3_g_k
                                where
                                        product_id = gpb.p116_product_id
                                    and master_id = gpb.icsr_id
                                    and revision = gom_current_prec_revision(gpb.icsr_id)
                                    and g_k_1 = 'Suspect'
                            )
                        group by
                            nvl(b_4_k_20_fda_19_1b, b_4_k_20_fda_19_1a || ' (not coded)')
                    )
                    union all
                    (
                        select
                            nvl(b_4_k_20_fda_19_1b, b_4_k_20_fda_19_1a || ' (not coded)') as dc,
                            pt.pt_name                                                    pt,
                            0                                                             as dd,
                            0                                                             as df,
                            count(distinct
                                case
                                    when(nvl(e.e_i_3_2a, 'false') = 'true'
                                         or nvl(e.e_i_3_2b, 'false') = 'true'
                                         or nvl(e.e_i_3_2c, 'false') = 'true'
                                         or nvl(e.e_i_3_2d, 'false') = 'true'
                                         or nvl(e.e_i_3_2e, 'false') = 'true'
                                         or nvl(e.e_i_3_2f, 'false') = 'true')
                                        and gpb.dom_foreign = 'Domestic' then
                                        gpb.icsr_id
                                end
                            )                                                             sd,
                            count(distinct
                                case
                                    when(nvl(e.e_i_3_2a, 'false') = 'true'
                                         or nvl(e.e_i_3_2b, 'false') = 'true'
                                         or nvl(e.e_i_3_2c, 'false') = 'true'
                                         or nvl(e.e_i_3_2d, 'false') = 'true'
                                         or nvl(e.e_i_3_2e, 'false') = 'true'
                                         or nvl(e.e_i_3_2f, 'false') = 'true')
                                        and gpb.dom_foreign = 'Foreign' then
                                        gpb.icsr_id
                                end
                            )                                                             sf,
                            count(distinct
                                case
                                    when(nvl(e.e_i_3_2a, 'false') <> 'true'
                                         and nvl(e.e_i_3_2b, 'false') <> 'true'
                                         and nvl(e.e_i_3_2c, 'false') <> 'true'
                                         and nvl(e.e_i_3_2d, 'false') <> 'true'
                                         and nvl(e.e_i_3_2e, 'false') <> 'true'
                                         and nvl(e.e_i_3_2f, 'false') <> 'true')
                                        and gpb.dom_foreign = 'Domestic' then
                                        gpb.icsr_id
                                end
                            )                                                             nsd,
                            count(distinct
                                case
                                    when(nvl(e.e_i_3_2a, 'false') <> 'true'
                                         and nvl(e.e_i_3_2b, 'false') <> 'true'
                                         and nvl(e.e_i_3_2c, 'false') <> 'true'
                                         and nvl(e.e_i_3_2d, 'false') <> 'true'
                                         and nvl(e.e_i_3_2e, 'false') <> 'true'
                                         and nvl(e.e_i_3_2f, 'false') <> 'true')
                                        and gpb.dom_foreign = 'Foreign' then
                                        gpb.icsr_id
                                end
                            )                                                             nsf,
                            count(distinct gpb.icsr_id)                                   tot,
                            2                                                             as sorting_level
                        from
                                 gom_paderv5_base_view gpb
                            join view_gom_e2bfda_b_4_k_20_fda_19_r comp on gpb.icsr_id = comp.master_id
                                                                           and gom_current_prec_revision(gpb.icsr_id) = comp.revision
                            join gom_e2br3_e                       e on gpb.icsr_id = e.master_id
                                                  and gom_current_prec_revision(gpb.icsr_id) = e.revision
                            join meddra_low_level_term             llt on llt.llt_code = e.e_i_2_1b
                            join meddra_pref_term                  pt on pt.pt_code = llt.pt_code
                        where
                            ( nvl(p116_exp_criteria, 'NO') = '30-days'
                              or gpb.is_mf = 'No'
                              and p116_device_problem_code is not null
                              and mf_checked is not null )
                            and gpb.most_susp = 'Yes'
                            and gpb.pt is not null
                            and b_4_k_20_fda_19_1a = 'Device Problem'
                            and comp.product_id in (
                                select
                                    id
                                from
                                    view_gom_e2br3_g_k
                                where
                                        product_id = gpb.p116_product_id
                                    and master_id = gpb.icsr_id
                                    and revision = gom_current_prec_revision(gpb.icsr_id)
                                    and g_k_1 = 'Suspect'
                            )
                        group by
                            nvl(b_4_k_20_fda_19_1b, b_4_k_20_fda_19_1a || ' (not coded)'),
                            pt.pt_name
                    )
                )
            group by
                rollup(dc,
                       pt)
        );

