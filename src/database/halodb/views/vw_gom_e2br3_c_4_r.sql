create or replace force editionable view halodb.vw_gom_e2br3_c_4_r (
    id,
    master_id,
    revision,
    seq_num,
    c_4_r_1,
    c_4_r_2,
    c_4_r_2_file_name,
    c_4_r_2_media_type,
    attachment_id,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.c_4_r_1,
        src.c_4_r_2,
        src.c_4_r_2_file_name,
        src.c_4_r_2_media_type,
        src.attachment_id,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_c_4_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"23d54f64acb0e59f7671883c43f9643edd045ec0","type":"VIEW","name":"VW_GOM_E2BR3_C_4_R","schemaName":"HALODB","sxml":""}