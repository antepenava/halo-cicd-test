-- liquibase formatted sql
-- changeset HALODB:1764329710214 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\mpd_sp.sql
-- sqlcl_snapshot src/database/halodb/tables/mpd_sp.sql:null:cd77d85fe82623dcbcf6c607d43fe294229760b7:create

create table halodb.mpd_sp (
    mpd_sp_id                 number default halo.seq_mpd_sp_pk.nextval not null enable,
    name_variation_type_id    number not null enable,
    halo_code                 varchar2(60 char) not null enable,
    mpd_sp_subs_sp_id         number,
    mpd_sp_subs_str_sp_id     number,
    mpd_sp_subs_phf_sp_id     number,
    mpd_sp_subs_str_phf_sp_id number,
    mpd_st_pharm_form_id      number,
    halo_code_pharm_form      varchar2(60 char),
    scientific_code           varchar2(4000 char) not null enable,
    product_type_id           number not null enable,
    owner_org_id              number,
    scientific_name           varchar2(4000 char),
    created_date              timestamp(6) default current_timestamp not null enable,
    created_by                varchar2(60 char),
    updated_date              timestamp(6),
    nullified_date            timestamp(6),
    ing_count                 number,
    updated_by                varchar2(60 char),
    nullified_by              varchar2(60 char),
    mpd_sp_parent_id          number,
    sender_local_code         varchar2(60 char),
    manual_name               varchar2(4000 char),
    mpd_pi_id                 number,
    term_type_id              number,
    mpd_substance_id          number,
    last_modified_date        timestamp(6) default current_timestamp,
    suppress_coding_flag      number(1, 0),
    refresh_sp_tmp_flag       number(1, 0),
    entity_id                 number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    mpd_sci_ing_grp_id        number,
    sp_src_mpd_mp_pp_id       number,
    api_modified_date         timestamp(6) generated always as ( greatest(created_date,
                                                                  nvl(updated_date, created_date),
                                                                  nvl(nullified_date, created_date)) ) virtual,
    api_last_modified_date    timestamp(6) generated always as ( greatest(created_date,
                                                                       nvl(updated_date, created_date),
                                                                       nvl(nullified_date, created_date),
                                                                       nvl(last_modified_date, created_date)) ) virtual
)
    cache;

create unique index halodb.idx_mpd_sp_halo_code on
    halodb.mpd_sp (
        halo_code
    );

create unique index halodb.idx_mpd_sp_id on
    halodb.mpd_sp (
        mpd_sp_id
    );

create unique index halodb.idx_mpd_sp_unq on
    halodb.mpd_sp (
        name_variation_type_id,
        owner_org_id,
        scientific_code
    );

alter table halodb.mpd_sp
    add constraint ak_mpd_sp_halo_code unique ( halo_code )
        using index halodb.idx_mpd_sp_halo_code enable;

alter table halodb.mpd_sp
    add constraint mpd_sp_created_date_nn check ( created_date is not null ) enable;

alter table halodb.mpd_sp
    add constraint mpd_sp_unq
        unique ( name_variation_type_id,
                 owner_org_id,
                 scientific_code )
            using index halodb.idx_mpd_sp_unq enable;

alter table halodb.mpd_sp
    add constraint pk_mpd_sp
        primary key ( mpd_sp_id )
            using index halodb.idx_mpd_sp_id enable;

