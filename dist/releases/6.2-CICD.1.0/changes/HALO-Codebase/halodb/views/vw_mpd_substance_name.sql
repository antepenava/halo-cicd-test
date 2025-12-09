-- liquibase formatted sql
-- changeset HALODB:1764329937674 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_mpd_substance_name.sql
-- sqlcl_snapshot src/database/halodb/views/vw_mpd_substance_name.sql:null:6d06ab2205b9bce7e4376f7f9c5579ef4e203f5c:create

create or replace force editionable view halodb.vw_mpd_substance_name (
    mpd_substance_id,
    mpd_st_source_id,
    substance_name,
    language_code,
    substance_name_type_id,
    deprecated_flag,
    sender_local_code,
    mpd_substance_name_id,
    last_modified_date,
    simhash,
    entity_id
) as
    select
        mpd_substance_id,
        mpd_st_source_id,
        substance_name,
        language_code,
        substance_name_type_id,
        deprecated_flag,
        sender_local_code,
        mpd_substance_name_id,
        last_modified_date,
        simhash,
        entity_id
    from
        halodb.mpd_substance_name
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

