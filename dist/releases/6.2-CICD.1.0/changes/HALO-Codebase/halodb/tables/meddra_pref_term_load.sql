-- liquibase formatted sql
-- changeset HALODB:1764329690137 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\meddra_pref_term_load.sql
-- sqlcl_snapshot src/database/halodb/tables/meddra_pref_term_load.sql:null:7bb20eabae6ea7550f5b6217b6f433b887f1be2e:create

create table halodb.meddra_pref_term_load (
    meddra_version       number(8, 1) not null enable,
    language_code        varchar2(5 char) not null enable,
    pt_code              number(8, 0) not null enable,
    pt_name              varchar2(4000 char),
    primary_hlt_code     number(8, 0),
    pt_soc_code          number(20, 0),
    pt_whoart_code       varchar2(200 char),
    pt_harts_code        number(20, 0),
    pt_costart_sym       varchar2(500 char),
    pt_icd9_code         varchar2(200 char),
    pt_icd9cm_code       varchar2(200 char),
    pt_icd10_code        varchar2(200 char),
    pt_jart_code         varchar2(200 char),
    gender_specific_flag number(1, 0),
    last_modified_date   timestamp(6) default current_timestamp not null enable,
    serious_flag         number,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable
)
    parallel;

