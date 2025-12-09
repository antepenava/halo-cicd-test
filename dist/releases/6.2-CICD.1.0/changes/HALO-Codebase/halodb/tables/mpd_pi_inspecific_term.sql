-- liquibase formatted sql
-- changeset HALODB:1764329708500 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_pi_inspecific_term.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_pi_inspecific_term.sql:null:ec2cfc41f2ef36b4144618ef952d3da9d8890f3b:create

create table halodb.mpd_pi_inspecific_term (
    mpd_pi_inspecific_term_id number default halo.seq_mpd_pi_inspecific_term_pk.nextval not null enable,
    mpd_st_source_id          number,
    inspecific_term           varchar2(1500 char) not null enable,
    owner_org_id              number,
    created_date              timestamp(6) default current_timestamp not null enable,
    created_by                varchar2(60 char),
    nullified_date            timestamp(6),
    nullified_by              varchar2(60 char),
    sender_local_code         number,
    comment_term              varchar2(1500 char),
    last_modified_date        timestamp(6) default current_timestamp not null enable,
    product_type_id           number,
    suppress_coding_flag      number(1, 0),
    entity_id                 number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    mpd_pi_id                 number,
    halo_code                 varchar2(43 byte) generated always as ( 'UNS' || to_char(mpd_pi_inspecific_term_id) ) virtual
);

create unique index halodb.pk_mpd_pi_inspecific_term on
    halodb.mpd_pi_inspecific_term (
        mpd_pi_inspecific_term_id
    );

alter table halodb.mpd_pi_inspecific_term add constraint ak_mpd_pi_inspecific_term unique ( inspecific_term )
    using index enable;

alter table halodb.mpd_pi_inspecific_term
    add constraint pk_mpd_pi_inspecific_term
        primary key ( mpd_pi_inspecific_term_id )
            using index halodb.pk_mpd_pi_inspecific_term enable;

