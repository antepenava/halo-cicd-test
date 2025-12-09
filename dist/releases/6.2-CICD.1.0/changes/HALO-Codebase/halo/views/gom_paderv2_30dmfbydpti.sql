-- liquibase formatted sql
-- changeset HALO:1764329014125 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_paderv2_30dmfbydpti.sql
-- sqlcl_snapshot src/database/halo/views/gom_paderv2_30dmfbydpti.sql:null:2d8de30841a3c66ce3d5e024e119cc625ac4e195:create

create or replace force editionable view halo.gom_paderv2_30dmfbydpti (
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
                                 gom_pader_base_view gpb
                            join view_gom_e2bfda_b_4_k_20_fda_19_r comp on gpb.icsr_id = comp.master_id
                                                                           and gom_current_prec_revision(gpb.icsr_id) = comp.revision
                        where
                            ( nvl(p116_exp_criteria, 'NO') = '30-days'
                              or gpb.is_mf = 'No'
                              and p116_device_problem_code is not null )
                            and gpb.initials is not null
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
                            gpb.pt                                                        pt,
                            0                                                             as dd,
                            0                                                             as df,
                            count(distinct
                                case
                                    when gpb.serious_icsr = 'Yes'
                                         and gpb.dom_foreign = 'Domestic' then
                                        gpb.icsr_id
                                end
                            )                                                             sd,
                            count(distinct
                                case
                                    when gpb.serious_icsr = 'Yes'
                                         and gpb.dom_foreign = 'Foreign' then
                                        gpb.icsr_id
                                end
                            )                                                             sf,
                            count(distinct
                                case
                                    when gpb.serious_icsr = 'No'
                                         and gpb.dom_foreign = 'Domestic' then
                                        gpb.icsr_id
                                end
                            )                                                             nsd,
                            count(distinct
                                case
                                    when gpb.serious_icsr = 'No'
                                         and gpb.dom_foreign = 'Foreign' then
                                        gpb.icsr_id
                                end
                            )                                                             nsf,
                            count(distinct gpb.icsr_id)                                   tot,
                            2                                                             as sorting_level
                        from
                                 gom_pader_base_view gpb
                            join view_gom_e2bfda_b_4_k_20_fda_19_r comp on gpb.icsr_id = comp.master_id
                                                                           and gom_current_prec_revision(gpb.icsr_id) = comp.revision
                        where
                            ( nvl(p116_exp_criteria, 'NO') = '30-days'
                              or gpb.is_mf = 'No'
                              and p116_device_problem_code is not null )
                            and gpb.initials is not null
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
                            gpb.pt
                    )
                )
            group by
                rollup(dc,
                       pt)
        );

