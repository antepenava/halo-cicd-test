-- liquibase formatted sql
-- changeset HALO:1764329022316 stripComments:false  logicalFilePath:HALO-Codebase\halo\views\gom_view_deprecated_meddra_llt_view.sql
-- sqlcl_snapshot src/database/halo/views/gom_view_deprecated_meddra_llt_view.sql:null:35337686b40b3e123fa5b13d77359a768637a6d9:create

create or replace force editionable view halo.gom_view_deprecated_meddra_llt_view (
    master_id,
    master_title,
    revision,
    area,
    id,
    meddra_code,
    meddra_version,
    llt_name,
    pt_code,
    pt_name,
    hlt_code,
    hlgt_code,
    soc_code
) as
    with mversion as (
        select
            gom_get_common_profile_value(
                parameter => 'Dictionaries',
                key       => 'MedDRA version',
                flip      => 0
            ) cversion
        from
            dual
    )
    select
        m.master_id,
        m.master_title,
        m.revision,
        'Reaction/event' area,
        e.id,
        e.e_i_2_1b       meddra_code,
        e.e_i_2_1a       meddra_version,
        f.llt_name,
        f.pt_code,
        f.pt_name,
        f.hlt_code,
        f.hlgt_code,
        f.soc_code
    from
             gom_process_master m
        join gom_e2br3_e e
        join meddra_full f on f.llt_code = e.e_i_2_1b
                              and llt_deprecated_flag = 1
                              and language_code = 'EN'
                              and meddra_version = (
            select
                cversion
            from
                mversion
        ) on e.master_id = m.master_id
             and e.revision = m.revision
             and e.revision = m.revision
    where
            m.current_revision = 1
        and nvl(m.master_deactivated, 0) = 0
    union all
    select
        m.master_id,
        m.master_title,
        m.revision,
        'Test results' area,
        e.id,
        e.f_r_2_2b     meddra_code,
        e.f_r_2_2a     meddra_version,
        f.llt_name,
        f.pt_code,
        f.pt_name,
        f.hlt_code,
        f.hlgt_code,
        f.soc_code
    from
             gom_process_master m
        join gom_e2br3_f_r e
        join meddra_full f on f.llt_code = e.f_r_2_2b
                              and llt_deprecated_flag = 1
                              and language_code = 'EN'
                              and meddra_version = (
            select
                cversion
            from
                mversion
        ) on e.master_id = m.master_id
             and e.revision = m.revision
    where
            m.current_revision = 1
        and nvl(m.master_deactivated, 0) = 0
    union all
    select
        m.master_id,
        m.master_title,
        m.revision,
        'Drug indications' area,
        e.id,
        e.g_k_7_r_2b       meddra_code,
        e.g_k_7_r_2a       meddra_version,
        f.llt_name,
        f.pt_code,
        f.pt_name,
        f.hlt_code,
        f.hlgt_code,
        f.soc_code
    from
             gom_process_master m
        join gom_e2br3_g_k_7_r e
        join meddra_full f on f.llt_code = e.g_k_7_r_2b
                              and llt_deprecated_flag = 1
                              and language_code = 'EN'
                              and meddra_version = (
            select
                cversion
            from
                mversion
        ) on e.master_id = m.master_id
             and e.revision = m.revision
    where
            m.current_revision = 1
        and nvl(m.master_deactivated, 0) = 0
    union all
    select
        m.master_id,
        m.master_title,
        m.revision,
        'Patient Medical history' area,
        e.id,
        e.d_7_1_r_1b              meddra_code,
        e.d_7_1_r_1a              meddra_version,
        f.llt_name,
        f.pt_code,
        f.pt_name,
        f.hlt_code,
        f.hlgt_code,
        f.soc_code
    from
             gom_process_master m
        join gom_e2br3_d_7_1_r e
        join meddra_full f on f.llt_code = e.d_7_1_r_1b
                              and llt_deprecated_flag = 1
                              and language_code = 'EN'
                              and meddra_version = (
            select
                cversion
            from
                mversion
        ) on e.master_id = m.master_id
             and e.revision = m.revision
    where
            m.current_revision = 1
        and nvl(m.master_deactivated, 0) = 0
    union all
    select
        m.master_id,
        m.master_title,
        m.revision,
        'Patient Past Drug history' area,
        e.id,
        to_number(e.d_8_r_6b)       meddra_code,
        e.d_8_r_6a                  meddra_version,
        f.llt_name,
        f.pt_code,
        f.pt_name,
        f.hlt_code,
        f.hlgt_code,
        f.soc_code
    from
             gom_process_master m
        join gom_e2br3_d_8_r e
        join meddra_full f on f.llt_code = to_number(e.d_8_r_6b)
                              and llt_deprecated_flag = 1
                              and language_code = 'EN'
                              and meddra_version = (
            select
                cversion
            from
                mversion
        ) on e.master_id = m.master_id
             and e.revision = m.revision
    where
            m.current_revision = 1
        and nvl(m.master_deactivated, 0) = 0
    union all
    select
        m.master_id,
        m.master_title,
        m.revision,
        'Patient Past Drug history - reaction' area,
        e.id,
        to_number(e.d_8_r_7b)                  meddra_code,
        e.d_8_r_7a                             meddra_version,
        f.llt_name,
        f.pt_code,
        f.pt_name,
        f.hlt_code,
        f.hlgt_code,
        f.soc_code
    from
             gom_process_master m
        join gom_e2br3_d_8_r e
        join meddra_full f on f.llt_code = to_number(e.d_8_r_7b)
                              and llt_deprecated_flag = 1
                              and language_code = 'EN'
                              and meddra_version = (
            select
                cversion
            from
                mversion
        ) on e.master_id = m.master_id
             and e.revision = m.revision
    where
            m.current_revision = 1
        and nvl(m.master_deactivated, 0) = 0
    union all
    select
        m.master_id,
        m.master_title,
        m.revision,
        'Death cause (reported)' area,
        e.id,
        to_number(e.d_9_2_r_1b)  meddra_code,
        e.d_9_2_r_1a             meddra_version,
        f.llt_name,
        f.pt_code,
        f.pt_name,
        f.hlt_code,
        f.hlgt_code,
        f.soc_code
    from
             gom_process_master m
        join gom_e2br3_d_9_2_r e
        join meddra_full f on f.llt_code = to_number(e.d_9_2_r_1b)
                              and llt_deprecated_flag = 1
                              and language_code = 'EN'
                              and meddra_version = (
            select
                cversion
            from
                mversion
        ) on e.master_id = m.master_id
             and e.revision = m.revision
    where
            m.current_revision = 1
        and nvl(m.master_deactivated, 0) = 0
    union all
    select
        m.master_id,
        m.master_title,
        m.revision,
        'Death cause (determined)' area,
        e.id,
        to_number(e.d_9_4_r_1b)    meddra_code,
        e.d_9_4_r_1a               meddra_version,
        f.llt_name,
        f.pt_code,
        f.pt_name,
        f.hlt_code,
        f.hlgt_code,
        f.soc_code
    from
             gom_process_master m
        join gom_e2br3_d_9_4_r e
        join meddra_full f on f.llt_code = to_number(e.d_9_4_r_1b)
                              and llt_deprecated_flag = 1
                              and language_code = 'EN'
                              and meddra_version = (
            select
                cversion
            from
                mversion
        ) on e.master_id = m.master_id
             and e.revision = m.revision
    where
            m.current_revision = 1
        and nvl(m.master_deactivated, 0) = 0
    union all
    select
        m.master_id,
        m.master_title,
        m.revision,
        'Parent Medical history'   area,
        e.id,
        to_number(e.d_10_7_1_r_1b) meddra_code,
        e.d_10_7_1_r_1a            meddra_version,
        f.llt_name,
        f.pt_code,
        f.pt_name,
        f.hlt_code,
        f.hlgt_code,
        f.soc_code
    from
             gom_process_master m
        join gom_e2br3_d_10_7_1_r e
        join meddra_full f on f.llt_code = to_number(e.d_10_7_1_r_1b)
                              and llt_deprecated_flag = 1
                              and language_code = 'EN'
                              and meddra_version = (
            select
                cversion
            from
                mversion
        ) on e.master_id = m.master_id
             and e.revision = m.revision
    where
            m.current_revision = 1
        and nvl(m.master_deactivated, 0) = 0
    union all
    select
        m.master_id,
        m.master_title,
        m.revision,
        'Parent Past Drug history' area,
        e.id,
        to_number(e.d_10_8_r_6b)   meddra_code,
        e.d_10_8_r_6a              meddra_version,
        f.llt_name,
        f.pt_code,
        f.pt_name,
        f.hlt_code,
        f.hlgt_code,
        f.soc_code
    from
             gom_process_master m
        join gom_e2br3_d_10_8_r e
        join meddra_full f on f.llt_code = to_number(e.d_10_8_r_6b)
                              and llt_deprecated_flag = 1
                              and language_code = 'EN'
                              and meddra_version = (
            select
                cversion
            from
                mversion
        ) on e.master_id = m.master_id
             and e.revision = m.revision
    where
            m.current_revision = 1
        and nvl(m.master_deactivated, 0) = 0
    union all
    select
        m.master_id,
        m.master_title,
        m.revision,
        'Parent Past Drug history - reaction' area,
        e.id,
        to_number(e.d_10_8_r_7b)              meddra_code,
        e.d_10_8_r_7a                         meddra_version,
        f.llt_name,
        f.pt_code,
        f.pt_name,
        f.hlt_code,
        f.hlgt_code,
        f.soc_code
    from
             gom_process_master m
        join gom_e2br3_d_10_8_r e
        join meddra_full f on f.llt_code = to_number(e.d_10_8_r_7b)
                              and llt_deprecated_flag = 1
                              and language_code = 'EN'
                              and meddra_version = (
            select
                cversion
            from
                mversion
        ) on e.master_id = m.master_id
             and e.revision = m.revision
    where
            m.current_revision = 1
        and nvl(m.master_deactivated, 0) = 0
    union all
    select
        m.master_id,
        m.master_title,
        m.revision,
        'Diagnosis'           area,
        e.id,
        to_number(e.h_3_r_1b) meddra_code,
        e.h_3_r_1a            meddra_version,
        f.llt_name,
        f.pt_code,
        f.pt_name,
        f.hlt_code,
        f.hlgt_code,
        f.soc_code
    from
             gom_process_master m
        join gom_e2br3_h_3_r e
        join meddra_full f on f.llt_code = to_number(e.h_3_r_1b)
                              and llt_deprecated_flag = 1
                              and language_code = 'EN'
                              and meddra_version = (
            select
                cversion
            from
                mversion
        ) on e.master_id = m.master_id
             and e.revision = m.revision
    where
            m.current_revision = 1
        and nvl(m.master_deactivated, 0) = 0;

