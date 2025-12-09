-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329986636 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mir_similar_incidents.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mir_similar_incidents.sql:null:3b66c99509a121e75a966de20a77bce4099dc602:create

create or replace force editionable view interface_datamart.vw_mir_similar_incidents (
    mir_similar_incidents_id,
    mir_time_period_sid_id,
    mir_time_period_n1_sid_id,
    mir_time_period_n2_sid_id,
    mir_time_period_n3_sid_id,
    master_id,
    revision,
    similar_inc_other_repg_codes_text,
    similar_inc_md_codes_choice1_code,
    similar_inc_md_codes_choice1_term,
    similar_inc_root_cause_codes_choice1_code,
    similar_inc_root_cause_codes_choice1_term,
    similar_inc_other_in_house_codes_text,
    similar_variant,
    similar_variant_details,
    number_based_on,
    number_based_on_other_narrative,
    how_were_determined,
    created_date,
    similar_inc_imdrf_codes_annex_a_flag,
    similar_inc_imdrf_codes_annex_a_flag_decode,
    similar_inc_imdrf_codes_annex_c_flag,
    similar_inc_imdrf_codes_annex_c_flag_decode,
    similar_inc_other_repg_codes_flag,
    similar_inc_other_repg_codes_flag_decode,
    similar_inc_other_in_house_codes,
    last_modified_date,
    source_rowid
) as
    select
        src.mir_similar_incidents_id,
        src.mir_time_period_sid_id,
        src.mir_time_period_n1_sid_id,
        src.mir_time_period_n2_sid_id,
        src.mir_time_period_n3_sid_id,
        src.master_id,
        src.revision,
        src.similar_inc_other_repg_codes_text,
        src.similar_inc_md_codes_choice1_code,
        src.similar_inc_md_codes_choice1_term,
        src.similar_inc_root_cause_codes_choice1_code,
        src.similar_inc_root_cause_codes_choice1_term,
        src.similar_inc_other_in_house_codes_text,
        src.similar_variant,
        src.similar_variant_details,
        src.number_based_on,
        src.number_based_on_other_narrative,
        src.how_were_determined,
        src.created_date,
        src.similar_inc_imdrf_codes_annex_a_flag,
        (
            select
                yesno_type_name
            from
                halodb.vw_lk_mir_yesno_type lk_flg
            where
                src.similar_inc_imdrf_codes_annex_a_flag = lk_flg.yesno_type_id
        )         as similar_inc_imdrf_codes_annex_a_flag_decode,
        src.similar_inc_imdrf_codes_annex_c_flag,
        (
            select
                yesno_type_name
            from
                halodb.vw_lk_mir_yesno_type lk_flg
            where
                src.similar_inc_imdrf_codes_annex_c_flag = lk_flg.yesno_type_id
        )         as similar_inc_imdrf_codes_annex_c_flag_decode,
        src.similar_inc_other_repg_codes_flag,
        (
            select
                yesno_type_name
            from
                halodb.vw_lk_mir_yesno_type lk_flg
            where
                src.similar_inc_other_repg_codes_flag = lk_flg.yesno_type_id
        )         as similar_inc_other_repg_codes_flag_decode,
        src.similar_inc_other_in_house_codes,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mir_similar_incidents src;

