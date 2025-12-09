-- liquibase formatted sql
-- changeset HALODB:1764329721816 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_link_korea_mpid.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_link_korea_mpid.sql:null:685e0aae96a62afb25e280f2af431a048f911e5b:create

create table halodb.whodd_b_link_korea_mpid (
    drug_record_number            varchar2(6 char),
    seq_num1                      varchar2(2 char),
    seq_num2                      varchar2(3 char),
    kr_std_prod_code              varchar2(9 char),
    marketing_auth_holder         varchar2(80 char),
    pharm_form                    varchar2(80 char),
    strength_text                 varchar2(500 char),
    entity_id                     number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    last_modified_date            timestamp(6) default current_timestamp not null enable,
    whodd_b_link_korea_mpid_id    number default halo.seq_whodd_b_link_korea_mpid_pk.nextval not null enable,
    whodd_b_link_korea_version_id number,
    row_hash                      number(10, 0)
);

