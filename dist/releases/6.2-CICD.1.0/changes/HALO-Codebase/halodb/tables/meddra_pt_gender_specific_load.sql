-- liquibase formatted sql
-- changeset HALODB:1764329690327 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_pt_gender_specific_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_pt_gender_specific_load.sql:null:edab5bf69d600a6a2371ba732a1ae3ed03b39607:create

create table halodb.meddra_pt_gender_specific_load (
    pt_code              number(8, 0) not null enable,
    pt_name              varchar2(4000 char),
    gender_specific_flag number,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date   timestamp(6) default current_timestamp not null enable
)
    parallel;

