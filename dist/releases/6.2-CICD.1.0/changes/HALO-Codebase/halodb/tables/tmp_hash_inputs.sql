-- liquibase formatted sql
-- changeset HALODB:1764329719113 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\tmp_hash_inputs.sql
-- sqlcl_snapshot src/database/halodb/tables/tmp_hash_inputs.sql:null:9a121a587e5e8f68a855e30e657dae2630d5549c:create

create table halodb.tmp_hash_inputs (
    tmp_hash_input_id number,
    source_str        varchar2(2000 char),
    v01               number,
    v02               number,
    v03               number,
    v04               number,
    v05               number,
    v06               number,
    v07               number,
    v08               number,
    v09               number,
    v10               number,
    v11               number,
    v12               number,
    v13               number,
    v14               number,
    v15               number,
    v16               number,
    v17               number,
    v18               number,
    v19               number,
    v20               number,
    vtmp              number,
    entity_id         number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

