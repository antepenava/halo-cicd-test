-- liquibase formatted sql
-- changeset HALO:1764329028430 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_cioms_template.sql
-- sqlcl_snapshot src/database/halo/views/view_cioms_template.sql:null:aaf030ba1b210792580d4f209c55ffe06eb77e7a:create

create or replace force editionable view halo.view_cioms_template (
    master_id,
    revision,
    age,
    caseidentifier,
    congenital,
    country,
    datemanufacturer,
    datetoday,
    ddonset,
    diagnosis,
    disability,
    gk8,
    gk9i4,
    healthprofessional,
    histories,
    histories1,
    hospitalization,
    lifethreatening,
    literature,
    litinfo,
    manufactureraddress,
    mmonset,
    narrative,
    narrative1,
    other,
    patientdied,
    patientinitials,
    patient_id,
    relhistory,
    reportercomment2,
    reporterinfo,
    reportfollowup,
    reportinitial,
    sendercomment,
    sex,
    study,
    title,
    dob,
    yyonset,
    patientaddnlw,
    patientaddnlh
) as
    select
        master_id,
        revision,
        (
            select
                nvl2(ged.d_2_2a, ged.d_2_2a
                                 || ' '
                                 ||(
                    select
                        lv_charval2
                    from
                        gom_lv
                    where
                            lv_refid = 516
                        and lv_charval1 = ged.d_2_2b
                ), 'UNK ')
            from
                gom_e2br3_d ged
            where
                    ged.master_id = gpm.master_id
                and ged.revision = gpm.revision
        )    age,
        (
            select
                gec.c_1_1
            from
                gom_e2br3_c gec
            where
                    gec.master_id = gpm.master_id
                and gec.revision = gpm.revision
        )    caseidentifier,
        (
            select
                case
                    when ( count(1) > 0 ) then
                        '☒'
                    else
                        '☐'
                end
            from
                gom_e2br3_e
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
                and lower(e_i_3_2e) = 'true'
        )    congenital,
        (
            select
                lv_charval1
            from
                (
                    select
                        lv_charval1 --gee.e_i_9
                    from
                        gom_e2br3_e gee,
                        gom_lv      glv
                    where
                            gee.master_id = gpm.master_id
                        and gee.revision = gpm.revision
                        and glv.lv_refid = 1
                        and upper(glv.lv_charval2) = upper(gee.e_i_9)
                        and glv.lv_language_code = 'EN'
                    order by
                        gee.seq_num nulls last
                )
            where
                rownum = 1
        )    country,
        (
            select
                case
                    when length(gec.c_1_5) >= 8 then
                        to_char(to_date(substr(gec.c_1_5, 1, 8),
                                'YYYYMMDD'),
                                'DD-Mon-YYYY')
                    when gec.c_1_5 is null then
                        '??-???-????'
                    when length(gec.c_1_5) = 6  then
                        '??-'
                        || to_char(to_date(gec.c_1_5, 'YYYYMM'), 'Mon-YYYY')
                    when length(gec.c_1_5) = 4  then
                        '??-???-'
                        || to_char(to_date(gec.c_1_5, 'YYYY'), 'YYYY')
                end
            from
                gom_e2br3_c gec
            where
                    gec.master_id = gpm.master_id
                and gec.revision = gpm.revision
        )    datemanufacturer,
        (
            select
                to_char(sysdate, 'dd-Mon-yyyy')
            from
                dual
        )    as datetoday,
        (
            select
                nvl2(e_i_4,
                     substr(
                    trim(e_i_4),
                    7,
                    2
                ),
                     '??')
            from
                (
                    select
                        decode(gee.e_i_4, null, '??', gee.e_i_4) e_i_4
                    from
                        gom_e2br3_e gee
                    where
                            gee.master_id = gpm.master_id
                        and gee.revision = gpm.revision
                    order by
                        gee.seq_num nulls last
                )
            where
                rownum = 1
        )    ddonset,
        (
            select
                json_object(
                    'SEQNO' value rownum,
                            'DIAGNOSIS_EVENT' value decode(gerh.h_3_r_1b, null, 'Event not specified', gerh.h_3_r_1b),
                            'DIAGNOSIS_MEDDRAVERSION' value decode(gerh.h_3_r_1a, null, 'UNK', gerh.h_3_r_1a)
                )
            from
                gom_e2br3_h_3_r gerh
            where
                    gerh.master_id = gpm.master_id
                and gerh.revision = gpm.revision
                and rownum <= 1
        )    diagnosis,
        (
            select
                case
                    when ( count(1) > 0 ) then
                        '☒'
                    else
                        '☐'
                end
            from
                gom_e2br3_e gee
            where
                    gee.master_id = gpm.master_id
                and gee.revision = gpm.revision
                and lower(gee.e_i_3_2d) = 'true'
        )    disability,
        (
            select
                case
                    when (
                        select
                            i2.ae_dechallenge
                        from
                            gom_e2br3_g_k_9_i i2,
                            gom_e2br3_g_k     k2
                        where
                                i2.master_id = k2.master_id
                            and i2.product_id = k2.id (+)
                            and k2.sort_order = 1
                            and i2.master_id = gpm.master_id
                            and i2.revision = gpm.revision
                            and rownum < 2
                    ) is null then
                        '☐Yes ☐No ☐NA'
                    when (
                        select
                            i3.ae_dechallenge
                        from
                            gom_e2br3_g_k_9_i i3,
                            gom_e2br3_g_k     k3,
                            gom_e2br3_e       e3
                        where
                                i3.master_id = e3.master_id
                            and i3.event_id = e3.id
                            and e3.sort_order = 1
                            and i3.master_id = k3.master_id
                            and i3.product_id = k3.id
                            and k3.sort_order = 1
                            and i3.master_id = gpm.master_id
                            and i3.revision = gpm.revision
                            and rownum < 2
                    ) is null then
                        '☐Yes ☐No ☐NA'
                    else
                        (
                            select
                                case
                                    when ( i.ae_dechallenge = '1' ) then
                                        '☒ Yes ☐No ☐NA'
                                    when ( i.ae_dechallenge = '2' ) then
                                        '☐Yes ☒No ☐NA'
                                    when ( i.ae_dechallenge = '3' ) then
                                        '☐Yes ☐No ☒NA'
                                    else
                                        '☐Yes ☐No ☐NA'
                                end
                            from
                                gom_e2br3_g_k_9_i i,
                                gom_e2br3_g_k     k,
                                gom_e2br3_e       e
                            where
                                    i.master_id = k.master_id
                                and i.product_id = k.id
                                and i.master_id = e.master_id
                                and i.event_id = e.id
                                and k.sort_order = 1
                                and e.sort_order = 1
                                and i.master_id = gpm.master_id
                                and i.revision = gpm.revision
                                and rownum < 2
                        )
                end
            from
                dual
        )    gk8,
        (
            select
                case
                    when (
                        select
                            i2.ae_rechallenge
                        from
                            gom_e2br3_g_k_9_i i2,
                            gom_e2br3_g_k     k2
                        where
                                i2.master_id = k2.master_id
                            and i2.product_id = k2.id (+)
                            and k2.sort_order = 1
                            and i2.master_id = gpm.master_id
                            and i2.revision = gpm.revision
                            and rownum < 2
                    ) is null then
                        '☐Yes ☐No ☐NA'
                    when (
                        select
                            i3.ae_rechallenge
                        from
                            gom_e2br3_g_k_9_i i3,
                            gom_e2br3_g_k     k3,
                            gom_e2br3_e       e3
                        where
                                i3.master_id = e3.master_id
                            and i3.event_id = e3.id
                            and e3.sort_order = 1
                            and i3.master_id = k3.master_id
                            and i3.product_id = k3.id
                            and k3.sort_order = 1
                            and i3.master_id = gpm.master_id
                            and i3.revision = gpm.revision
                            and rownum < 2
                    ) is null then
                        '☐Yes ☐No ☐NA'
                    else
                        (
                            select
                                case
                                    when ( i.ae_rechallenge = '1' ) then
                                        '☒ Yes ☐No ☐NA'
                                    when ( i.ae_rechallenge = '2' ) then
                                        '☐Yes ☒No ☐NA'
                                    when ( i.ae_rechallenge = '3' ) then
                                        '☐Yes ☐No ☒NA'
                                    else
                                        '☐Yes ☐No ☐NA'
                                end
                            from
                                gom_e2br3_g_k_9_i i,
                                gom_e2br3_g_k     k,
                                gom_e2br3_e       e
                            where
                                    i.master_id = k.master_id
                                and i.product_id = k.id
                                and i.master_id = e.master_id
                                and i.event_id = e.id
                                and k.sort_order = 1
                                and e.sort_order = 1
                                and i.master_id = gpm.master_id
                                and i.revision = gpm.revision
                                and rownum < 2
                        )
                end
            from
                dual
        )    gk9i4,
        (
            select
                case
                    when ( count(1) > 0 ) then
                        '☒'
                    else
                        '☐'
                end
            from
                gom_e2br3_c_2_r
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
                and c_2_r_5 = 1 --'Primary'
                and (
                    select
                        lv_charval1
                    from
                        gom_lv
                    where
                            lv_refid = 507
                        and lv_numval1 = c_2_r_4
                ) in ( 'Other', 'Healthcare Professional', 'Pharmacist', 'Physician' ) --ask ques
        )    healthprofessional,
        (
            select
--                gom_format_word_text(
                gom_split_clob(d_7_2, 150, 2)
--                )
            from
                gom_e2br3_d
            where
                    rownum < 3
                and master_id = gpm.master_id
                and revision = gpm.revision
        )    histories,
        (
            select
--            JSON_OBJECT(
--                'HISTORY1' VALUE 
--                gom_format_word_text(
                gom_split_clob(d_7_2, 150, 1)
--            )
--                )
            from
                gom_e2br3_d
            where
                    rownum < 3
                and master_id = gpm.master_id
                and revision = gpm.revision
        )    histories1,
        (
            select
                case
                    when ( count(1) > 0 ) then
                        '☒'
                    else
                        '☐'
                end
            from
                gom_e2br3_e
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
                and decode(e_i_3_2c, 'true', 'Yes', e_i_3_2c) = 'Yes'
        )    hospitalization,
        (
            select
                case
                    when ( count(1) > 0 ) then
                        '☒'
                    else
                        '☐'
                end
            from
                gom_e2br3_e
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
                and decode(e_i_3_2b, 'true', 'Yes', e_i_3_2b) = 'Yes'
        )    lifethreatening,
        (
            select
                case
                    when ( count(1) > 0 ) then
                        '☒'
                    else
                        '☐'
                end
            from
                gom_e2br3_c_4_r
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
        )    literature,
        (
            select
--            JSON_OBJECT(
                title
--            )
            from
                gom_attachment
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
                and comments = '1'
        )    litinfo,
        (
            select
--                halo.gom_format_word_text(
                replace(org.address,
                        chr(32),
                        ' ')
--                                                  )
            from
                (
                    select
                        case
                            when o.orgentities_address is null then
                                halo.gom_get_common_profile_value('CIOMS configuration', 'Manufacturer address')
                            else
                                decode(gm2.master_title, null, null, gm2.master_title || '; ')
                                || decode(o.orgentities_address, null, null, o.orgentities_address)
                                || decode(o.orgentities_city,
                                          null,
                                          decode(o.orgentities_postal, null, null, o.orgentities_postal),
                                          decode(o.orgentities_postal, null, '; ' || o.orgentities_city, '; '
                                                                                                         || o.orgentities_city
                                                                                                         || ', '
                                                                                                         || o.orgentities_postal))
                                || decode(t.territory, null, null, '; ' || t.territory)
                        end address
                    from
                             gom_orgentities o
                        join gom_process_master    gm on o.orgentities_id = gm.master_orgentity_id    -- ICSR Link
                        left join halo.view_territories t on t.territory_id = o.orgentities_country
                        join gom_process_master    gm2 on o.orgentities_id = gm2.master_id
                                                       and o.revision = gm2.revision  -- Orgentity Link - company name
                    where
                            gm.master_id = gpm.master_id
                        and o.revision = gpm.revision
                        and gm.revision = gpm.revision
                        and gm2.revision = gpm.revision
                ) org
        )    manufactureraddress,
