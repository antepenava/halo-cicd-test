-- liquibase formatted sql
-- changeset HALODB:1764329894543 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_gom_e2br3_d_10_8_r_substance.sql
-- sqlcl_snapshot src/database/halodb/views/vw_gom_e2br3_d_10_8_r_substance.sql:null:bc82a3a7b1825bca36110f892245783e0dc20a13:create

create or replace force editionable view halodb.vw_gom_e2br3_d_10_8_r_substance (
    id,
    gom_e2br3_d_10_8_r_id,
    master_id,
    revision,
    seq_num,
    subid,
    subid_version,
    subid_target_override,
    substance_name,
    substance_name_local,
    substance_name_override,
    substance_strength_value,
    substance_strength_unit,
    whodrug_id,
    whodrug_version,
    map_icsr_substance_term_id,
    migration_substance_term,
    migration_substance_type,
    migration_substance_code,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.gom_e2br3_d_10_8_r_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.subid,
        src.subid_version,
        src.subid_target_override,
        src.substance_name,
        src.substance_name_local,
        src.substance_name_override,
        src.substance_strength_value,
        src.substance_strength_unit,
        src.whodrug_id,
        src.whodrug_version,
        src.map_icsr_substance_term_id,
        src.migration_substance_term,
        src.migration_substance_type,
        src.migration_substance_code,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_d_10_8_r_substance src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

