-- liquibase formatted sql
-- changeset HALO:1764329076402 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\view_whodrug.sql
-- sqlcl_snapshot src/database/halo/views/view_whodrug.sql:null:213c656708851f0fab206f8968dd6c95c26942e3:create

create or replace force editionable view halo.view_whodrug (
    mp_med_prod_id,
    drug_record_num,
    seq_num1,
    seq_num2,
    drug_name,
    name_specifier,
    substance_name,
    atc_atc_code,
    atc_text,
    country,
    marketing_auth_holder,
    form_text,
    seq_num4,
    generic,
    thg_atc_code,
    sun_substance_id,
    ing_substance_id,
    pp_pharma_form_id,
    pf_pharma_form_id,
    ing_pharm_prod_id,
    pp_pharma_prod_id,
    ing_med_prod_id,
    thg_med_prod_id,
    pp_med_prod_id,
    drug_code,
    atc_code_and_text,
    country_name,
    mah,
    strength,
    preferred
) as
    select
        mp.med_prod_id           mp_med_prod_id,
        drug_record_num,
        seq_num1,
        seq_num2,
        drug_name,
        name_specifier,
        sun.substance_name,
        atc.atc_code             atc_atc_code,
        atc_text,
        mp.country,
        mp.marketing_auth_holder,
        pf.form_text,
        seq_num4,
        generic,
        thg.atc_code             thg_atc_code,
        sun.substance_id         sun_substance_id,
        ing.substance_id         ing_substance_id,
        pp.pharma_form_id        pp_pharma_form_id,
        pf.pharma_form_id        pf_pharma_form_id,
        ing.pharm_prod_id        ing_pharm_prod_id,
        pp.pharma_prod_id        pp_pharma_prod_id,
        ing.med_prod_id          ing_med_prod_id,
        thg.med_prod_id          thg_med_prod_id,
        pp.med_prod_id           pp_med_prod_id,
        lower(drug_record_num
              || seq_num1 || seq_num2) drug_code,
        atc.atc_code
        || ', '
        || atc_text              atc_code_and_text,
        (
            select
                country_name
            from
                whodd_c_countries
            where
                country_code = mp.country
        )                        country_name,
        (
            select
                name
            from
                whodd_c_organization
            where
                organization_id = mp.marketing_auth_holder
        )                        mah,
        (
            select
                strength_text
            from
                whodd_c_strength
            where
                trim(strength_id) = trim(substr(seq_num4, -6))
        )                        strength,
        case
            when drug_record_num like '9%' then
                'Y'
            else
                decode(
                    substr(seq_num2, -3),
                    null,
                    null,
                    '001',
                    decode(generic, 'Y', 'Y', 'N'),
                    'N'
                )
        end                      preferred
    from
        whodd_c_med_prod    mp,
        whodd_c_ingredient  ing,
        whodd_c_substance   sun,
        whodd_c_thg_grp     thg,
        whodd_c_atc         atc,
        whodd_c_pharma_prod pp,
        whodd_c_pharm_form  pf
    where
            atc.atc_code = thg.atc_code
        and sun.substance_id (+) = ing.substance_id
        and pp.pharma_form_id = pf.pharma_form_id (+)
        and ing.pharm_prod_id = pp.pharma_prod_id (+)
        and mp.med_prod_id = ing.med_prod_id (+)
        and mp.med_prod_id = thg.med_prod_id (+)
        and mp.med_prod_id = pp.med_prod_id (+);

