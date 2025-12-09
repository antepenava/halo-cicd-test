-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329988199 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_mp_group.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_mp_group.sql:null:629434c54f0150e5dc9c350eb619969fbf454053:create

create or replace force editionable view interface_datamart.vw_mpd_mp_group (
    mpd_mp_group_id,
    master_id,
    revision,
    halo_code,
    mpd_st_source_id,
    name_variation_type_id,
    product_type_id,
    mpd_pi_id,
    group_name,
    master_description,
    sender_local_code,
    comment_mp_group,
    suppress_coding_flag,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_mp_group_id,
        src.master_id,
        src.revision,
        src.halo_code,
        src.mpd_st_source_id,
        src.name_variation_type_id,
        src.product_type_id,
        src.mpd_pi_id,
        gpm.master_title as group_name,
        gpm.master_description,
        src.sender_local_code,
        src.comment_mp_group,
        src.suppress_coding_flag,
        src.last_modified_date,
        src.rowid        as source_rowid
    from
             halodb.vw_mpd_mp_group src
        join halodb.vw_gom_process_master gpm on src.master_id = gpm.master_id
                                                 and src.revision = gpm.revision;

