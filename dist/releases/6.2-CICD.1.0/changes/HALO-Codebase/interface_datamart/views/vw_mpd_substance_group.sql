-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329992524 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_substance_group.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_substance_group.sql:null:14d863fd241b82a5dfd6ec40c0fb14730f0615ec:create

create or replace force editionable view interface_datamart.vw_mpd_substance_group (
    mpd_substance_group_id,
    substance_group_type_id,
    mpd_st_source_id,
    mpd_pi_id,
    name_variation_type_id,
    master_id,
    revision,
    base_substance_halo_code,
    sender_local_code,
    comment_sub_grp,
    suppress_coding_flag,
    halo_code,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_substance_group_id,
        src.substance_group_type_id,
        src.mpd_st_source_id,
        src.mpd_pi_id,
        src.name_variation_type_id,
        src.master_id,
        src.revision,
        src.base_substance_halo_code,
        src.sender_local_code,
        src.comment_sub_grp,
        src.suppress_coding_flag,
        src.halo_code,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_mpd_substance_group src;