--    (
--        SELECT
--            decode(d_2_1, NULL, '???', 'PRIVACY')
--        FROM
--            gom_e2br3_d
--        WHERE
--                master_id = gpm.master_id
--            AND revision = gpm.revision
--    )    mmdob,
        (
            select
                nvl2(e_i_4, e_i_4, '??')
            from
                (
                    select
                        decode(e_i_4,
                               null,
                               '???',
                               substr(
--                           to_char(TO_DATE(substr(e_i_4,1,8), 'YYYYMMDD'),
--                                          'DD-MON-YYYY')
                            case
                                when length(e_i_4) >= 8 then
                                    to_char(to_date(substr(e_i_4, 1, 8),
                                            'YYYYMMDD'),
                                            'DD-Mon-YYYY')
                                when e_i_4 is null then
                                    '??-???-????'
                                when length(e_i_4) = 6  then
                                    '??-'
                                    || to_char(to_date(e_i_4, 'YYYYMM'), 'Mon-YYYY')
                                when length(e_i_4) = 4  then
                                    '??-???-'
                                    || to_char(to_date(e_i_4, 'YYYY'), 'YYYY')
                            end,
                            4,
                            3)) e_i_4
--substr(to_char(to_date(e_i_4,'YYYYMMDD'),'DD-MON-YYYY'),4,3)
                    from
                        gom_e2br3_e
                    where
                            master_id = gpm.master_id
                        and revision = gpm.revision
                    order by
                        seq_num nulls last
                )
            where
                rownum = 1
        )    mmonset,
        (
            select
--    gom_format_word_text(
                gom_split_clob((
                    select
                        replace(
                            replace(
                                rtrim(xmlagg(xmlelement(
                                    e,
                                    xl.evt,
       chr(10)
                                ).extract('//text()')
                                    order by
                                        is_oe_term(xl.vch_e_i_2_1b, 'LLT', 0)
                                ).getclobval(),
                                      ','),
                                '&' || 'quot;',
                                '"'
                            ),
                            '&' || 'apos;',
                            ''''
                        )
                    from
                        (
                            select
                                e_i_1_2
                                || ' ['
                                ||(
                                    select
                                        llt.llt_name
                                        || ', '
                                        || llt.llt_code
                                    from
                                        meddra_low_level_term llt
                                    where
                                            llt.llt_code = e_i_2_1b
                                        and llt.meddra_version = to_number(e_i_2_1a, '9999999.9')
                                        and llt.language_code = 'EN'
                                )
                                || ' v'
                                || e_i_2_1a /*pt term, code*/
                                ||(
                                    select
                                        ',('
                                        || llt.pt_name
                                        || ', '
                                        || llt.pt_code
                                        || ')'
                                    from
                                        meddra_pref_term llt
                                    where
                                            llt.pt_code = e_i_2_1b_pt_code
                                        and llt.meddra_version = to_number(e_i_2_1a, '9999999.9')
                                        and llt.language_code = 'EN'
                                )
                                || ']'
                                || decode(e_i_7, null, '',(
                                    select
                                        ' - ' || lv_charval1
                                    from
                                        gom_lv
                                    where
                                            lv_refid = 519
                                        and lv_numval1 = e_i_7
                                ))                as evt,
                                to_char(e_i_2_1b) as vch_e_i_2_1b
                            from
                                gom_e2br3_e
                            where
                                (revision,
                                 master_id) =(
                                    select
                                        igm.revision,
                                        igm.master_id
                                    from
                                        gom_process_master igm
                                    where
                                            igm.master_id = gpm.master_id
                                        and igm.revision = gpm.revision
                                )
                        ) xl
                )
                               || chr(10)
                               || chr(10)
                               || chr(10)
                               ||(
                    select
                        replace(
                            replace(
                                replace(h_1, '<', '&lt;'),
                                '>',
                                '&gt;'
                            ),
                            '&nbsp;',
                            ''
                        )
                    from
                        gom_e2br3_h
                    where
                        (revision,
                         master_id) =(
                            select
                                igm.revision,
                                igm.master_id
                            from
                                gom_process_master igm
                            where
                                    igm.master_id = gpm.master_id
                                and igm.revision = gpm.revision
                        )
                ),
                               800,
                               2) as narrative
            from
                dual
        )    narrative,
        (
            select
--    gom_format_word_text(
                gom_split_clob((
                    select
                        replace(
                            replace(
                                rtrim(xmlagg(xmlelement(
                                    e,
                                    xl.evt,
       chr(10)
                                ).extract('//text()')
                                    order by
                                        is_oe_term(xl.vch_e_i_2_1b, 'LLT', 0)
                                ).getclobval(),
                                      ','),
                                '&' || 'quot;',
                                '"'
                            ),
                            '&' || 'apos;',
                            ''''
                        )
                    from
                        (
                            select
                                e_i_1_2
                                || ' ['
                                ||(
                                    select
                                        llt.llt_name
                                        || ', '
                                        || llt.llt_code
                                    from
                                        meddra_low_level_term llt
                                    where
                                            llt.llt_code = e_i_2_1b
                                        and llt.meddra_version = to_number(e_i_2_1a, '9999999.9')
                                        and llt.language_code = 'EN'
                                )
                                || ' v'
                                || e_i_2_1a /*pt term, code*/
                                ||(
                                    select
                                        ',('
                                        || llt.pt_name
                                        || ', '
                                        || llt.pt_code
                                        || ')'
                                    from
                                        meddra_pref_term llt
                                    where
                                            llt.pt_code = e_i_2_1b_pt_code
                                        and llt.meddra_version = to_number(e_i_2_1a, '9999999.9')
                                        and llt.language_code = 'EN'
                                )
                                || ']'
                                || decode(e_i_7, null, '',(
                                    select
                                        ' - ' || lv_charval1
                                    from
                                        gom_lv
                                    where
                                            lv_refid = 519
                                        and lv_numval1 = e_i_7
                                ))                as evt,
                                to_char(e_i_2_1b) as vch_e_i_2_1b
                            from
                                gom_e2br3_e
                            where
                                (revision,
                                 master_id) =(
                                    select
                                        igm.revision,
                                        igm.master_id
                                    from
                                        gom_process_master igm
                                    where
                                            igm.master_id = gpm.master_id
                                        and igm.revision = gpm.revision
                                )
                        ) xl
                )
                               || chr(10)
                               || chr(10)
                               || chr(10)
                               ||(
                    select
                        replace(
                            replace(
                                replace(h_1, '<', '&lt;'),
                                '>',
                                '&gt;'
                            ),
                            '&nbsp;',
                            ''
                        )
                    from
                        gom_e2br3_h
                    where
                        (revision,
                         master_id) =(
                            select
                                igm.revision,
                                igm.master_id
                            from
                                gom_process_master igm
                            where
                                    igm.master_id = gpm.master_id
                                and igm.revision = gpm.revision
                        )
                ),
                               800,
                               1) as narrative
            from
                dual
        )    narrative1,
        (
            select
                case
                    when ( count(1) > 0 ) then
                        '☒'
                    else
                        '☐'
                end
            from
                gom_e2br3_e
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
                and decode(e_i_3_2f, 'true', 'Yes', e_i_3_2f) = 'Yes'
        )    other,
        (
            select
                case
                    when ( count(1) > 0 ) then
                        '☒'
                    else
                        '☐'
                end
            from
                gom_e2br3_e
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
                and decode(e_i_3_2a, 'true', 'Yes', e_i_3_2a) = 'Yes'
        )    patientdied,
        (
            select
                decode(
                    upper(d_1),
                    null,
                    'UNK',
                    decode((
                        select
                            nvl(child_num_6, 1)
                        from
                            gom_process_child
                        where
                                child_id = v('P119_MASTER_ID') --gpm.master_id
                            and child_revision = v('P119_REVISION') --gpm.revision
                            and page_id = 116
                    ),
                           null,
                           decode((
--                SELECT
--                    gom_field_display_filter('CIOMS_PRIVACY_CONFIGURATION')
--                FROM
--                    dual
                        select
                            lv_charval2
                        from
                            gom_lv
                        where
                                lv_refid = 45
                            and lv_charval1 = 'CIOMS Privacy Configuration'
                    ),
                                  1,
                                  'PRIVACY',
                                  substr(d_1, 1, 10)),
                           0,
                           substr(d_1, 1, 10),
                           1,
                           'PRIVACY',
                           decode((
--                SELECT
--                    gom_field_display_filter('CIOMS_PRIVACY_CONFIGURATION')
--                FROM
--                    dual
                        select
                            lv_charval2
                        from
                            gom_lv
                        where
                                lv_refid = 45
                            and lv_charval1 = 'CIOMS Privacy Configuration'
                    ),
                                  1,
                                  'PRIVACY',
                                  substr(d_1, 1, 10)))
                )
            from
                gom_e2br3_d
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
        )    patientinitials,
        (
            select
                decode(
                    upper(patient_id),
                    null,
                    'UNK',
                    decode((
                        select
                            nvl(child_num_6, 1)
                        from
                            gom_process_child
                        where
                                child_id = v('P119_MASTER_ID') --gpm.master_id
                            and child_revision = v('P119_REVISION') --gpm.revision
                            and page_id = 116
                    ),
                           null,
                           decode((
--                SELECT
--                    gom_field_display_filter('CIOMS_PRIVACY_CONFIGURATION')
--                FROM
--                    dual
                        select
                            lv_charval2
                        from
                            gom_lv
                        where
                                lv_refid = 45
                            and lv_charval1 = 'CIOMS Privacy Configuration'
                    ),
                                  1,
                                  'PRIVACY',
                                  substr(patient_id, 1, 10)),
                           0,
                           substr(patient_id, 1, 10),
                           1,
                           'PRIVACY',
                           decode((
--                SELECT
--                    gom_field_display_filter('CIOMS_PRIVACY_CONFIGURATION')
--                FROM
--                    dual
                        select
                            lv_charval2
                        from
                            gom_lv
                        where
                                lv_refid = 45
                            and lv_charval1 = 'CIOMS Privacy Configuration'
                    ),
                                  1,
                                  'PRIVACY',
                                  substr(patient_id, 1, 10)))
                )
            from
                gom_e2br3_d
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
        )    patient_id,
        (
            select
--                gom_format_word_text(
                listagg(llt.llt_name
                        || ' ['
                        || llt.llt_code
                        || ' v'
                        || d7.d_7_1_r_1a
                        || ']'
                        || ' ('
                        || nvl2(d_7_1_r_2,
                                decode(
                                               length(trim(d_7_1_r_2)),
                                               8,
                                               to_char(to_date(d_7_1_r_2, 'YYYYMMDD'), 'DD-Mon-YYYY'),
                                               6,
                                               to_char(to_date(d_7_1_r_2, 'YYYYMM'), '??-Mon-YYYY'),
                                               4,
                                               to_char(to_date(d_7_1_r_2, 'YYYY'), '??-??-YYYY'),
                                               d_7_1_r_2
                                           ),
                                '??-??-????')
                        || ' - '
                        || nvl2(d_7_1_r_4,
                                decode(
                                               length(trim(d_7_1_r_4)),
                                               8,
                                               to_char(to_date(d_7_1_r_4, 'YYYYMMDD'), 'DD-Mon-YYYY'),
                                               6,
                                               to_char(to_date(d_7_1_r_4, 'YYYYMM'), '??-Mon-YYYY'),
                                               4,
                                               to_char(to_date(d_7_1_r_4, 'YYYY'), '??-??-YYYY'),
                                               d_7_1_r_4
                                           ),
                                '??-??-????')
                        || ' )'
                        || ' '
                        ||('Continuing:' || decode(d_7_1_r_3, 'true', 'Yes', 'false', 'No',
                                                   'NA')) || chr(10)) as relhistory
            from
                     gom_e2br3_d_7_1_r d7
                join meddra_low_level_term llt on llt.llt_code = d7.d_7_1_r_1b
                                                  and llt.meddra_version = to_number(d7.d_7_1_r_1a, '99.9')
                                                  and llt.language_code = 'EN'
            where
                    d7.master_id = gpm.master_id
                and d7.revision = gpm.revision
        )    relhistory,
        (
            select
--            nvl2(h_2,
-- --                     gom_format_word_text(
--              h_2
-- --                     )
--             , NULL)
                replace(
                    replace(
                        replace(h_2, '<', '&lt;'),
                        '>',
                        '&gt;'
                    ),
                    '&nbsp;',
                    ''
                )
            from
                gom_e2br3_h
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
        )    reportercomment2,
        (
            select
                json_object(
                    'INITIALREPORTER' value nvl(temp.inireporter, ' '),
                            'REPQUALI' value nvl(temp.repoquali, ' '),
                            'REPORTERADDRESS' value nvl(temp.repaddress, ' ')
                )
            from
                (
                    select
                        c2r.id,
                        case
                            when (
                                select
                                    nvl(child_num_6, 1)
                                from
                                    gom_process_child
                                where
                                        child_id = v('P119_MASTER_ID') --gpm.master_id
                                    and child_revision = v('P119_REVISION') --gpm.revision
                                    and page_id = 116
                            ) in ( 1, 2, 3 ) then
                                'PRIVACY'
                            else
                                decode(c2r.c_2_r_1_1, null, null, c2r.c_2_r_1_1 || ' ')
                                || decode(c2r.c_2_r_1_4,
                                          null,
                                          decode(c2r.c_2_r_1_2, null, null, c2r.c_2_r_1_2),
                                          decode(c2r.c_2_r_1_2, null, c2r.c_2_r_1_4, c2r.c_2_r_1_4
                                                                                     || ', '
                                                                                     || c2r.c_2_r_1_2))
                        end inireporter,
                        decode(c2r.c_2_r_4, null, '-',(
                            select
                                lv_charval1
                            from
                                gom_lv
                            where
                                    lv_refid = 507
                                and lv_numval1 = c2r.c_2_r_4
                        ))  repoquali,
                        decode(c2r.c_2_r_2_5,
                               null,
                               (
                            select
                                t.territory
                            from
                                view_territories t
                            where
                                t.iso2char = c2r.c_2_r_3
                        ),
                               decode((
                            select
                                t.territory
                            from
                                view_territories t
                            where
                                t.iso2char = c2r.c_2_r_3
                        ), null, c2r.c_2_r_2_5, c2r.c_2_r_2_5
                                                || ', '
                                                ||(
                            select
                                t.territory
                            from
                                view_territories t
                            where
                                t.iso2char = c2r.c_2_r_3
                        ))) repaddress
                    from
                        gom_process_master gm,
                        gom_e2br3_c_2_r    c2r
                    where
                            gm.master_id = gpm.master_id
--                            decode(gom_get_parent_record_id(v('P119_MASTER_ID')),
--                                                  NULL,
--                                                  v('P119_MASTER_ID'),
--                                                  gom_get_parent_record_id(v('P119_MASTER_ID')))
                        and gm.master_id = c2r.master_id
                        and gm.revision = gpm.revision --4
                        and gm.revision = c2r.revision
                        and c2r.c_2_r_5 = '1'
                    order by
                        c2r.id desc
                ) temp
            where
                rownum = 1
        )    reporterinfo,
        (
            select
                case
                    when ( c_1_4 < c_1_5 ) then
                        '☒'
                    else
                        '☐'
                end
            from
                gom_e2br3_c
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
        )    reportfollowup,
        (
            select
                case
                    when ( c_1_4 = c_1_5 ) then
                        '☒'
                    else
                        '☐'
                end
            from
                gom_e2br3_c
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
        )    reportinitial,
        (
--            SELECT
--                CASE
--                    WHEN ( d_4 IS NOT NULL
--                           AND d_5 IS NOT NULL ) THEN
--                        'Height: '
--                        || to_char(d_4)
--                        || ' cm; Weight: '
--                        || to_char(d_5)
--                        || 'kg.\n'
--                        || nvl2(h.h_4,
--                                gom_format_word_text(h.h_4),
--                                NULL)
--                    WHEN ( d_4 IS NOT NULL
--                           AND d_5 IS NULL ) THEN
--                        'Height: '
--                        || to_char(d_4)
--                        || ' cm\n'
--                        || nvl2(h.h_4,
--                                gom_format_word_text(h.h_4),
--                                NULL)
--                    WHEN ( d_4 IS NULL
--                           AND d_5 IS NOT NULL ) THEN
--                        'Weight: '
--                        || to_char(d_5)
--                        || 'kg.\n'
--                        || nvl2(h.h_4,
--                                gom_format_word_text(h.h_4),
--                                NULL)
--                    ELSE
--                        nvl2(h.h_4,
--                             gom_format_word_text(h.h_4),
--                             NULL)
--                END
--            FROM
--                     gom_e2br3_h h
--                JOIN gom_e2br3_d d ON d.master_id = h.master_id
--                                      AND d.revision = h.revision
--            WHERE
--                    h.master_id = gpm.master_id
--                AND h.revision = gpm.revision
            select
                h_4
--           nvl2(h_4, 
-- -- GOM_FORMAT_WORD_TEXT(
--           h_4 , NULL)
--     -- REPLACE(REPLACE(REPLACE(h_4, '<', '&lt;'),'>', '&gt;'),'&nbsp;', '')
            from
                gom_e2br3_h
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
        )    sendercomment,
        (
            select
--            d_5
                nvl((
                    select
                        lv_charval1
                    from
                        gom_lv
                    where
                            lv_refid = 511
                        and to_char(lv_numval1) = d_5
                ),
                    d_5)
            from
                gom_e2br3_d
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
        )    sex,
        (
            select
                case
                    when  
--                c_1_3 
                     (
                        select
                            lv_charval1
                        from
                            gom_lv
                        where
                                lv_refid = 500
                            and lv_numval1 = c_1_3
                    ) = 'Report from study' then
                        '☒'
                    else
                        '☐'
                end
            from
                gom_e2br3_c
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
        )    study,

--    )    
        null as title,
--    (
--        SELECT
--            decode(d_2_1, NULL, '????', 'PRIVACY') AS yydob
--        FROM
--            gom_e2br3_d
--        WHERE
--                master_id = gpm.master_id
--            AND revision = gpm.revision
--    )    yydob,
        (
            select
                decode(d_2_1, null, '??-???-????', 'PRIVACY') as dob
            from
                gom_e2br3_d
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
        )    dob,
        (
            select
                nvl2(e_i_4,
                     substr(
                    trim(e_i_4),
                    1,
                    4
                ),
                     '??')
            from
                (
                    select
                        decode(e_i_4, null, '????', e_i_4) e_i_4
                    from
                        gom_e2br3_e
                    where
                            master_id = gpm.master_id
                        and revision = gpm.revision
                    order by
                        seq_num nulls last
                )
            where
                rownum = 1
        )    yyonset,
        (
            select
                decode(d_3, null, 'UNK',
--                   decode((
--                SELECT
--                    nvl(child_num_6, 1)
--                FROM
--                    gom_process_child
--                WHERE
--                        child_id = v('P119_MASTER_ID') --gpm.master_id
--                    AND child_revision = v('P119_REVISION') --gpm.revision
--                    AND page_id = 116
--            ),
--                          NULL,
--                          decode((
----                SELECT
----                    gom_field_display_filter('CIOMS_PRIVACY_CONFIGURATION')
----                FROM
----                    dual
--select lv_charval2 from gom_lv
--where lv_refid = 45
--and lv_charval1 = 'CIOMS Privacy Configuration'
--            ),
--                                 1,
--                                 'PRIVACY',
--                                 d_3||' kg'),
--                          0,
--                          d_3||' kg',
--                          1,
--                          'PRIVACY',
--                          decode((
----                SELECT
----                    gom_field_display_filter('CIOMS_PRIVACY_CONFIGURATION')
----                FROM
----                    dual
--select lv_charval2 from gom_lv
--where lv_refid = 45
--and lv_charval1 = 'CIOMS Privacy Configuration'
--            ),
--                                 1,
--                                 'PRIVACY',
                 d_3 || ' kg')
            from
                gom_e2br3_d
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
        )    patientaddnlw,
        (
            select
                decode(d_4, null, 'UNK',
--                   decode((
--                SELECT
--                    nvl(child_num_6, 1)
--                FROM
--                    gom_process_child
--                WHERE
--                        child_id = v('P119_MASTER_ID')--gpm.master_id
--                    AND child_revision = v('P119_REVISION') --gpm.revision
--                    AND page_id = 116
--            ),
--                          NULL,
--                          decode((
----                SELECT
----                    gom_field_display_filter('CIOMS_PRIVACY_CONFIGURATION')
----                FROM
----                    dual
--select lv_charval2 from gom_lv
--where lv_refid = 45
--and lv_charval1 = 'CIOMS Privacy Configuration'
--            ),
--                                 1,
--                                 'PRIVACY',
--                                 d_4||' cm'),
--                          0,
--                          d_4||' cm',
--                          1,
--                          'PRIVACY',
--                          decode((
----                SELECT
----                    gom_field_display_filter('CIOMS_PRIVACY_CONFIGURATION')
----                FROM
----                    dual
--select lv_charval2 from gom_lv
--where lv_refid = 45
--and lv_charval1 = 'CIOMS Privacy Configuration'
--            ),
--                                 1,
--                                 'PRIVACY',
                 d_4 || ' cm')
            from
                gom_e2br3_d
            where
                    master_id = gpm.master_id
                and revision = gpm.revision
        )    patientaddnlh
    from
        gom_process_master gpm
    where
            gpm.master_id = decode(
                gom_get_parent_record_id(v('P119_MASTER_ID')),
                null,
                v('P119_MASTER_ID'),
                gom_get_parent_record_id(v('P119_MASTER_ID'))
            )
        and gpm.revision = decode(
            gom_get_parent_record_id(v('P119_MASTER_ID')),
            null,
            v('P119_REVISION'),
            (
                     select
                         revision
                     from
                         gom_process_master
                     where
                             current_revision = 1
                         and master_id = gpm.master_id
                 )
        );

