-- liquibase formatted sql
-- changeset HALO:1764329085646 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\vw_whodd_prd_col_attributes.sql
-- sqlcl_snapshot src/database/halo/views/vw_whodd_prd_col_attributes.sql:null:dbf1bdc94a23ad3963a7aba8d85bc229b3645de7:create

create or replace force editionable view halo.vw_whodd_prd_col_attributes (
    master_id,
    revision,
    master_title,
    master_description,
    source_system_ref,
    col_type,
    col_type_decode,
    name_partial,
    name_concatenated,
    name_concatenated_calc,
    language,
    dictionary_version,
    rec_category,
    rec_category_decode,
    rec_description,
    last_activation_date,
    last_modified_date,
    entity_id,
    rid
) as
    with col_type as (
        select
            lk.lv_numval1                                                                                                                             as
            col_type_id,
            min(lk.lv_charval1) keep(dense_rank first order by lk.nullified_date desc nulls first, lk.last_modified_date desc, lk.lv_createtime
            desc) as col_type_description
        from
            halodb.vw_gom_lv lk
        where
            lk.lv_refid = 116931
        group by
            lk.lv_numval1
    ), col_category as (
        select
            lk.lv_numval1                                                                                                                             as
            col_category_id,
            min(lk.lv_charval1) keep(dense_rank first order by lk.nullified_date desc nulls first, lk.last_modified_date desc, lk.lv_createtime
            desc) as col_category_description
        from
            halodb.vw_gom_lv lk
        where
            lk.lv_refid = 115434
        group by
            lk.lv_numval1
    )
    select
        gpm.master_id,
        gpm.revision,
        gpm.master_title,
        gpm.master_description,
        gpm.source_system_ref,
        gpc.child_num_9        as col_type,
        (
            select
                lk.col_type_description
            from
                col_type lk
            where
                lk.col_type_id = gpc.child_num_9
        )                      as col_type_decode,
        gpc.child_char255_1    as name_partial,
        gpc.child_char255_2    as name_concatenated,
        trim(regexp_replace(gpc.child_char255_1
                            || ' '
                            ||(
            select
                '('
                || lk.col_category_description
                || ')'
            from
                col_category lk
            where
                lk.col_category_id = gpc.child_num_20
        )
                            || ' '
                            ||(
            select
                lk.col_type_description
            from
                col_type lk
            where
                lk.col_type_id = gpc.child_num_9
        ), '\s+', ' '))        as name_concatenated_calc,
        gpc.child_char255_10   as language,
        gpc.child_char255_12   as dictionary_version,
        gpc.child_num_20       as rec_category,
        (
            select
                lk.col_category_description
            from
                col_category lk
            where
                lk.col_category_id = gpc.child_num_20
        )                      as col_category_decode,
        gpc.child_char4000_1   as rec_description,
        gpm.master_lastchanged as last_activation_date,
        gpc.last_modified_date,
        gpc.entity_id,
        gpc.rowid              as rid
    from
             halodb.vw_gom_process_master gpm
        join halodb.vw_gom_process_child gpc on gpm.master_id = gpc.child_id
                                                and gpm.revision = gpc.child_revision
                                                and gpm.entity_id = gpc.entity_id
                                                and gpc.page_id = '299';

