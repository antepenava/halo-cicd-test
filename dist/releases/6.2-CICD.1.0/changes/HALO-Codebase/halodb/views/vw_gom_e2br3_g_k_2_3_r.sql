-- liquibase formatted sql
-- changeset HALODB:1764329896651 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_g_k_2_3_r.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_g_k_2_3_r.sql:null:9690fc3c032a39304245ceb689a2592dc8308795:create

create or replace force editionable view halodb.vw_gom_e2br3_g_k_2_3_r (
    id,
    master_id,
    revision,
    product_id,
    seq_num,
    g_k_2_3_r_1,
    g_k_2_3_r_1_kr_1a,
    g_k_2_3_r_1_kr_1b,
    g_k_2_3_r_1_local,
    g_k_2_3_r_2a,
    g_k_2_3_r_2b,
    g_k_2_3_r_3a,
    g_k_2_3_r_3b,
    substance_name_override,
    subid_target_override,
    map_icsr_substance_term_id,
    migration_substance_term,
    migration_substance_type,
    migration_substance_code,
    whodrug_id,
    whodrug_version,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.product_id,
        src.seq_num,
        src.g_k_2_3_r_1,
        src.g_k_2_3_r_1_kr_1a,
        src.g_k_2_3_r_1_kr_1b,
        src.g_k_2_3_r_1_local,   -- B5
        src.g_k_2_3_r_2a,
        src.g_k_2_3_r_2b,
        src.g_k_2_3_r_3a,
        src.g_k_2_3_r_3b,
        src.substance_name_override,
        src.subid_target_override,
        src.map_icsr_substance_term_id,
        src.migration_substance_term,
        src.migration_substance_type,
        src.migration_substance_code,
        src.whodrug_id,
        src.whodrug_version, 
   --SRC.INPUT_KEY,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_g_k_2_3_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

