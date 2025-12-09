-- liquibase formatted sql
-- changeset HALODB:1764329722675 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_med_prod_replacement_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_med_prod_replacement_load.sql:null:3a46832c68d58b94f1ddb190b563fe661beec0d6:create

create table halodb.whodd_b_med_prod_replacement_load (
    short_version       varchar2(20 char),
    language_code       varchar2(5 char),
    drug_record_num_old varchar2(6 char),
    seq_num1_old        varchar2(2 char),
    seq_num2_old        varchar2(3 char),
    year_quarter        varchar2(3 char),
    drug_record_num_new varchar2(6 char),
    seq_num1_new        varchar2(2 char),
    seq_num2_new        varchar2(3 char),
    last_modified_date  timestamp(6),
    entity_id           number
)
    cache;

