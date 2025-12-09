-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329993333 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_parent_past_drug_substance.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_parent_past_drug_substance.sql:null:0d027efca9a8fbe1534118021f28a7ec7124c602:create

create or replace force editionable view interface_datamart.vw_parent_past_drug_substance (
    parent_past_drug_substance_id,
    parent_past_drug_id,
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
    whodrug_id,
    whodrug_version,
    map_icsr_substance_term_id,
    migration_substance_term,
    migration_substance_type,
    migration_substance_code,
    last_modified_date,
    source_rowid,
    entity_id
) as
    select
        src.id                    as parent_past_drug_substance_id,
        src.gom_e2br3_d_10_8_r_id as parent_past_drug_id,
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
        src.whodrug_id,
        src.whodrug_version,
        src.map_icsr_substance_term_id,
        src.migration_substance_term,
        src.migration_substance_type,
        src.migration_substance_code,
        src.last_modified_date,
        src.rowid                 as source_rowid,
        src.entity_id
    from
        (
            select
                src2.*,
                src2.rowid as source_rowid,
                row_number()
                over(partition by id
                     order by
                         entity_id desc
                )          rn
            from
                halodb.vw_gom_e2br3_d_10_8_r_substance src2
        ) src;

