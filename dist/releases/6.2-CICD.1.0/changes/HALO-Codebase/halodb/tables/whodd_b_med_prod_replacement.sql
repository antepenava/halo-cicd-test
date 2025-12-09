-- liquibase formatted sql
-- changeset HALODB:1764329722611 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_med_prod_replacement.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_med_prod_replacement.sql:null:89a7f763a1307f45f0dd6474490fa76a60db1389:create

create table halodb.whodd_b_med_prod_replacement (
    whodd_b_med_prod_replacement_id number default halo.seq_whodd_b_med_prod_replacement_pk.nextval not null enable,
    whodd_b_version_id              number not null enable,
    language_code                   varchar2(5 char) not null enable,
    drug_record_num_old             varchar2(6 char) not null enable,
    seq_num1_old                    varchar2(2 char) not null enable,
    seq_num2_old                    varchar2(3 char) not null enable,
    year_quarter                    varchar2(3 char) not null enable,
    drug_record_num_new             varchar2(6 char) not null enable,
    seq_num1_new                    varchar2(2 char) not null enable,
    seq_num2_new                    varchar2(3 char) not null enable,
    last_modified_date              timestamp(6) not null enable,
    entity_id                       number not null enable
)
    cache;

