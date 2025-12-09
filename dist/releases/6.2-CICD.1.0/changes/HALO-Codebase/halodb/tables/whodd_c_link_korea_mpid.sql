-- liquibase formatted sql
-- changeset HALODB:1764329724852 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_c_link_korea_mpid.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_c_link_korea_mpid.sql:null:6d6c198d54cd56f1efd06b8952c06bc6308f76c0:create

create table halodb.whodd_c_link_korea_mpid (
    med_prod_id                   varchar2(10 char),
    kr_std_prod_code              varchar2(9 char),
    marketing_auth_holder         varchar2(80 char),
    pharm_form                    varchar2(80 char),
    strength_text                 varchar2(2000 char),
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date            timestamp(6) default current_timestamp not null enable,
    whodd_c_link_korea_mpid_id    number default halo.seq_whodd_c_link_korea_mpid_pk.nextval not null enable,
    whodd_c_link_korea_version_id number,
    row_hash                      number(10, 0)
)
    parallel;

