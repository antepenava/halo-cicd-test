-- liquibase formatted sql
-- changeset HALODB:1764329727280 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_prod_group.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_prod_group.sql:null:55635f11b52d7fd89ceefe4813ffaa287a4a59d1:create

create table halodb.whodd_c_prod_group (
    prd_grp_id            varchar2(10 char),
    prd_grp_name          varchar2(60 char),
    date_recorded         varchar2(8 char),
    language_code         varchar2(5 char),
    entity_id             number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date    timestamp(6) default current_timestamp not null enable,
    whodd_c_prod_group_id number default halo.seq_whodd_c_prod_group_pk.nextval not null enable,
    whodd_c_version_id    number not null enable,
    row_hash              number(10, 0)
)
    parallel;

