-- liquibase formatted sql
-- changeset HALODB:1764329726227 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_organization.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_organization.sql:null:fde6e5d91cb3437bc0c787197e1e0a2398fd6855:create

create table halodb.whodd_c_organization (
    organization_id         varchar2(10 char),
    name                    varchar2(80 char),
    country_code            varchar2(10 char),
    language_code           varchar2(5 char),
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date      timestamp(6) default current_timestamp not null enable,
    whodd_c_organization_id number default halo.seq_whodd_c_organization_pk.nextval not null enable,
    whodd_c_version_id      number not null enable,
    row_hash                number(10, 0)
)
    parallel;

