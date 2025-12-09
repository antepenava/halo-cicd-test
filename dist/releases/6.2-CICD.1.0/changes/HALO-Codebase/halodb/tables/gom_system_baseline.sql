-- liquibase formatted sql
-- changeset HALODB:1764329672257 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_system_baseline.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_system_baseline.sql:null:18b7bdf07c9d416cfa0c063c0efd4f533b94858c:create

create table halodb.gom_system_baseline (
    area                   varchar2(23 char),
    item                   varchar2(511 char),
    md5                    raw(2000),
    baseline               varchar2(50 char),
    timestamp              timestamp(6),
    entity_id              number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    gom_system_baseline_id number default ( halo.seq_gom_system_baseline_pk.nextval ) not null enable
)
    parallel;

