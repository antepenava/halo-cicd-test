-- liquibase formatted sql
-- changeset HALODB:1764329663549 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_lv_temp_audit.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_lv_temp_audit.sql:null:0f824cfd535e5233c445322797716806f5759788:create

create table halodb.gom_lv_temp_audit (
    lv_id                number(10, 0) not null enable,
    lv_lastchanged       timestamp(6),
    lv_refname           varchar2(255 char),
    lv_refid             number,
    lv_numval1           number(10, 0),
    lv_numval2           number(10, 0),
    lv_charval1          varchar2(4000 char),
    lv_charval2          varchar2(4000 char),
    lv_dateval1          date,
    lv_dateval2          date,
    lv_sortorder         number(19, 0),
    lv_createtime        timestamp(6),
    lv_charval3          varchar2(4000 char),
    lv_limit_to_process  number,
    lv_limit_to_group    number,
    lv_factorylocked     number,
    lv_numval3           number,
    lv_charval4          varchar2(4000 char),
    audit_seq            number,
    old_new              varchar2(3 char),
    audit_timestamp      timestamp(6),
    audit_user           varchar2(255 char),
    lv_charval5          varchar2(4000 char),
    lv_charval6          varchar2(4000 char),
    lv_charval7          varchar2(4000 char),
    lv_is_factory        number,
    lv_requirement       varchar2(4000 char),
    lv_numval4           number,
    entity_id            number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    nullified_date       timestamp(6),
    entity_specific      number,
    enviroment_specific  number,
    block_distribution   number,
    lv_language_code     varchar2(30 byte),
    lv_charval8          varchar2(4000 byte),
    lv_charval9          varchar2(4000 byte),
    lv_numval5           number,
    lv_numval6           number,
    gom_lv_temp_audit_id number default ( halo.seq_gom_lv_temp_audit_pk.nextval ) not null enable
)
    parallel;

