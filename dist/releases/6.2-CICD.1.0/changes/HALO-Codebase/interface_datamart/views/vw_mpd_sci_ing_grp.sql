-- liquibase formatted sql
-- changeset INTERFACE_DATAMART:1764329990670 stripComments:false  logicalFilePath:HALO-Codebase\interface_datamart\views\vw_mpd_sci_ing_grp.sql
-- sqlcl_snapshot src/database/interface_datamart/views/vw_mpd_sci_ing_grp.sql:null:b0895bad8f04d5a29108a1320e285ab568c9a4a1:create

create or replace force editionable view interface_datamart.vw_mpd_sci_ing_grp (
    mpd_sci_ing_grp_id,
    mpd_st_source_id,
    mpd_sp_id,
    mpd_pi_id,
    master_id,
    revision,
    halo_code,
    group_name,
    master_description,
    name_variation_type_id,
    product_type_id,
    sender_local_code,
    comment_sci_ing_grp,
    scientific_code,
    suppress_coding_flag,
    ing_count,
    last_modified_date,
    source_rowid
) as
    select
        src.mpd_sci_ing_grp_id,
        src.mpd_st_source_id,
        src.mpd_sp_id,
        src.mpd_pi_id,
        src.master_id,
        src.revision,
        src.halo_code,
        gpm.master_title as group_name,
        gpm.master_description,
        src.name_variation_type_id,
        src.product_type_id,
        src.sender_local_code,
        src.comment_sci_ing_grp,
        src.scientific_code,
        src.suppress_coding_flag,
        src.ing_count,
        src.last_modified_date,
        src.rowid        as source_rowid
    from
             halodb.vw_mpd_sci_ing_grp src
        join halodb.vw_gom_process_master gpm on src.master_id = gpm.master_id
                                                 and src.revision = gpm.revision;

