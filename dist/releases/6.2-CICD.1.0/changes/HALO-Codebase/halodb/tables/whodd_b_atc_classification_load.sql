-- liquibase formatted sql
-- changeset HALODB:1764329720023 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\whodd_b_atc_classification_load.sql
-- sqlcl_snapshot src/database/halodb/tables/whodd_b_atc_classification_load.sql:null:6d752080a3533d7d6d226e725500787831055290:create

create table halodb.whodd_b_atc_classification_load (
    drug_record_number varchar2(6 char),
    seq_num1           varchar2(2 char),
    seq_num2           varchar2(3 char),
    check_digit        varchar2(1 char),
    atc_code           varchar2(7 char),
    year_quarter       varchar2(3 char),
    official_atc_code  varchar2(1 char),
    entity_id          number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    language_code      varchar2(2 char),
    last_modified_date timestamp(6) default current_timestamp not null enable,
    short_version      varchar2(20 char)
);

