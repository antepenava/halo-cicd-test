-- liquibase formatted sql
-- changeset HALODB:1764329720970 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_dsource.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_dsource.sql:null:1d2d026842b2ba8ce105ad85d0fb0c4afcb96baa:create

create table halodb.whodd_b_dsource (
    reference_code     varchar2(4 char),
    reference          varchar2(70 char),
    country_code       varchar2(3 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    language_code      varchar2(2 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    whodd_b_dsource_id number default halo.seq_whodd_b_dsource_pk.nextval not null enable,
    whodd_b_version_id number not null enable,
    row_hash           number(10, 0)
);

