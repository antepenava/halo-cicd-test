-- liquibase formatted sql
-- changeset HALO:1764329016384 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_paderv5_arbysoc.sql
-- sqlcl_snapshot src/database/halo/views/gom_paderv5_arbysoc.sql:null:731e87e2e38c3c85923ab25d17906487840bec70:create

create or replace force editionable view halo.gom_paderv5_arbysoc (
    json
) as
    select
            json_object(
                'SOC' value soc,
                        'PT' value pt,
                        'SD' value sd,
                        'SF' value sf,
                        'NSD' value nsd,
                        'NSF' value nsf,
                        'TOT' value tot,
                        'RN' value decode(rn, 1, 1, null)
            )
        json
    from
        (
            select
                decode(
                    grouping(soc_name),
                    0,
                    to_char(soc_name),
                    'GRAND TOTAL'
                )                    soc,
                decode(
                    grouping(pt_name),
                    0,
                    to_char(pt_name),
                    decode(
                        grouping(soc_name),
                        0,
                        'SUBTOTAL',
                        chr(10)
                    )
                )                    pt,
                count(distinct
                    case
                        when(nvl(e.e_i_3_2a, 'false') = 'true'
                             or nvl(e.e_i_3_2b, 'false') = 'true'
                             or nvl(e.e_i_3_2c, 'false') = 'true'
                             or nvl(e.e_i_3_2d, 'false') = 'true'
                             or nvl(e.e_i_3_2e, 'false') = 'true'
                             or nvl(e.e_i_3_2f, 'false') = 'true')
                            and gpb.dom_foreign = 'Domestic' then
                            e.id
                    end
                )                    sd,
                count(distinct
                    case
                        when(nvl(e.e_i_3_2a, 'false') = 'true'
                             or nvl(e.e_i_3_2b, 'false') = 'true'
                             or nvl(e.e_i_3_2c, 'false') = 'true'
                             or nvl(e.e_i_3_2d, 'false') = 'true'
                             or nvl(e.e_i_3_2e, 'false') = 'true'
                             or nvl(e.e_i_3_2f, 'false') = 'true')
                            and gpb.dom_foreign = 'Foreign' then
                            e.id
                    end
                )                    sf,
                count(distinct
                    case
                        when(nvl(e.e_i_3_2a, 'false') <> 'true'
                             and nvl(e.e_i_3_2b, 'false') <> 'true'
                             and nvl(e.e_i_3_2c, 'false') <> 'true'
                             and nvl(e.e_i_3_2d, 'false') <> 'true'
                             and nvl(e.e_i_3_2e, 'false') <> 'true'
                             and nvl(e.e_i_3_2f, 'false') <> 'true')
                            and gpb.dom_foreign = 'Domestic' then
                            e.id
                    end
                )                    nsd,
                count(distinct
                    case
                        when(nvl(e.e_i_3_2a, 'false') <> 'true'
                             and nvl(e.e_i_3_2b, 'false') <> 'true'
                             and nvl(e.e_i_3_2c, 'false') <> 'true'
                             and nvl(e.e_i_3_2d, 'false') <> 'true'
                             and nvl(e.e_i_3_2e, 'false') <> 'true'
                             and nvl(e.e_i_3_2f, 'false') <> 'true')
                            and gpb.dom_foreign = 'Foreign' then
                            e.id
                    end
                )                    nsf,
                count(distinct e.id) tot,
                row_number()
                over(partition by soc_name
                     order by
                         soc_name
                )                    rn
            from
                     gom_paderv5_base_view gpb
                join gom_e2br3_e           e on gpb.icsr_id = e.master_id
                                      and gom_current_prec_revision(gpb.icsr_id) = e.revision
                join meddra_low_level_term llt on e.e_i_2_1b = llt.llt_code
                                                  and (
                    select
                        lv_charval2
                    from
                        gom_lv
                    where
                            lv_refid = 45
                        and lv_charval1 = 'Dictionaries'
                        and lv_charval3 = 'MedDRA version'
                ) = to_char(llt.meddra_version)
                                                  and llt.language_code = 'EN'   -- Checked
                join meddra_pref_term      pt on nvl(e.e_i_2_1b_pt_code, llt.pt_code) = pt.pt_code
                                            and (
                    select
                        lv_charval2
                    from
                        gom_lv
                    where
                            lv_refid = 45
                        and lv_charval1 = 'Dictionaries'
                        and lv_charval3 = 'MedDRA version'
                ) = to_char(pt.meddra_version)
                                            and pt.language_code = 'EN'   -- Checked
                join meddra_soc_term       soc on nvl(e.e_i_2_1b_soc_code, pt.pt_soc_code) = soc.soc_code
                                            and (
                    select
                        lv_charval2
                    from
                        gom_lv
                    where
                            lv_refid = 45
                        and lv_charval1 = 'Dictionaries'
                        and lv_charval3 = 'MedDRA version'
                ) = to_char(soc.meddra_version)
                                            and soc.language_code = 'EN'   -- Checked
            where
                    gpb.is_mf = 'No'
                and gpb.most_susp = 'Yes'
                and gpb.pt is not null
            group by
                rollup(soc_name,
                       pt_name)
        );

