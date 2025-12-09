-- liquibase formatted sql
-- changeset HALODB:1764329719195 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\tmp_hash_vocab.sql
-- sqlcl_snapshot src/database/halodb/tables/tmp_hash_vocab.sql:null:5e80502f773cf4f8736789c4e280023a7940f636:create

create table halodb.tmp_hash_vocab (
    tmp_hash_vocab_id number,
    shingle           varchar2(2 char),
    count_instances   number,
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
    cache
        parallel;

