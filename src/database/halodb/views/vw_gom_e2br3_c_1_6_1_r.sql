create or replace force editionable view halodb.vw_gom_e2br3_c_1_6_1_r (
    id,
    master_id,
    revision,
    seq_num,
    c_1_6_1_r_1,
    c_1_6_1_r_2,
    c_1_6_1_r_2_file_name,
    c_1_6_1_r_2_media_type,
    c_1_6_1_r_2_doc_type,
    last_modified_date,
    entity_id
) as
    select
        src.id,
        src.master_id,
        src.revision,
        src.seq_num,
        src.c_1_6_1_r_1,
        src.c_1_6_1_r_2,
        src.c_1_6_1_r_2_file_name,
        src.c_1_6_1_r_2_media_type,
        src.c_1_6_1_r_2_doc_type,
        src.last_modified_date,
        src.entity_id
    from
        halodb.gom_e2br3_c_1_6_1_r src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');


-- sqlcl_snapshot {"hash":"d71943b6c86c1c500330b34122b9260557bd16d1","type":"VIEW","name":"VW_GOM_E2BR3_C_1_6_1_R","schemaName":"HALODB","sxml":""}