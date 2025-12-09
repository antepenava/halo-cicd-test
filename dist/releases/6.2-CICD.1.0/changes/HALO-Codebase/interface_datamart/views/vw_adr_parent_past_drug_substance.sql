-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329951568 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_adr_parent_past_drug_substance.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_adr_parent_past_drug_substance.sql:null:af2e8b4e5af0346f327bccd9e6c9d8e0dcfe1a81:create

create or replace force editionable view interface_datamart.vw_adr_parent_past_drug_substance (
    adr_parent_past_drug_substance_id,
    adr_parent_past_drug_id,
    master_id,
    revision,
    seq_num,
    subid,
    subid_version,
    subid_target_override,
    substance_name,
    substance_name_override,
    substance_strength_value,
    substance_strength_unit,
    map_icsr_substance_term_id,
    migration_substance_term,
    migration_substance_type,
    migration_substance_code,
    whodrug_id,
    whodrug_version,
    coded_mpd_substance_id,
    coded_modified_date,
    last_modified_date,
    source_rowid
) as
    select
        src.id                    as adr_parent_past_drug_substance_id,
        src.gom_e2br3_d_10_8_r_id as adr_parent_past_drug_id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.subid,
        src.subid_version,
        src.subid_target_override,
        src.substance_name,
        src.substance_name_override,
        src.substance_strength_value,
        src.substance_strength_unit,
        src.map_icsr_substance_term_id,
        src.migration_substance_term,
        src.migration_substance_type,
        src.migration_substance_code,
        src.whodrug_id,
        src.whodrug_version,
        m.mpd_substance_id        as coded_mpd_substance_id,
        m.modified_date           as coded_modified_date,
        src.last_modified_date,
        src.rowid                 as source_rowid
    from
        halodb.vw_gom_e2br3_d_10_8_r_substance src
        left join halodb.vw_map_icsr_substance_term      m on src.map_icsr_substance_term_id = m.map_icsr_substance_term_id;

