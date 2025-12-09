-- liquibase formatted sql
-- changeset HALODB:1764329943074 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_whodd_b_link_korea_cas.sql
-- sqlcl_snapshot src/database/halodb/views/vw_whodd_b_link_korea_cas.sql:null:6c33be44980d8b3936cbf6a2919397df09ab069a:create

create or replace force editionable view halodb.vw_whodd_b_link_korea_cas (
    whodd_b_link_korea_cas_id,
    whodd_b_link_korea_version_id,
    cas_num,
    kr_substance_code,
    last_modified_date
) as
    select
        src.whodd_b_link_korea_cas_id,
        src.whodd_b_link_korea_version_id,
        src.cas_num,
        src.kr_substance_code,
        src.last_modified_date
    from
        halodb.whodd_b_link_korea_cas src
    where
        src.entity_id = 1
        or src.entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

