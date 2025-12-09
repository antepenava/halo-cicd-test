-- liquibase formatted sql
-- changeset HALODB:1764329924269 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_meddra_seq_hlt_pref_comp.sql
-- sqlcl_snapshot src/database/halodb/views/vw_meddra_seq_hlt_pref_comp.sql:null:604edafbe64f8beec1a78064f80cfa525f01abe4:create

create or replace force editionable view halodb.vw_meddra_seq_hlt_pref_comp (
    meddra_seq_hlt_pref_comp_id,
    meddra_version,
    language_code,
    h_p_version_date,
    h_p_action_code,
    h_p_mod_fld_num,
    hlt_code,
    pt_code,
    last_modified_date
) as
    select
        src.meddra_seq_hlt_pref_comp_id,
        src.meddra_version,
        src.language_code,
        src.h_p_version_date,
        src.h_p_action_code,
        src.h_p_mod_fld_num,
        src.hlt_code,
        src.pt_code,
        src.last_modified_date
    from
        halodb.meddra_seq_hlt_pref_comp src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

