-- liquibase formatted sql
-- changeset HALODB:1764329723016 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_version.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_version.sql:null:a625ad7593e2a5bc273d6f2e80da71917c14682c:create

create table halodb.whodd_b_version (
    whodd_b_version_id  number default halo.seq_whodd_b_version_pk.nextval not null enable,
    version             varchar2(60 char),
    short_version       varchar2(20 char),
    language_code       varchar2(5 char),
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date  timestamp(6) default current_timestamp not null enable,
    version_date_number number(8, 0)
)
    parallel;

