-- liquibase formatted sql
-- changeset HALODB:1764329662428 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_lv.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_lv.sql:null:68b64649565f091dd6dcf6b4be4e6c7e14e54363:create

create table halodb.gom_lv (
    lv_id               number(10, 0) default halo.gom_lv_seq.nextval not null enable,
    lv_lastchanged      timestamp(6),
    lv_refname          varchar2(255 char),
    lv_refid            number,
    lv_numval1          number,
    lv_numval2          number,
    lv_charval1         varchar2(4000 char),
    lv_charval2         varchar2(4000 char),
    lv_dateval1         date,
    lv_dateval2         date,
    lv_sortorder        number(19, 0),
    lv_createtime       timestamp(6),
    lv_charval3         varchar2(4000 char),
    lv_limit_to_process number,
    lv_limit_to_group   number,
    lv_factorylocked    number,
    lv_numval3          number,
    lv_charval4         varchar2(4000 char),
    lv_charval5         varchar2(4000 char),
    lv_charval6         varchar2(4000 char),
    lv_charval7         varchar2(4000 char),
    lv_is_factory       number,
    lv_requirement      varchar2(4000 char),
    lv_numval4          number,
    last_modified_date  timestamp(6) default current_timestamp,
    nullified_date      timestamp(6),
    entity_id           number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    entity_specific     number,
    enviroment_specific number,
    block_distribution  number,
    lv_language_code    varchar2(30 byte) default 'EN',
    lv_charval8         varchar2(4000 char),
    lv_charval9         varchar2(4000 char),
    lv_numval5          number,
    lv_numval6          number
)
    parallel;

create unique index halodb.idx_gom_lv_pk on
    halodb.gom_lv (
        lv_id
    );

alter table halodb.gom_lv
    add constraint gom_lv_pk
        primary key ( lv_id )
            using index halodb.idx_gom_lv_pk enable;

