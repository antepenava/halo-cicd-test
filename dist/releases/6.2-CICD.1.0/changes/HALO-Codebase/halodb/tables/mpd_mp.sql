-- liquibase formatted sql
-- changeset HALODB:1764329705511 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_mp.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_mp.sql:null:8fe9680ffd092febc69725ac5fe4cd55229b5f05:create

create table halodb.mpd_mp (
    mpd_st_mfl_id           number,
    master_id               number not null disable,
    revision                number not null disable,
    product_type_id         number,
    auth_type_id            number,
    sender_local_code       varchar2(60 char),
    info_date               date,
    product_code            varchar2(60 char),
    invented_name_part      varchar2(1500 char),
    scientific_name_part    varchar2(1500 char),
    strength_part           varchar2(1500 char),
    pharm_form_part         varchar2(1500 char),
    formulation_part        varchar2(1500 char),
    intended_use_part       varchar2(1500 char),
    target_pop_part         varchar2(1500 char),
    container_pack_part     varchar2(1500 char),
    device_part             varchar2(1500 char),
    trademark_name_part     varchar2(1500 char),
    time_period_part        varchar2(1500 char),
    delimiter_part          varchar2(1500 char),
    product_other_name      varchar2(1500 char),
    product_short_name      varchar2(1500 char),
    product_generic_name    varchar2(1500 char),
    orphan_designation_flag number,
    orphan_indication_type  number,
    orphan_procedure_num    number,
    orphan_auth_status      number,
    orphan_auth_date        date,
    orphan_designation_num  number,
    comment_product         varchar2(500 char),
    additional_monitoring   number,
    special_measures        number,
    paediatric_use_flag     number,
    halo_code_mfl           varchar2(60 char),
    mah_org_id              number,
    effective_date          date,
    product_company_name    varchar2(1500 char),
    mpd_st_source_id        number,
    withdrawn_date          date,
    flavour_part            varchar2(1500 char),
    country_iso2_code       varchar2(3 char),
    jurisdiction            varchar2(60 char),
    language_code           varchar2(60 char),
    mpd_mp_id               number default halo.seq_mpd_mp_pk.nextval not null disable,
    mpd_pi_id               number,
    last_modified_date      timestamp(6) default current_timestamp,
    suppress_coding_flag    number(1, 0),
    entity_id               number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable,
    halo_code               varchar2(60 char) generated always as ( 'PRD' || trim(to_char(master_id)) ) virtual
)
    cache;

create unique index halodb.idx_mpd_mp_pk on
    halodb.mpd_mp (
        mpd_mp_id
    );

alter table halodb.mpd_mp add constraint ak_mpd_mp_master_rev unique ( master_id,
                                                                       revision ) disable;

alter table halodb.mpd_mp
    add constraint mpd_mp_pk
        primary key ( mpd_mp_id )
            using index halodb.idx_mpd_mp_pk enable;

