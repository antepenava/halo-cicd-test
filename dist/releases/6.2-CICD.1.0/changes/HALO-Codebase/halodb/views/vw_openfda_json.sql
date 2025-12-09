-- liquibase formatted sql
-- changeset HALODB:1764329938581 stripComments:false  logicalFilePath:HALO-Codebase\halodb\views\vw_openfda_json.sql
-- sqlcl_snapshot src/database/halodb/views/vw_openfda_json.sql:null:19cb54a6d675fa320fa0b4a1b1dd91ce3fa80e88:create

create or replace force editionable view halodb.vw_openfda_json (
    id,
    fetched_at,
    result
) as
    select
        id,
        fetched_at,
        result
    from
        halodb.openfda_json
    where
        entity_id = 1
        or entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID');

