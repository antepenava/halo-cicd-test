-- liquibase formatted sql
-- changeset HALODB:1764329707030 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_mp_pp.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_mp_pp.sql:null:0cfab6816aa2ece3514e38e6add9043a8227544a:create

create table halodb.mpd_mp_pp (
    mpd_mp_id                  number not null disable,
    mpd_st_pharm_form_id       number,
    halo_code_pharm_form       varchar2(60 char),
    unit_of_presentation       varchar2(2000 char),
    scientific_name            varchar2(4000 char),
    mpd_mp_pp_id               number default halo.seq_mpd_mp_pp_pk.nextval not null disable,
    sender_local_code          varchar2(60 char),
    mpd_pi_id                  number,
    count_ing                  number,
    last_modified_date         timestamp(6) default current_timestamp,
    entity_id                  number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null disable,
    mpd_sp_subs_sp_id          number,
    mpd_sp_subs_str_sp_id      number,
    mpd_sp_subs_phf_sp_id      number,
    mpd_sp_subs_str_phf_sp_id  number,
    mpd_sp_subs_sp_seq         number,
    mpd_sp_subs_str_sp_seq     number,
    mpd_sp_subs_phf_sp_seq     number,
    mpd_sp_subs_str_phf_sp_seq number,
    sci_code_str               varchar2(4000 char),
    sci_code_subs              varchar2(4000 char),
    sci_name_subs              varchar2(4000 char),
    sci_name_subs_str          varchar2(4000 char),
    sci_name_subs_phf          varchar2(4000 char),
    sci_name_subs_str_phf      varchar2(4000 char),
    halo_code_subs             varchar2(60 char),
    halo_code_subs_str         varchar2(60 char),
    halo_code_subs_phf         varchar2(60 char),
    halo_code_subs_str_phf     varchar2(60 char),
    halo_code                  varchar2(60 char) generated always as ( 'PHP' || trim(to_char(mpd_mp_pp_id)) ) virtual
)
no inmemory
    parallel;

