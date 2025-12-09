-- liquibase formatted sql
-- changeset HALODB:1764329685315 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\imdrf_map_meddra_load.sql
-- sqlcl_snapshot src/database/halodb/tables/imdrf_map_meddra_load.sql:null:e81403b00d37f8eab0452cd18e75b9bf2706d477:create

create table halodb.imdrf_map_meddra_load (
    imdrf_code  varchar2(10 char) not null enable,
    meddra_code number,
    entity_id   number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
no inmemory
    parallel;

